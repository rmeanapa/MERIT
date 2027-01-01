"""Regenerate neutral MB-nrg polynomials from a local checkout of the pinned MBX source.

Each instruction refers to two earlier workspace entries. A signed first index
distinguishes multiplication from addition. Aliases share an entry. Preserving
the original expression tree preserves the operation order of the published fit.
"""

import argparse
import ast
import re
import subprocess
from pathlib import Path

REVISION = "0e01b75b47611d7d51f27a34b112bdc5e2090a50"
DESTINATION = Path(__file__).resolve().parents[1] / "src"
fits = [
    ("co2", "co2", "x1b_A1B2_deg4_v1x", "poly_1b_A1B2_deg4_v1x", 3, 0),
    ("ch4", "ch4", "x1b_A1B4_deg5_exp0_v1x", "poly_1b_A1B4_deg5_exp0_v1", 5, 0),
    ("nh3", "nh3", "mbnrg_1b_A1B3_deg5_v1", "poly_1b_A1B3_deg5_nograd_v1", 4, 0),
    ("CH2O3", "h2o co2", "x2b_A1B2Z2_C1D2_v1x", "poly_2b_A1B2Z2_C1D2_v1", 6, 3),
    ("C2O4", "co2 co2", "x2b_A1B2_A1B2_v1x", "poly_2b_A1B2_A1B2_v1", 6, 3),
    (
        "CH6O",
        "h2o ch4",
        "x2b_A1B2Z2_C1D4_deg3_exp0_v1x",
        "poly_2b_A1B2Z2_C1D4_deg3_exp0_v1",
        8,
        3,
    ),
    (
        "C2H8",
        "ch4 ch4",
        "x2b_A1B4_A1B4_deg4_exp0_v1x",
        "poly_2b_A1B4_A1B4_deg4_exp0_v1",
        10,
        5,
    ),
    (
        "H6N2",
        "nh3 nh3",
        "mbnrg_2b_A1B3_A1B3_deg4_v1",
        "poly_2b_A1B3_A1B3_deg4_nograd_v1",
        8,
        4,
    ),
]


def clean(s):
    """Strip comments and diagnostic code before reading the upstream expressions."""
    return re.sub("//[^\n]*|/\\*.*?\\*/|#ifdef DEBUG.*?#endif", "", s, flags=re.DOTALL)


def polynomial_graph(p, nv, nc):
    """Translate the released expression tree into ordered workspace operations."""
    symbols = {f"x{i}": i + 1 for i in range(nv)} | {
        f"a{i}": nv + i + 1 for i in range(nc)
    }
    ops = []
    # Reserve ten slots after the inputs for the literal constants in the source.
    base = nv + nc
    constants = []

    def val(node):
        if isinstance(node, ast.Name):
            return symbols[node.id]
        if isinstance(node, ast.Constant):
            if node.value not in constants:
                constants.append(node.value)
            return base + 1 + constants.index(node.value)
        left = val(node.left)
        right = val(node.right)
        assert isinstance(node.op, (ast.Mult, ast.Add))
        ops.append((-left if isinstance(node.op, ast.Mult) else left, right))
        return base + 10 + len(ops)

    def parse(expr):
        return val(
            ast.parse(
                re.sub(r"(\w+)\[(\d+)\]", r"\1\2", " ".join(expr.split())), mode="eval"
            ).body
        )

    for nam, expr in re.findall(
        r"^\s*(?:(?:const )?double )?(t\d+|t\[\d+\]|e)\s*=\s*([^;]+);", p, re.MULTILINE
    ):
        symbols[nam.replace("[", "").replace("]", "")] = parse(expr)
    result = parse(re.findall(r"\breturn\b\s*([^;]+);", p)[-1])
    assert len(constants) <= 10
    return ops, constants, result


def generate(root, name, key, source, poly, n, n1):
    """Embed one coefficient set, its radial coordinates and its polynomial graph."""
    path = root / ("2b" if n1 else "1b")
    s = clean((path / (source + ".cpp")).read_text())
    p = clean((path / (poly + ".cpp")).read_text())
    block = s
    if n1:
        a, b = key.split()
        block = re.split(f'mon1 == "{a}" (?:and|&&) mon2 == "{b}"', s)[1]
    elif name != "co2":
        block = re.split(f'mon1? == "{key}"', s)[1]
    c = re.search(
        r"coefficients\s*=\s*std::vector<double>\s*\{([^}]+)\}", block
    ).group(1)
    coeff = [x.strip() for x in c.split(",") if x.strip()]
    params = dict(
        re.findall(
            r"\b(\w+)\s*=\s*([-+\d.eE]+)\s*;",
            block[block.index(c) + len(c) + 1 :].split("}")[0],
        )
    )
    sites = {
        k: int(v) // 3 + 1
        for k, v in re.findall(
            r"const double\* (\w+) = (?:xcrd|xyz\.data\(\)) \+ (\d+);", s
        )
    }
    sites.update(Z_1_a=n + 1, Z_2_a=n + 2)
    variables = {}
    for idx, func, args in re.findall(
        r"(?:xs|v|x)\[(\d+)\]\s*=\s*(?:\w+\[\d+\]\.)?(v_\w+)\(([^;)]+)\);", s
    ):
        if int(idx) in variables:
            continue
        *names, i, j = map(str.strip, args.split(","))
        if len(names) == 1:
            k = params[names[0]]
            r0 = "0.0"
        else:
            dk, kk = names if func != "v_intra" else names[::-1]
            k = params[kk]
            r0 = params[dk]
        variables[int(idx)] = (sites[i], sites[j], k, r0, "coul" in func)
    nv = len(variables)
    nc = len(coeff)
    ops, constants, result = polynomial_graph(p, nv, nc)
    base = nv + nc
    mod = "merit_mbx_fit_" + name.lower()
    out = [
        "! Generated from the released MBX 0e01b75b sources "
        + source
        + ".cpp and "
        + poly
        + ".cpp.",
        "module " + mod,
        "    use merit_kinds, only: wp",
        "    implicit none",
        "    private",
        "    public :: fit",
    ]

    def arr(kind, nam, data, stride):
        out.append(f"    {kind}, parameter :: {nam}({len(data)}) = [ &")
        for i in range(0, len(data), stride):
            out.append(
                "        "
                + ", ".join(data[i : i + stride])
                + (", &" if i + stride < len(data) else " ]")
            )

    for i in range(0, nc, 400):
        arr("real(wp)", "coeff" + str(i), [v + "_wp" for v in coeff[i : i + 400]], 3)
    for i in range(0, len(ops), 800):
        arr(
            "integer",
            "op" + str(i),
            [str(v) for pair in ops[i : i + 800] for v in pair],
            12,
        )
    out += [
        "",
        "    contains",
        "",
        "    !> @brief Evaluate the MB-nrg permutationally invariant polynomial in kcal/mol.",
        "    function fit( xyz ) result(energy)",
        "        real(wp), intent(in) :: xyz(:,:)",
        "        real(wp) :: energy, r, sw, u(3), v(3), normal(3)",
        f"        real(wp) :: sites(3,{n + 2})",
        "        real(wp), allocatable :: work(:)",
        "        integer :: offset",
        f"        sites(:,1:{n}) = xyz",
    ]
    if n1:
        ri = params.get("m_r2i", params.get("m_ri"))
        ro = params.get("m_r2f", params.get("m_ro"))
        out += [
            f"        r = norm2(xyz(:,1)-xyz(:,{n1 + 1}))",
            f"        if( r >= {ro}_wp )then",
            "            energy = 0",
            "            return",
            "        endif",
            "        sw = 1",
            f"        if( r > {ri}_wp ) &",
            f"            sw = (1+cos(acos(-1.0_wp)*(r-{ri}_wp)/ &",
            f"                ({ro}_wp-{ri}_wp)))/2",
        ]
    if key.startswith("h2o"):
        out += [
            "        u = xyz(:,2)-xyz(:,1)",
            "        v = xyz(:,3)-xyz(:,1)",
            "        normal = [u(2)*v(3)-u(3)*v(2), u(3)*v(1)-u(1)*v(3), u(1)*v(2)-u(2)*v(1)]",
            f"        sites(:,{n + 1}) = xyz(:,1)-0.048607434570440795_wp*(u+v)+0.09859272078406150_wp*normal",
            f"        sites(:,{n + 2}) = sites(:,{n + 1})-2*0.09859272078406150_wp*normal",
        ]
    out += [f"        allocate(work({base + 10 + len(ops)}))"]
    for idx, (i, j, k, r0, coul) in variables.items():
        out += [
            f"        r = norm2(sites(:,{i})-sites(:,{j}))",
            f"        work({idx + 1}) = exp({k}_wp*({r0}_wp-r))"
            + ("/r" if coul else ""),
        ]
    for i in range(0, nc, 400):
        out += [f"        work({nv + i + 1}:{nv + min(i + 400, nc)}) = coeff{i}"]
    for i, x in enumerate(constants):
        out += [f"        work({base + 1 + i}) = {float(x)}_wp"]
    out += [f"        offset = {base + 10}"]
    for i in range(0, len(ops), 800):
        out += [f"        call apply(work, offset, op{i})"]
    out += [
        f"        energy = work({result})" + ("*sw" if n1 else ""),
        "    end function fit",
        "end module " + mod,
    ]
    out.insert(2, "    use merit_mbx_polynomial_graph, only: apply")
    if n1:
        out.insert(2, "    use merit_constants, only: PI")
    out = [line.replace("acos(-1.0_wp)", "PI") for line in out]
    declaration = "        real(wp) :: energy, r"
    if n1:
        declaration += ", sw"
    if key.startswith("h2o"):
        declaration += ", u(3), v(3), normal(3)"
    out[out.index("        real(wp) :: energy, r, sw, u(3), v(3), normal(3)")] = (
        declaration
    )
    dest = DESTINATION / ("core" if not n1 else name)
    dest.mkdir(exist_ok=True)
    (dest / (mod + ".f90")).write_text("\n".join(out) + "\n")
    print(name, len(variables), nc, len(ops), flush=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mbx", type=Path, help="local MBX checkout")
    checkout = parser.parse_args().mbx.resolve()
    revision = subprocess.check_output(
        ["git", "-C", str(checkout), "rev-parse", "HEAD"], text=True
    ).strip()
    if revision != REVISION:
        parser.error(f"expected MBX {REVISION}, found {revision}")
    for fit in fits:
        generate(checkout / "src/potential", *fit)
