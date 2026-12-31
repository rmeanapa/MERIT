"""Generate the five alkali-water fits from a local MBX checkout at 0e01b75b."""

import argparse
import hashlib
from pathlib import Path
import re

from import_mbx_halide_polynomial import wrapped


IONS = {"li": 3, "na": 11, "k": 19, "rb": 37, "cs": 55}
VARIABLES = ("HH_intra", "OH_intra", "XH_coul", "XO_coul", "xlp_main")
PARAMETERS = [prefix + name for prefix in ("k_", "d_") for name in VARIABLES]
PARAMETERS += ["in_plane_gamma", "out_of_plane_gamma", "r2i", "r2f"]


def array(name, values):
    """Emit real parameters in three-column rows."""
    rows = [", ".join(v + "_wp" for v in values[i:i+3]) for i in range(0, len(values), 3)]
    return f"    real(wp), parameter :: {name}({len(values)}) = [ &\n        " + ", &\n        ".join(rows) + " ]"


def released_source(path, expected_sha256):
    data = path.read_bytes()
    if hashlib.sha256(data).hexdigest() != expected_sha256:
        raise ValueError(f"Source differs from MBX 0e01b75b: {path.name}")
    return data.decode()


def generate(root):
    source = root / "src/potential/2b"
    fit = released_source(source / "x2b-A1B2Z2_C-v1x.cpp",
                          "2f394eb7d021f41563f9160625cea1f15cd830d607d63cf1d5aedaaa34ee894e")
    basis = released_source(source / "poly-2b-A1B2Z2_C-v1.cpp",
                            "9cfc173ed1d461cb6c7798c45b5993828ae60bf6d64b2d4bc489027c75702790")
    chunks = ["""! Generated from released model data, MBX 0e01b75b, Riera et al., doi:10.1063/1.4993213.
module merit_mbx_alkali_polynomial
    use merit_kinds,     only: wp
    use merit_constants, only: PI
    use merit_geometry,  only: cross_product_3d
    implicit none
    private
    public :: alkali_short_range"""]
    for ion in IONS:
        start = f'if (mon1 == "h2o" && mon2 == "{ion}+")'
        block = fit.split(start, 1)[1].split("\n    }", 1)[0]
        terms = re.findall(r"([-+]?[\d.]+e[-+]\d+)[,}]\s*;?\s*//\s*(\d+)", block, re.I)
        if [int(index) for _, index in terms] != list(range(429)):
            raise ValueError(f"Incomplete coefficient sequence for {ion}")
        values = [re.search(rf"\b{name} = ([^;]+);", block)[1] for name in PARAMETERS]
        chunks.extend((array(ion+"_coef", [v for v, _ in terms]), array(ion+"_params", values)))
    chunks.append("""
    contains

    !> @brief Return the switched two-body alkali-water polynomial in kcal/mol.
    pure function alkali_short_range( ion, xyz ) result(energy)
        integer, intent(in)  :: ion
        real(wp), intent(in) :: xyz(3,4)
        real(wp)             :: energy
        select case(ion)""")
    for ion, number in IONS.items():
        chunks.append(f"        case({number})\n            energy = switched_fit(xyz, {ion}_coef, {ion}_params)")
    chunks.append("""        case default
            energy = 0.0_wp
        end select
    end function alkali_short_range

    !> @brief Construct eight MBX variables from O-H-H-ion coordinates in angstrom.
    pure function switched_fit( xyz, coefficients, params ) result(energy)
        real(wp), intent(in) :: xyz(3,4), coefficients(429), params(14)
        real(wp) :: energy, u(3), v(3), mid(3), normal(3), r(8), x(8), switch
        integer, parameter :: index(8) = [1, 2, 2, 3, 3, 4, 5, 5]
        r(6) = norm2(xyz(:,4)-xyz(:,1))
        energy = 0.0_wp
        if( r(6) >= params(14) ) return
        u = xyz(:,2)-xyz(:,1); v = xyz(:,3)-xyz(:,1)
        mid = xyz(:,1) + 0.5_wp*params(11)*(u+v)
        normal = params(12)*cross_product_3d(u, v)
        r(1:3) = [norm2(u-v), norm2(u), norm2(v)]
        r(4:5) = [norm2(xyz(:,4)-xyz(:,2)), norm2(xyz(:,4)-xyz(:,3))]
        r(7:8) = [norm2(xyz(:,4)-mid-normal), norm2(xyz(:,4)-mid+normal)]
        x = exp(params(index)*(params(index+5)-r))
        x(4:6) = x(4:6)/r(4:6)
        switch = 1.0_wp
        if( r(6) > params(13) ) switch = (1+cos(PI*(r(6)-params(13))/(params(14)-params(13))))/2
        energy = switch*polynomial(x, coefficients)
    end function switched_fit

    !> @brief Evaluate the released invariant polynomial in MBX coefficient order.
    pure function polynomial( x, a ) result(energy)
        real(wp), intent(in) :: x(0:7), a(0:428)
        real(wp)             :: energy""")
    body = basis.split("for (size_t nv = 0; nv < nd; nv++) {", 1)[1].split("}", 1)[0]
    names = re.findall(r"const double (t\d+) =", body)
    chunks.extend("        real(wp) :: "+", ".join(names[i:i+10]) for i in range(0,len(names),10))
    for statement in body.split(";"):
        line = re.sub(r"\s+", "", statement.replace("const double ", ""))
        if line:
            line = re.sub(r"x\[nv\+nd\*(\d+)\]", r"x(\1)", line)
            line = re.sub(r"a\[(\d+)\]", r"a(\1)", line).replace("energy[nv]", "energy")
            chunks.append(wrapped(line))
    return "\n".join(chunks + ["    end function polynomial", "end module merit_mbx_alkali_polynomial", ""])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mbx", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    args.output.write_text(generate(args.mbx))
