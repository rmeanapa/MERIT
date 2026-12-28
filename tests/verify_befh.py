"""Replay Schor et al. Table IV through the generic Fortran POTLIB extended LEPS routine."""

from pathlib import Path
import subprocess
import sys
import tempfile

import numpy as np

from scripts.capture_library_references import coordinates
from tests.verify_jmj_water import verify

# PREPOT expects kcal/mol and angstrom. Undo its own conversions to retain
# the published bohr parameters and return kcal/mol from POT.
DRIVER = """
program reference
    implicit none
    real(8) :: de(3), re(3), beta(3), z(3), cart(25,3), zero, e, exc(5), ij(15), grad(25,3), gx(25,3,5), gij(25,3,15)
    integer :: label(25), flags(20), surfaces(6,6), order, i, ios
    common /satocm/ de, re, beta, z
    common /usricm/ cart, zero, label, flags, surfaces, order
    common /usrocm/ e, exc, ij, grad, gx, gij
    de   = [138.8d0,138.3d0,56.6d0]
    re   = [2.573d0,1.733d0,2.538d0]*0.529177106d0
    beta = [0.919d0,1.190d0,0.922d0]/0.529177106d0
    z    = [-0.06d0,-0.05d0,-0.05d0]
    order = 1
    call prepot
    do
        cart = 0
        read(*,*,iostat=ios) (cart(i,:), i=1,3)
        if( ios /= 0 ) exit
        cart = cart/0.529177210544d0
        call pot
        write(*,'(a,10(1x,es26.17))') 'REF',e*627.5095d0,(grad(i,:)*627.5095d0/0.529177210544d0,i=1,3)
    enddo
end program reference
"""


def main(source, destination):
    verify(source, "55df493416823e16ea26309b474353381e36b982aea95dcc4aaf39097ba02f5e")
    points = [coordinates(3, i, system_name="BeFH") for i in range(1, 10)]
    direction = np.array([2., -2., 1.])/3
    for a, b in [(25., 1.733*.529177210544), (2.573*.529177210544, 25.),
                 (3., .90), (1.8, 1.02), (1.55, 1.16), (1.34, 3.)]:
        points.append(np.outer([-a, 0., b], direction) + 1.)
    xyz = np.array(points).reshape(-1, 9)
    request = "".join(" ".join(map(str, row)) + "\n" for row in xyz)
    for refined in (False, True):
        replay(source, destination, xyz, request, refined)


def replay(source, destination, xyz, request, refined):
    """Isolate the effect of POTLIB's truncated square root without changing the release."""
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        if refined:
            text = source.read_text()
            assert text.count("1.41421356D0") == 1
            source = work/"refined.f"
            source.write_text(text.replace("1.41421356D0", "sqrt(2.0D0)"))
        (work/"driver.f90").write_text(DRIVER)
        subprocess.run(["gfortran", "-O0", "-std=legacy", source, "driver.f90", "-o", "original"],
                       cwd=work, check=True)
        output = subprocess.check_output([work/"original"], input=request, text=True, cwd=work)
    values = np.array([line.split()[1:] for line in output.splitlines() if line.startswith("REF ")], float)
    assert values.shape == (len(xyz), 10)
    np.testing.assert_allclose(values[9:11, 0], [0., -.5], atol=1e-6, rtol=0)
    np.testing.assert_allclose(values[2, 0], 28., atol=.5, rtol=0)
    values *= 4184/(6.02214076e23*1.602176634e-19)
    name = "befh_leps_refined.txt" if refined else "befh_leps.txt"
    np.savetxt(destination/name, np.column_stack([xyz, values]),
               header="Coordinates (angstrom), energy (eV), Cartesian gradient (eV/angstrom)")


if __name__ == "__main__":
    main(*(Path(arg).resolve() for arg in sys.argv[1:]))
