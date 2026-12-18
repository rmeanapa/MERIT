"""Independent release checks for the self-contained QuantumModelLib batch."""

import json
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

import numpy as np


class QuantumModelLibAnalyticImportTests(unittest.TestCase):
    """Verify the four analytic imports against archived QML outputs."""

    def test_murrell_cartesian_derivatives(self):
        """Compare the full HCN to HNC path with QML option zero automatic derivatives."""
        from tests.test_chloride_ammonia_originals import native_results

        points = json.loads((Path(__file__).parent / "data/cnh_murrell_qml.json").read_text())
        self.assertEqual(len(points), 15)
        xyz = np.array([point["x"] for point in points])
        calls = [(order, x) for order in (0, 1) for x in xyz]
        calls.extend([(2, xyz[0]), (1, np.zeros((3, 3)))])
        rows = native_results("CNH_Murrell_1982", 3, calls)
        self.assertTrue(np.all(rows[-2:, 0] != 0))
        np.testing.assert_array_equal(rows[:-2, [0, -1]], 0)
        energy, gradient = np.split(rows[:-2], 2)
        np.testing.assert_array_equal(energy[:, 2:], 0)
        for table in (energy, gradient):
            np.testing.assert_allclose(table[:, 1], [p["energy"] for p in points], atol=2e-12, rtol=0)
        actual = gradient[:, 2:-1].reshape(-1, 3, 3)
        np.testing.assert_allclose(actual, [p["gradient"] for p in points], atol=2e-12, rtol=0)
        np.testing.assert_allclose(actual.sum(axis=1), 0, atol=2e-12, rtol=0)

    def test_python_adapters_validate_and_reorder_each_system(self) -> None:
        """Expose deterministic Cl-H-H, C-N-H, and H-O-O atom ordering."""

        from merit.ClH2p import check as check_clh2p
        from merit.CNH import check as check_cnh
        from merit.HOO import check as check_hoo

        clh2p, _ = check_clh2p(
            "ClH2p", "ClH2p_Botschwina_CEPA1_1988",
            [["H", 1.0, 0.0, 0.0], ["Cl", 0.0, 0.0, 0.0], ["H", -1.0, 0.0, 0.0]],
        )
        cnh, _ = check_cnh(
            "CNH", "CNH_Murrell_1982",
            [["H", 2.0, 0.0, 0.0], ["C", 0.0, 0.0, 0.0], ["N", 1.0, 0.0, 0.0]],
        )
        hoo, _ = check_hoo(
            "HOO", "HOO_DMBE_IV_1990",
            [["O", 1.0, 0.0, 0.0], ["H", 0.0, 0.0, 0.0], ["O", 2.0, 0.0, 0.0]],
        )
        np.testing.assert_allclose(clh2p[:, 0], [0.0, 1.0, -1.0])
        np.testing.assert_allclose(cnh[:, 0], [0.0, 1.0, 2.0])
        np.testing.assert_allclose(hoo[:, 0], [0.0, 1.0, 2.0])

    def test_archived_release_energies(self) -> None:
        """Match both Botschwina minima and six QML regression energies."""

        compiler = shutil.which("gfortran")
        if compiler is None:
            self.skipTest("gfortran is not available")
        repository = Path(__file__).resolve().parents[1]
        fixture = json.loads(
            (repository / "tests" / "data" / "qml_analytic_release.json").read_text()
        )
        botschwina_cnh_driver = """
program test_botschwina_cnh_import
    use merit_clh2p_botschwina_support, only: evaluate_botschwina_internal
    use merit_cnh_murrell_1982_pes,      only: evaluate_cnh => evaluate
    use merit_kinds,                     only: wp
    use merit_units,                     only: bohr_to_angstrom, hartree_to_electronvolt
    implicit none
    real(wp) :: angle, coupling(1,1,3,3), distance_1, distance_2, distances(3), energy
    real(wp) :: gradient(1,3,3), potential(1), coordinates(3,3)
    logical  :: corrected
    integer  :: point
    do point=1, 2
        read(*,*) distance_1, distance_2, angle, corrected
        call evaluate_botschwina_internal(distance_1, distance_2, angle, corrected, energy)
        write(*,'(ES26.17E3)') energy
    enddo
    do point=1, 3
        read(*,*) distances
        coordinates = 0.0_wp
        coordinates(2,1) = distances(2)
        coordinates(3,1) = (distances(2)**2+distances(1)**2-distances(3)**2)/(2.0_wp*distances(2))
        coordinates(3,2) = sqrt(max(0.0_wp, distances(1)**2-coordinates(3,1)**2))
        coordinates = coordinates*bohr_to_angstrom
        call evaluate_cnh(coordinates, 0, potential, gradient, coupling)
        energy = potential(1)/hartree_to_electronvolt
        write(*,'(ES26.17E3)') energy
    enddo
end program test_botschwina_cnh_import
"""
        hoo_driver = """
program test_hoo_import
    use merit_hoo_dmbe_iv_1990_pes, only: evaluate_hoo => evaluate
    use merit_kinds,                only: wp
    use merit_units,                only: bohr_to_angstrom, hartree_to_electronvolt
    implicit none
    real(wp) :: coupling(1,1,3,3), distances(3), energy, gradient(1,3,3)
    real(wp) :: potential(1), coordinates(3,3)
    integer  :: point
    do point=1, 3
        read(*,*) distances
        coordinates = 0.0_wp
        coordinates(2,1) = distances(2)
        coordinates(3,1) = (distances(2)**2+distances(3)**2-distances(1)**2)/(2.0_wp*distances(2))
        coordinates(3,2) = sqrt(max(0.0_wp, distances(3)**2-coordinates(3,1)**2))
        coordinates = coordinates*bohr_to_angstrom
        call evaluate_hoo(coordinates, 0, potential, gradient, coupling)
        energy = potential(1)/hartree_to_electronvolt
        write(*,'(ES26.17E3)') energy
    enddo
end program test_hoo_import
"""
        core = repository / "src" / "core"
        with tempfile.TemporaryDirectory(prefix="merit-qml-analytic-") as temporary:
            directory = Path(temporary)
            common_sources = [
                str(core / "merit_kinds.f90"), str(core / "merit_constants.f90"),
                str(core / "merit_units.f90"), str(core / "merit_status.f90"),
                str(core / "merit_geometry.f90"), str(core / "merit_finite_difference.f90"),
            ]
            actual = []
            expected = []
            driver = directory / "botschwina_cnh_driver.f90"
            executable = directory / "test_botschwina_cnh_import"
            driver.write_text(botschwina_cnh_driver)
            input_rows = []
            for distance_1, distance_2, angle, corrected, energy in fixture["botschwina"]:
                input_rows.append("{} {} {} {}".format(
                    distance_1, distance_2, angle, ".true." if corrected else ".false."
                ))
                expected.append(energy)
            for distances, energy in fixture["cnh"]:
                input_rows.append(" ".join(str(value) for value in distances))
                expected.append(energy)
            compiled = subprocess.run(
                [compiler, "-std=f2018", "-O2", "-Wall", "-Wextra", "-Werror",
                 "-Wno-unused-dummy-argument", *common_sources,
                 str(repository / "src" / "ClH2p" / "merit_clh2p_botschwina_support.f90"),
                 str(repository / "src" / "CNH" / "CNH_Murrell_1982.f90"),
                 str(driver), "-o", str(executable)],
                capture_output=True, text=True, cwd=directory,
            )
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            completed = subprocess.run(
                [str(executable)], input="\n".join(input_rows)+"\n",
                check=True, capture_output=True, text=True,
            )
            actual.extend(np.fromstring(completed.stdout, sep=" "))
            driver = directory / "hoo_driver.f90"
            executable = directory / "test_hoo_import"
            driver.write_text(hoo_driver)
            input_rows = []
            for distances, energy in fixture["hoo"]:
                input_rows.append(" ".join(str(value) for value in distances))
                expected.append(energy)
            compiled = subprocess.run(
                [compiler, "-std=f2018", "-O2", "-Wall", "-Wextra", "-Werror",
                 "-Wno-unused-dummy-argument", *common_sources,
                 str(repository / "src" / "HOO" / "HOO_DMBE_IV_1990.f90"),
                 str(driver), "-o", str(executable)],
                capture_output=True, text=True, cwd=directory,
            )
            self.assertEqual(compiled.returncode, 0, compiled.stderr)
            completed = subprocess.run(
                [str(executable)], input="\n".join(input_rows)+"\n",
                check=True, capture_output=True, text=True,
            )
            actual.extend(np.fromstring(completed.stdout, sep=" "))
        np.testing.assert_allclose(actual, expected, atol=2.0e-14, rtol=0.0)


if __name__ == "__main__":
    unittest.main()
