"""Check the nine-coordinate CHFClBr force field against QuantumModelLib."""

import json
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

import numpy as np


class CHFClBrQMLNativeTests(unittest.TestCase):
    """Compare energy, every Q gradient and every Q Hessian element."""

    def test_original_qml_outputs(self):
        compiler = shutil.which("gfortran")
        if compiler is None:
            self.skipTest("gfortran is unavailable")
        root = Path(__file__).resolve().parents[1]
        fixture = json.loads((root / "tests/data/chfclbr_qml_original.json").read_text())
        points = fixture["points"]
        self.assertEqual(len(points), 9)
        driver = """program check_chfclbr
    use merit_kinds, only: wp
    use merit_chfclbr_qml_bqff, only: evaluate_native
    implicit none
    integer :: ios, i, j
    real(wp) :: q(9), energy, gradient(9), hessian(9,9)
    do
        read(*,*,iostat=ios) q
        if( ios /= 0 ) exit
        call evaluate_native(q, energy, gradient, hessian)
        write(*,'(91es26.17)') energy, gradient, ((hessian(i,j),i=1,9),j=1,9)
    enddo
end program check_chfclbr
"""
        with tempfile.TemporaryDirectory(prefix="merit-chfclbr-") as temp:
            directory = Path(temp)
            (directory / "driver.f90").write_text(driver)
            source = root / "src/CHFClBr"
            subprocess.run([
                compiler, "-std=f2018", "-O2", "-Wall", "-Wextra", "-Werror",
                str(root / "src/core/merit_kinds.f90"),
                str(source / "merit_chfclbr_qff_parameters.f90"),
                str(source / "CHFClBr_QML_bQFF.f90"),
                "driver.f90", "-o", "driver",
            ], cwd=directory, capture_output=True, text=True, check=True)
            rows = [" ".join(str(value) for value in point["q"]) for point in points]
            result = subprocess.run([str(directory / "driver")], input="\n".join(rows)+"\n",
                                    cwd=directory, capture_output=True, text=True, check=True)
        actual = np.array([[float(value) for value in line.split()]
                           for line in result.stdout.splitlines()])
        self.assertEqual(actual.shape, (9, 91))
        expected = np.array([
            [point["energy_hartree"], *point["gradient_hartree_per_bohr"],
             *np.asarray(point["hessian_hartree_per_bohr2"]).reshape(-1, order="F")]
            for point in points
        ])
        np.testing.assert_allclose(actual[:, :10], expected[:, :10], atol=6.0e-16, rtol=0)
        np.testing.assert_allclose(actual[:, 10:], expected[:, 10:], atol=3.0e-12, rtol=0)


if __name__ == "__main__":
    unittest.main()
