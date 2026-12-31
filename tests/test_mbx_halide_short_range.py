"""Compare the 2B component to the energy evaluator in MBX 0e01b75b."""
from pathlib import Path
import subprocess
import tempfile
import unittest


class HalidePolynomialTests(unittest.TestCase):
    def test_switched_polynomials(self):
        root = Path(__file__).resolve().parents[1]
        program = """
program reference
    use merit_kinds, only: wp
    use merit_mbx_halide_polynomial, only: short_range
    implicit none
    integer :: i
    integer, parameter :: ions(4) = [17, 9, 35, 53]
    real(wp) :: xyz(3,4)
    xyz(:,1) = 0.0_wp
    xyz(:,2) = [0.95953519_wp, 0.00993048_wp, -0.02817115_wp]
    xyz(:,3) = [-0.31093854_wp, 0.70163128_wp, 0.5767415_wp]
    xyz(:,4) = [0.0_wp, 0.0_wp, 4.0_wp]
    do i = 1, 4
        write(*,'(es25.16)') short_range(ions(i),xyz)
    enddo
end program
"""
        with tempfile.TemporaryDirectory() as tmp:
            Path(tmp,"reference.f90").write_text(program)
            subprocess.run(["gfortran", "-std=f2008", root/"src/core/merit_kinds.f90",
                            root/"src/core/merit_mbx_halide_polynomial.f90", "reference.f90",
                            "-o", "reference"], cwd=tmp, check=True)
            energies = subprocess.check_output(["./reference"], cwd=tmp, text=True).split()
        expected = [0.099141046830554316, 0.02787617111275904,
                    0.19399692500119156, 0.47310889487414304]
        self.assertEqual(len(energies), len(expected))
        for energy, reference in zip(energies,expected):
            self.assertAlmostEqual(float(energy),reference,delta=1e-11)
