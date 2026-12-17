"""Prepare the q-AQUA v1 Fortran backend from the pinned authors' ZIP.

Source: https://github.com/jmbowma/q-AQUA/tree/91c90d264eee1a7ba9b5de36f6dd7228c0080a02
Compile the generated backend with gfortran -O0 -std=legacy -c src/core/merit_kinds.f90 qaqua.f90.
"""

import argparse
import hashlib
from pathlib import Path
import re
from zipfile import ZipFile

if __package__:
    from . import format_fortran
else:
    import format_fortran


DIGEST = "33acffe985c30046e95b94bc68b1a1ff0e35632bbb638f8e38bd65a659b093e7"
UNITS = ("constants", "pot_monomer_mod", "pot_monomer", "ltp2011_chg",
         "ltp2011_dms", "bemsa2b_v8", "bemsa3b_v1", "bemsa3b_v9",
         "bemsa4b_v3", "pes_shell")


def prepare(archive, destination):
    """Embed published coefficients and support repeated evaluations of different clusters."""
    if hashlib.sha256(archive.read_bytes()).hexdigest() != DIGEST:
        raise ValueError("Expected the authors' qAQUA_v1.zip at commit 91c90d26")
    with ZipFile(archive) as release:
        units = [release.read("qAQUA_v1/src/" + name + ".f90").decode("latin1")
                 for name in UNITS]
        shell = units[-1]
        for filename, name in re.findall(
                r"open\(20,file='../coef/([^']+)'[^\n]*\n\s*ncoef = size\((\w+)\).*?close\(20\)",
                shell, re.S):
            values = release.read("qAQUA_v1/coef/" + filename).decode().split()
            lines = [f"    {name}({i}) = {v}" for i, v in enumerate(values, 1)]
            start = shell.index("open(20,file='../coef/" + filename)
            end = shell.index("close(20)", start) + len("close(20)")
            shell = shell[:start] + "\n".join(lines) + shell[end:]
        if "open(20" in shell:
            raise ValueError("unexpected coefficient reader")
        shell = shell.replace("    nw = nwat", """    if (allocated(chg_gd)) then
      if (nw == nwat) return
      deallocate(chg_gd,x2b,x3b,x4b,loc2b,loc3b,loc4b)
    else
      call monomer_init()
    end if
    nw = nwat""").replace("    call monomer_init()\n\n", "")
        units[-1] = shell
    units = [release_module(name, explicit_precision(unit)) for name, unit in zip(UNITS, units)]
    units.append(ADAPTER)
    destination.write_text("! Generated from the released q-AQUA v1 Fortran and fitted coefficients.\n"
                           + "\n".join(units), encoding="utf-8")


MONOMER_FIELDS = "alphaoh, b1, c5z, ce, cmass, deoh, idx, idxm, phh1, phh2, reoh, roh, xm1, xm2"


def release_module(name, source):
    """Expose only the released kernels and fields referenced by the q-AQUA evaluator."""
    exports = {"constants": "auang", "pot_monomer_mod": MONOMER_FIELDS + ", monomer_init",
               "pes_shell": "auang, pes_init, pot_gd"}
    for model in ("2b_v8", "3b_v1", "3b_v9", "4b_v3"):
        exports["bemsa"+model] = ", ".join(prefix+"_"+model for prefix in ("emsav", "deriv", "evmono", "evpoly"))
    if name in exports:
        source = re.sub(r"(?im)^(\s*implicit none)\s*$",
                        lambda m: m.group(1)+"\n    private\n    public :: "+exports[name]+"\n",
                        source, count=1)
    imports = dict(exports)
    imports["pot_monomer_mod"] = MONOMER_FIELDS if name == "pot_monomer" else "monomer_init"
    source = re.sub(r"(?im)^([ \t]*use (\w+))[ \t]*$", lambda m: m[1]+", only: "+imports[m[2]], source)
    source = re.sub(r"(?im)^([ \t]*integer) (i,j,flag,xindex,xyzind,matom,m)$", r"\1 :: \2", source)
    source = re.sub(r"(?m)^[ \t]*!\*{5,}[ \t]*$\n?", "", source)
    source = format_fortran.normalize_procedures(source.expandtabs(4))
    lines = format_fortran.remove_terminal_returns(source.splitlines())
    return "\n".join(format_fortran.indent_source_lines("\n".join(lines)))+"\n"


REAL_LITERAL = re.compile(
    r"(?<![\w.])((?:\d+\.\d*|\.\d+)(?:[ed][+-]?\d+)?|\d+[ed][+-]?\d+)"
    r"(?:_(?:wp|dp|fp))?(?![\w.])", re.I)


def explicit_precision(unit):
    """Use MERIT working precision for declarations, conversions and release literals."""
    lines = []
    for line in unit.splitlines():
        code, marker, comment = line.partition("!")
        if re.match(r"\s*integer\s*,\s*parameter\s*::\s*(?:wp|dp|fp)\s*=\s*kind\(", code, re.I):
            continue
        code = re.sub(r"^(\s*)real\b(?!\s*\()", r"\1real(wp)", code, flags=re.I)
        code = re.sub(r"\breal\s*\(\s*(?:fp|dp)\s*\)", "real(wp)", code, flags=re.I)
        code = re.sub(r"\bdble\((\w+)\)", r"real(\1,wp)", code, flags=re.I)
        code = code.replace("real(a)", "real(a,wp)")
        code = re.sub(r"\bdacos\(", "acos(", code, flags=re.I)
        code = REAL_LITERAL.sub(lambda m: m[1].lower().replace("d", "e")+"_wp", code)
        lines.append(code+marker+comment)
        # Module procedures inherit wp. Each external procedure needs its own import.
        if re.match(r"^(?:module\s+\w+|(?:subroutine|function)\s+\w+\()", line, re.I):
            lines.append("    use merit_kinds, only: wp")
    return "\n".join(lines)+"\n"


ADAPTER = """
!> @brief Flexible-water q-AQUA energy and Cartesian gradients for O,H,H monomer triples.
module merit_qaqua
    use merit_kinds, only: wp
    use pes_shell,       only: pes_init, pot_gd, auang
    implicit none
    private
    public :: evaluate

contains

    !> @brief Evaluate a cluster in angstrom, returning hartree and hartree/angstrom.
    subroutine evaluate( xyz, energy, gradient, ierr )
        real(wp), intent(in)  :: xyz(:,:)
        real(wp), intent(out) :: energy, gradient(size(xyz,1),3)
        integer, intent(out)  :: ierr
        real(wp) :: coords(3,size(xyz,1)), derivatives(3,size(xyz,1))
        integer  :: n, i, indices(size(xyz,1))
        n = size(xyz,1)/3
        ierr = 1
        energy = 0.0_wp
        gradient = 0.0_wp
        ! Bound the quartic scratch allocation and protect the upstream integer product.
        if( size(xyz,2) /= 3 .or. size(xyz,1) /= 3*n .or. n < 2 .or. n > 32 ) return
        do i = 1, n
            indices(2*i-1:2*i) = [3*i-1, 3*i]
            indices(2*n+i)     = 3*i-2
        enddo
        coords = transpose(xyz(indices,:))/auang
        call pes_init(n)
        call pot_gd(reshape(coords,[9*n]), energy, derivatives)
        gradient(indices,:) = transpose(derivatives)/auang
        ierr = 0
    end subroutine evaluate

end module merit_qaqua
"""


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path)
    parser.add_argument("destination", type=Path)
    args = parser.parse_args()
    prepare(args.archive, args.destination)
