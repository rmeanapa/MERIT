"""Embed the authors' four-state HeH2+ table in a standalone Fortran module."""
import argparse
import hashlib
import io
import lzma
from pathlib import Path
import tempfile
import zipfile

import numpy as np


def generate(archive, target):
    """Preserve all eight published decimal places in seven printable base-64 digits."""
    with zipfile.ZipFile(archive) as source:
        data = source.read("Full_PES.dat.xz")
    if hashlib.sha256(data).hexdigest() != "81917f480ea3cb982437656ca517688b1ba6b8da64fad7ebb2e19d5c40214890":
        raise ValueError("Unexpected HeH2+ release table")
    with lzma.open(io.BytesIO(data), "rt") as stream:
        grid = np.loadtxt(stream).reshape(50, 91, 361, 13)
    rho = grid[:, 0, 0, 0]
    if not (np.all(grid[..., 0] == rho[:, None, None])
            and np.all(grid[..., 1] == np.arange(91)[None, :, None])
            and np.all(grid[..., 2] == np.arange(361))):
        raise ValueError("Unexpected hyperspherical grid")
    with tempfile.TemporaryDirectory(dir=target.parent) as staging:
        generated = Path(staging) / target.name
        with generated.open("w") as output:
            def line(text):
                print(text, file=output)
            line("! Generated from the released HeH2+ adiabatic energies and six transformation angles.")
            line("module merit_heh2p_adt_grid")
            line("    use merit_kinds, only: wp")
            line("    implicit none\n    private\n    public :: rho_grid, grid_row")
            line("    real(wp), parameter :: rho_grid(50) = [ &")
            for i in range(0, 50, 5):
                line("        " + ", ".join(f"{r:.8f}_wp" for r in rho[i:i+5]) + (", &" if i < 45 else " ]"))
            line("\n    contains\n")
            line("    !> @brief Return the encoded phi slice at one rho and theta.")
            line("    subroutine grid_row( ir, it, row )")
            line("        integer, intent(in) :: ir, it\n        character(25270), intent(out) :: row")
            # Reference one contiguous table by a runtime index. Separate strings
            # in executable CASE arms overflow older Apple ARM64 assemblers'
            # relocation addends once the read-only section exceeds 8 MiB.
            for i, plane in enumerate(grid):
                for j, row in enumerate(plane):
                    scaled = np.rint(row[:, 3:] * 1e8).astype(np.int64)
                    if np.max(np.abs(scaled)) >= 2**41 or np.max(np.abs(scaled/1e8-row[:, 3:])) > 1e-13:
                        raise ValueError("Unrepresentable fit parameter")
                    unsigned = scaled + 2**41
                    digits = ((unsigned[..., None] >> np.arange(36, -1, -6)) & 63) + 48
                    text = digits.astype(np.uint8).tobytes().decode("ascii")
                    label = f"slice_{i+1}_{j+1}"
                    # Keep every continuation and source line within the standard limits.
                    line(f"        character(25270), parameter :: {label} = &")
                    for k in range(0, len(text), 108):
                        line("                '" + text[k:k+108] + ("' // &" if k+108 < len(text) else "'"))
                line(f"        character(25270), parameter :: plane_{i+1}(91) = [ &")
                for j in range(0, 91, 5):
                    names = [f"slice_{i+1}_{k+1}" for k in range(j, min(91, j+5))]
                    line("            " + ", ".join(names) + (", &" if j+5 < 91 else " ]"))
            line("        character(25270), parameter :: table(4550) = [ &")
            for i in range(0, 50, 5):
                names = [f"plane_{k+1}" for k in range(i, i+5)]
                line("            " + ", ".join(names) + (", &" if i+5 < 50 else " ]"))
            line("        row = table((ir-1)*91+it)")
            line("    end subroutine grid_row")
            line("end module merit_heh2p_adt_grid")
        split_grid(generated, target)


def split_grid(source, target):
    """Store ten rho planes per compilation unit, preserving every encoded row."""
    header, body = source.read_text().split("    contains", 1)
    uses, cases = [], []
    for index in range(5):
        first = 10*index+1
        last = first+9
        start = body.index(f"        character(25270), parameter :: slice_{first}_1 =")
        stop = body.index(f"        character(25270), parameter :: slice_{last+1}_1 =" if last < 50
                          else "        character(25270), parameter :: table(")
        module = f"merit_heh2p_adt_block_{index+1}"
        proc = f"block_row_{index+1}"
        uses.append(f"        use {module}, only: {proc}")
        cases.append(f"        case( {first}:{last} )\n            call {proc}(ir, it, row)")
        planes = [", ".join(f"plane_{k}" for k in range(i, i+5)) for i in (first, first+5)]
        # Keep the release provenance on each generated compilation unit.
        declarations = body[start:stop].replace("parameter ::", "parameter   ::", 1)
        declarations = declarations.replace("\n                '", "\n            '")
        target.with_name(module+".f90").write_text(f"""{header.splitlines()[0]}
!> @brief Encoded HeH2+ energies and transformation angles for rho indices {first} through {last}.
module {module}
    implicit none
    private
    public :: {proc}

    contains

    !> @brief Return one azimuthal slice using the global radial index.
    subroutine {proc}( ir, it, row )
        integer, intent(in)           :: ir, it
        character(25270), intent(out) :: row
{declarations}        character(25270), parameter :: table(910) = [ &
            {planes[0]}, &
            {planes[1]} ]
        row = table((ir-{first})*91+it)
    end subroutine {proc}
end module {module}
""")
    target.write_text(header + """    contains

    !> @brief Select the radial block and return one encoded azimuthal slice.
    subroutine grid_row( ir, it, row )
""" + "\n".join(uses) + """
        integer, intent(in)           :: ir, it
        character(25270), intent(out) :: row
        select case( ir )
""" + "\n".join(cases) + """
        end select
    end subroutine grid_row
end module merit_heh2p_adt_grid
""")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("archive", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    generate(args.archive, args.output)
