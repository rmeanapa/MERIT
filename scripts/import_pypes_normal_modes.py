"""Generate standalone native-Q Fortran evaluators from the 2015 PyPES tables."""
import argparse
import importlib
import json
import math
from collections import Counter
from pathlib import Path
import re
import sys


def emit(model, option, field, modes, normal=True):
    name = "merit_pypes_{}_{}".format(model.lower(), option)
    lines = [
        "! Native normal-mode Taylor expansion from PyPES (Sibaev and Crittenden, 2015).",
        "! Generated from released model data by scripts/import_pypes_normal_modes.py. Energy in hartree.",
        "module " + name,
        "    use merit_kinds, only: wp",
        "    implicit none", "    private", "    public :: evaluate_native",
        "    integer, parameter :: nq = {}".format(modes),
    ]
    # Limit constructor continuation counts on standard free-form compilers.
    degree = max(len(row)-1 for row in field.ff)
    chunks = []
    for start in range(0, len(field.ff), 64):
        batch = field.ff[start:start + 64]
        suffix = str(start // 64 + 1)
        indices = []
        coeffs = []
        for row in batch:
            ids = row[:-1]
            divisor = math.prod(math.factorial(v) for v in Counter(ids).values()) if normal else 1
            coeffs.append("{:.17e}_wp".format(row[-1] / divisor))
            indices.extend([str(i + 1) for i in ids] + ["0"] * (degree - len(ids)))
        for label, vals, width, decl, ending in [
            ("idx", indices, 18, "integer", "], [{},{}])".format(degree,len(batch))),
            ("c", coeffs, 3, "real(wp)", "]"),
        ]:
            shape = "({},{})".format(degree,len(batch)) if label == "idx" else "({})".format(len(batch))
            head = "reshape([" if label == "idx" else "["
            lines.append("    {}, parameter :: {}{}{} = {} &".format(decl,label,suffix,shape,head))
            lines.extend("        " + ", ".join(vals[i:i+width]) +
                         (", &" if i + width < len(vals) else ending)
                         for i in range(0,len(vals),width))
        chunks.append(suffix)
    lines += ["", "    contains", "",
              "    !> @brief Evaluate energy and derivatives in released normal coordinates.",
              "    pure subroutine evaluate_native( q, energy, gradient )",
              "        real(wp), intent(in)  :: q(nq)",
              "        real(wp), intent(out) :: energy, gradient(nq)",
              "        energy = 0.0_wp", "        gradient = 0.0_wp"]
    lines += ["        call accumulate(q, idx{0}, c{0}, energy, gradient)".format(s) for s in chunks]
    lines += ["    end subroutine evaluate_native", "",
              "    !> @brief Accumulate monomials without division at zero displacement.",
              "    pure subroutine accumulate( q, idx, c, energy, gradient )",
              "        real(wp), intent(in)    :: q(:), c(:)",
              "        integer, intent(in)     :: idx(:,:)",
              "        real(wp), intent(inout) :: energy, gradient(:)",
              "        real(wp) :: term, factors(6)", "        integer :: i, j, k",
              "        do i = 1, size(c)", "            factors = 1.0_wp",
              "            do j = 1, 6", "                k = idx(j,i)",
              "                if( k == 0 ) exit", "                factors(j) = q(k)", "            enddo",
              "            energy = energy + c(i)*product(factors)",
              "            do j = 1, 6", "                k = idx(j,i)", "                if( k == 0 ) exit",
              "                term = c(i)*product(factors(:j-1))*product(factors(j+1:))",
              "                gradient(k) = gradient(k) + term", "            enddo", "        enddo",
              "    end subroutine accumulate", "end module " + name]
    source = "\n".join(lines).replace("factors(6)", "factors(size(idx,1))").replace("j = 1, 6", "j = 1, size(idx,1)")
    return name, source + "\n"


def internal_source(model, option, field, state):
    import sympy as sp
    import constants
    # Inputs are PyPES internal coordinates before check_BL_units.
    inputs = [sp.Symbol("u{}".format(i+1)) for i in range(state.Nint)]
    coords = [v * constants.BOHR_TO_ANGST if i in state.conn[0][0]
              and field.units[1].lower()=="angst" else v for i,v in enumerate(inputs)]
    if field.ff_vrbs:
        substitutions = dict(zip(field.int_vrbs,coords))
        variables = [sp.sympify(v).xreplace(substitutions) for v in field.ff_vrbs]
    else:
        variables = [v-e for v,e in zip(coords,field.equilibrium_coords_int)]
    if field.special_expression[0]:
        assert field.special_expression[1] == "special_H2O2"
        last = len(variables)-1
        torsion = variables.pop()
        orders = sorted({row[:-1].count(last) for row in field.ff})
        variables.extend(sp.cos(order*torsion) for order in orders)
        field.ff = [[j for j in row[:-1] if j!=last]+[last+orders.index(row[:-1].count(last)),row[-1]]
                    for row in field.ff]
    name, source = emit(model,option,field,len(variables),False)
    source = source.replace("evaluate_native","polynomial").replace("public :: polynomial","public :: evaluate_native")
    source = source.replace("Native normal-mode Taylor expansion","Native internal-coordinate expansion")
    targets = [("v({})".format(j+1),expr) for j,expr in enumerate(variables)]
    targets += [("jac({},{})".format(i+1,j+1),sp.diff(expr,u)) for i,u in enumerate(inputs)
                for j,expr in enumerate(variables) if u in expr.free_symbols]
    temps,exprs = sp.cse([v for _,v in targets],symbols=sp.numbered_symbols("tmp"))
    scale = {"ha":1.0,"aj":1/constants.HA_TO_AJ,"mdyn":1/constants.HA_TO_AJ,"cm":1/constants.HA_TO_CM}[field.units[0].lower()]
    body = ["    !> @brief Evaluate hartree energy and derivatives in native PyPES internal coordinates.",
            "    pure subroutine evaluate_native( q, energy, gradient )",
            "        real(wp), intent(in) :: q({})".format(len(inputs)),
            "        real(wp), intent(out) :: energy, gradient({})".format(len(inputs)),
            "        real(wp) :: v(nq), dv(nq), jac({},nq)".format(len(inputs))]
    for var in inputs + [v for v,_ in temps]:
        body.append("        real(wp) :: "+str(var))
    for i,var in enumerate(inputs):
        body.append("        {} = q({})".format(var,i+1))
    # Apply the same one-period correction as pes_derivs.check_torsion.
    for i in state.conn[2][0]:
        eq = "{:.17e}_wp".format(field.equilibrium_coords_int[i])
        body.append("        if (abs({0}-({1})) > acos(-1.0_wp)) &".format(inputs[i],eq))
        body.append("            {0} = {0} - sign(2.0_wp*acos(-1.0_wp),{0}-({1}))".format(inputs[i],eq))
    body.append("        jac = 0.0_wp")
    for lhs,expr in list(temps)+list(zip([k for k,_ in targets],exprs)):
        code=sp.fcode(expr,assign_to=str(lhs),source_format="free",standard=2008)
        code = re.sub(r"(\d+(?:\.\d*)?|\.\d+)[dD]([-+]?\d+)", r"\1e\2_wp", code)
        body.extend(("            " if line.startswith(" ") else "        ")+line.lstrip()
                    for line in code.splitlines())
    body += ["        call polynomial(v,energy,dv)", "        energy = energy*{:.17e}_wp".format(scale),
             "        gradient = matmul(jac,dv)*{:.17e}_wp".format(scale),"    end subroutine evaluate_native"]
    return name,source.replace("end module "+name,"\n".join(body)+"\nend module "+name)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("release_code", type=Path)
    parser.add_argument("destination", type=Path)
    args = parser.parse_args()
    sys.path.insert(0, str(args.release_code.resolve()))
    import state
    args.destination.mkdir(parents=True, exist_ok=True)
    catalog = {}
    for path in sorted((args.release_code / "force_field").glob("molecule_*.py")):
        if path.stem.endswith("EXAMPLE5"):
            continue
        model = path.stem[9:]
        for option in re.findall(r'state.pesn == "(\d+)"', path.read_text()):
            importlib.reload(state)
            state.pesn = option
            field = importlib.import_module("force_field." + path.stem).initialise_force_field()
            if state.normal_mode_ff:
                name, source = emit(model, option, field, state.Nq)
            elif (model,option) != ("HOF","1"):
                name, source = internal_source(model,option,field,state)
            else:
                continue
            (args.destination / (name + ".f90")).write_text(source)
            (args.destination / (name + ".license")).write_text(
                "PyPES Library, Marat Sibaev, University of Canterbury, 2015.\n"
                "Source: https://sourceforge.net/projects/pypes-lib/files/PyPES_Library.tgz/\n"
                + "\n".join(str(note).strip() for note in state.ff_comment)
                + "\nLicense-File: LICENSES/MIT.txt\n")
            record = {"module":name, "py_pes_option":option, "system":model,
                      "atom_order":state.atm_type, "equilibrium_cartesian_bohr":field.equilibrium_coords_cart,
                      "release_notes":state.ff_comment, "coordinate_kind":"internal", "dimensions":state.Nint}
            if state.normal_mode_ff:
                record.update(coordinate_kind="normal",dimensions=state.Nq,dx_dq=field.ff_vrbs,
                              masses_electron_mass=state.masses)
            else:
                record.update(connectivity={kind:state.conn[i][j] for kind,(i,j) in state.conn_structure.items()
                                            if state.conn[i][j]}, internal_parameters=state.internal_params,
                              published_units=field.units)
            catalog[name] = record
    (args.destination / "models.json").write_text(json.dumps(catalog,indent=2)+"\n")


if __name__ == "__main__":
    main()
