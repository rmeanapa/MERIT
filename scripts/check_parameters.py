"""Verify the fitted Fortran sources, including pre-bundle numerical baselines."""

import argparse
import ast
import hashlib
import json
from pathlib import Path
import shutil

ROOT = Path(__file__).resolve().parents[1]
MANIFEST = "core/parameter_hashes.json"
GRID = "HeH2p/merit_heh2p_adt_grid.f90"


def verify(path, expected):
    """Reject missing or modified modules before compiling them."""
    if not path.is_file():
        raise ValueError(f"Missing parameter module: {path}")
    sha = hashlib.sha256()
    with path.open("rb") as source:
        for block in iter(lambda: source.read(1024*1024), b""):
            sha.update(block)
    if sha.hexdigest() != expected:
        raise ValueError(f"Parameter checksum mismatch: {path}")


def check(package):
    """Check the local source tree without retrieving or regenerating fits."""
    records = json.loads((package / MANIFEST).read_text())
    for name, expected in records.items():
        verify(package / name, expected)
    print(f"Verified {len(records)} bundled Fortran modules")
    return records


def historical_grid(package, target):
    """Reassemble the exact one-file layout expected by older revisions."""
    header = (package / GRID).read_text().split("    contains", 1)[0]
    with target.open("x") as out:
        out.write(header + """    contains

    !> @brief Return the encoded phi slice at one rho and theta.
    subroutine grid_row( ir, it, row )
        integer, intent(in) :: ir, it
        character(25270), intent(out) :: row
""")
        for index in range(1, 6):
            text = (package / f"HeH2p/merit_heh2p_adt_block_{index}.f90").read_text()
            start = text.index("        character(25270), parameter   :: slice_")
            end = text.index("        character(25270), parameter :: table(")
            declarations = text[start:end].replace("parameter   ::", "parameter ::", 1)
            out.write(declarations.replace("\n            '", "\n                '"))
        out.write("        character(25270), parameter :: table(4550) = [ &\n")
        for i in range(0, 50, 5):
            names = [f"plane_{k+1}" for k in range(i, i+5)]
            out.write("            " + ", ".join(names) + (", &\n" if i < 45 else " ]\n"))
        out.write("""        row = table((ir-1)*91+it)
    end subroutine grid_row
end module merit_heh2p_adt_grid
""")


def check_baseline(tree, records):
    """Populate only missing historical files, enforcing the old revision's own hashes."""
    package = tree / "src"
    if (package / MANIFEST).exists():
        check(package)
        return
    source = tree / "scripts/prepare_published_models.py"
    assignments = ast.parse(source.read_text()).body
    outputs = next(ast.literal_eval(node.value) for node in assignments
                   if isinstance(node, ast.Assign) and isinstance(node.targets[0], ast.Name)
                   and node.targets[0].id == "OUTPUTS")
    for name, expected in outputs.values():
        if name not in records:
            raise ValueError(f"Unknown historical module: {name}")
        target = package / name
        if not target.exists():
            if name == GRID:
                historical_grid(ROOT / "src", target)
            else:
                shutil.copyfile(ROOT / "src" / name, target)
        verify(target, expected)
    print(f"Verified {len(outputs)} historical modules against the base revision")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--baseline-tree", type=Path)
    args = parser.parse_args()
    records = check(ROOT / "src")
    if args.baseline_tree:
        check_baseline(args.baseline_tree, records)
