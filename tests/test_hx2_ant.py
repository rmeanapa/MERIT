"""Compare all three modern H-X-X benchmarks to the ANT 2023.B Fortran outputs."""

import json
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

import numpy as np

from merit.core.python.units import BOHR_TO_ANGSTROM, HARTREE_TO_EV
from scripts.build_pes import core_fortran_dependencies
from scripts.capture_library_references import coordinates


ROOT = Path(__file__).resolve().parents[1]
REFERENCE = ROOT / "tests/data/hx2_ant_original.json"
DRIVER = """
program compare_hx2
    use merit_kinds, only: wp
    use merit_VARIANT_pes, only: evaluate_ad => evaluate
    use merit_VARIANT_dpem_pes, only: evaluate_dpem => evaluate
    implicit none
    real(wp) :: x(3,3), u(2,2), ug(2,2,3,3), p(2), g(2,3,3), d(2,2,3,3)
    integer :: ios
    do
        read(*,*,iostat=ios) x
        if( ios /= 0 ) exit
        call evaluate_dpem(x, 1, u, ug)
        call evaluate_ad(x, 2, p, g, d)
        write(*,'(*(es26.17e3))') u, p, ug, g, d
    enddo
end program compare_hx2
"""


@unittest.skipUnless(shutil.which("gfortran"), "requires GNU Fortran")
class HX2ANTTests(unittest.TestCase):
    """Check the released matrix, energies, derivatives and coupling magnitudes."""

    def test_original_fortran_outputs(self):
        release = json.loads(REFERENCE.read_text())
        for variant, model in release["models"].items():
            with self.subTest(variant=variant):
                self.compare_variant(variant, model["points"])

    def compare_variant(self, variant, points):
        name = f"HX2_ANT_{variant}_2023"
        source = ROOT / "src/HX2" / f"{name}.f90"
        dpem = ROOT / "src/HX2" / f"{name}_DPEM.f90"
        support = ROOT / "src/HX2/merit_hx2_models.f90"
        for index, point in enumerate(points[:9], 1):
            self.assertEqual(point["label"], f"catalog_{index}")
            np.testing.assert_array_equal(point["xyz_angstrom"], coordinates(3, index, "HX2"))
        with tempfile.TemporaryDirectory(prefix="hx2-ant-") as directory:
            root = Path(directory)
            driver = root / "driver.f90"
            driver.write_text(DRIVER.replace("VARIANT", name.lower()))
            exe = root / "evaluate"
            core = core_fortran_dependencies(source.read_text(), [support])
            subprocess.run(["gfortran", "-std=f2018", "-Wall", "-Wextra", "-Werror", "-O0", "-fcheck=all",
                            *map(str, core), str(support), str(source), str(dpem), str(driver), "-o", str(exe)],
                           cwd=root, check=True, capture_output=True)
            lines = [" ".join(map(str, np.asarray(point["xyz_angstrom"]).T.ravel())) for point in points]
            output = subprocess.run([exe], input="\n".join(lines)+"\n", capture_output=True, text=True,
                                    cwd=root, check=True).stdout
        actual = np.fromstring(output, sep=" ").reshape(len(points), 96)
        gradient_scale = HARTREE_TO_EV/BOHR_TO_ANGSTROM
        for row, point in zip(actual, points):
            with self.subTest(variant=variant, geometry=point["label"]):
                matrix = row[:4].reshape(2, 2, order="F")
                energies = row[4:6]
                matrix_gradient = row[6:42].reshape(2, 2, 3, 3, order="F")
                energy_gradient = row[42:60].reshape(2, 3, 3, order="F")
                couplings = row[60:].reshape(2, 2, 3, 3, order="F")
                original_matrix = np.asarray(point["u_hartree"])*HARTREE_TO_EV
                original_energies = np.asarray(point["v_hartree"])*HARTREE_TO_EV
                original_matrix_gradient = np.transpose(point["gu_hartree_per_bohr"], (2, 3, 1, 0))*gradient_scale
                original_energy_gradient = np.transpose(point["gv_hartree_per_bohr"], (2, 1, 0))*gradient_scale
                original_couplings = np.transpose(point["d_per_bohr"], (2, 3, 1, 0))/BOHR_TO_ANGSTROM
                np.testing.assert_allclose(matrix, original_matrix, rtol=2e-12, atol=1e-10)
                np.testing.assert_allclose(energies, original_energies, rtol=2e-12, atol=1e-10)
                np.testing.assert_allclose(matrix_gradient, original_matrix_gradient, rtol=2e-5, atol=2e-5)
                np.testing.assert_allclose(energy_gradient, original_energy_gradient, rtol=2e-5, atol=2e-5)
                np.testing.assert_allclose(np.abs(couplings), np.abs(original_couplings), rtol=2e-4, atol=2e-4)
                np.testing.assert_allclose(couplings[0,1], -couplings[1,0], atol=1e-12)


if __name__ == "__main__":
    unittest.main()
