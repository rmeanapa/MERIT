"""Transcribe the pinned MBX halide-water 2B polynomial to standalone Fortran."""
from pathlib import Path
import argparse
import re


def wrapped(expression):
    tokens = re.findall(r"[A-Za-z0-9_.]+|[^\s]", expression)
    lines = ["        "]
    for token in tokens:
        if len(lines[-1]) + len(token) > 112:
            lines[-1] += " &"
            lines.append("            & ")
        lines[-1] += token
    return "\n".join(lines)


def generate(root):
    base = root / "src/potential/2b"
    poly = (base / "poly_2b_A1_B1C2X2_deg6_nograd_v1.cpp").read_text()
    model = (base / "mbnrg_2b_A1_B1C2X2_deg6_v1.cpp").read_text()
    lines = ["! Generated from released model data, MBX revision 0e01b75b.",
             "module merit_mbx_halide_polynomial", "    use merit_kinds, only: wp",
             "    implicit none", "    private", "    public :: short_range"]
    for ion in ["cl", "f", "br", "i"]:
        block = model.split('if (mon1 == "'+ion+'-"')[1].split('} // end if')[0]
        values = re.findall(r"([-+]?[\d.]+e[-+]\d+)[,}]\s*;?\s*//\s*\d+",block,re.I)
        params = re.findall(r"m_\w+\s*=\s*([-+]?[\d.]+e[-+]\d+);",block,re.I)
        assert len(values)==906 and len(params)==7
        # Two blocks keep the compiler's continuation count below the standard limit.
        for label, numbers in [('a',values[:453]),('b',values[453:]),('p',params)]:
            lines.append(f"    real(wp), parameter :: {ion}_{label}({len(numbers)}) = [ &")
            for n in range(0,len(numbers),3):
                lines.append("        "+", ".join(x+"_wp" for x in numbers[n:n+3])+
                             (", &" if n+3<len(numbers) else " ]"))
    lines += ["", "    contains", "",
              "    !> @brief Return switched two-body PIP in kcal/mol for O,H,H,X in angstrom.",
              "    pure function short_range( ion, xyz ) result(e)",
              "        integer, intent(in) :: ion",
              "        real(wp), intent(in) :: xyz(3,4)",
              "        real(wp) :: e, a(0:905), p(7), x(0:7), u(3), v(3), cross(3), mid(3), r(8), sw",
              "        select case(ion)"]
    for z,ion in [(17,'cl'),(9,'f'),(35,'br'),(53,'i')]:
        lines += [f"        case({z})",f"            a = [{ion}_a, {ion}_b]; p = {ion}_p"]
    lines += ["        case default","            e = 0.0_wp","            return","        end select",
              "        u = xyz(:,2)-xyz(:,1); v = xyz(:,3)-xyz(:,1)",
              "        cross = [u(2)*v(3)-u(3)*v(2),u(3)*v(1)-u(1)*v(3),u(1)*v(2)-u(2)*v(1)]",
              "        mid = xyz(:,1)-0.5_wp*0.09721486914088159_wp*(u+v)",
              "        cross = cross*0.09859272078406150_wp",
              "        r = [norm2(xyz(:,4)-xyz(:,1)),norm2(xyz(:,4)-xyz(:,2)),norm2(xyz(:,4)-xyz(:,3)), &",
              "             norm2(xyz(:,4)-mid-cross),norm2(xyz(:,4)-mid+cross),norm2(u),norm2(v),norm2(u-v)]",
              "        e = 0.0_wp","        if( r(1) >= p(7) ) return",
              "        sw = 1.0_wp","        if( r(1) > p(6) ) sw = (1+cos(acos(-1.0_wp)*(r(1)-p(6))/(p(7)-p(6))))/2",
              "        x = exp(-r*[p(1),p(2),p(2),p(3),p(3),p(4),p(4),p(5)])",
              "        x(0:2) = x(0:2)/r(1:3)", "        e = sw*polynomial(x,a)", "    end function short_range","",
              "    !> @brief Evaluate the invariant polynomial in the eight MBX variables.",
              "    pure function polynomial( x, a ) result(e)",
              "        real(wp), intent(in) :: x(0:7), a(0:905)", "        real(wp) :: e"]
    body = poly.split("const double a[906]) {")[1].split("}")[0]
    temporaries=re.findall(r"const double (t\d+) =",body)
    for n in range(0,len(temporaries),10):
        lines.append("        real(wp) :: "+", ".join(temporaries[n:n+10]))
    for stmt in body.split(";"):
        stmt=stmt.strip()
        if stmt:
            stmt=re.sub(r"\s+","",stmt.replace("const double ","").replace("return","e="))
            lines.append(wrapped(re.sub(r"([ax])\[(\d+)\]",r"\1(\2)",stmt)))
    return "\n".join(lines+["    end function polynomial","end module merit_mbx_halide_polynomial",""])


if __name__ == "__main__":
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mbx",type=Path)
    parser.add_argument("output",type=Path)
    args=parser.parse_args()
    args.output.write_text(generate(args.mbx))
