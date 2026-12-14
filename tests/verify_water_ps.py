"""Replay the released pot_nasa Fortran against the water energy and analytic gradient fixture."""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import tempfile

import numpy as np

MODEL = "H2O_PS_1997"
FIXTURE = Path(__file__).with_name("data") / "water_ps_original.json"
SHA256 = "008aaf387fe270362a8f6705c2f7a7ffbfbb9e76d65f61d3bfd076b052d798a0"
KCAL_MOL_PER_EV = 1.602176634e-19 * 6.02214076e23 / 4184.0
DRIVER = """program reference
    use pswater, only: pot_nasa
    implicit none
    double precision :: x(3,3), gradient(3,3), energy
    integer :: atom, ios
    do
        read(*,*,iostat=ios) (x(atom,:), atom=1,3)
        if (ios /= 0) exit
        call pot_nasa(x, gradient, energy)
        write(*,'(10(es25.16e3,1x))') energy, (gradient(atom,:), atom=1,3)
    enddo
end program
"""


def original_results(source, xyz):
    """Run the checksum-pinned reference in kcal/mol and convert its positive energy derivatives."""
    if hashlib.sha256(source.read_bytes()).hexdigest() != SHA256:
        raise ValueError("Unexpected revision of pswater.f90")
    with tempfile.TemporaryDirectory() as tmp:
        directory = Path(tmp)
        (directory / "driver.f90").write_text(DRIVER)
        subprocess.run(["gfortran", "-O0", "-fcheck=all", source.resolve(), "driver.f90", "-o", "reference"],
                       cwd=directory, check=True)
        rows = [" ".join(map(str, np.ravel(point))) for point in xyz]
        run = subprocess.run([directory / "reference"], cwd=directory, input="\n".join(rows)+"\n",
                             text=True, check=True, capture_output=True)
    return np.loadtxt(run.stdout.splitlines()) / KCAL_MOL_PER_EV


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    fixture = json.loads(FIXTURE.read_text())
    rows = original_results(parser.parse_args().source, fixture["xyz_angstrom"])
    np.testing.assert_allclose(rows, fixture["energy_and_gradient_ev"], rtol=0, atol=2e-12)
    print(f"Verified {len(rows)} released energies and {9*len(rows)} analytic gradient components.")
