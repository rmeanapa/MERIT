"""Compare exchange and vibrational models with independent reference implementations."""

import unittest
from importlib.util import find_spec
from pathlib import Path

import numpy as np

from scripts.capture_library_references import SURFACE_GEOMETRY_SYSTEMS, coordinates
from tests.test_chloride_ammonia_originals import native_results


def reference(system):
    """Read site-major coordinates, energies and Cartesian derivatives in public units."""
    lines = (Path(__file__).parent / "data/ipi_triatomics.txt").read_text().splitlines()
    return np.array([list(map(float, line.split()[1:])) for line in lines if line.startswith(system + " ")])


class TriatomicTests(unittest.TestCase):
    def compare(self, system, model, symbols, tolerance, fixture=None, count=14, energy_tol=2e-12):
        n = len(symbols)
        width = 3*n
        records = np.loadtxt(Path(__file__).parent / "data" / fixture) if fixture else reference(system)
        if model == "ABC_LEPS_JMJ_1998":
            published = np.loadtxt(Path(__file__).parent / "data/abc_jmj_1998.txt")
            records = np.column_stack((records[:, :9], published))
        self.assertEqual(len(records), count)
        xyz = records[:, :width].reshape(-1, n, 3)
        geometry = SURFACE_GEOMETRY_SYSTEMS.get((system, model), system)
        np.testing.assert_array_equal(xyz[:9], [coordinates(n, i, system_name=geometry) for i in range(1, 10)])
        calls = [(1, point) for point in xyz]
        calls.extend([(0, xyz[0]), (2, xyz[0]), (1, np.zeros((n, 3)))])
        rows = native_results(model, n, calls)
        np.testing.assert_array_equal(rows[:-2, 0], 0)
        np.testing.assert_array_equal(rows[-2:, 0], [1, 2])
        np.testing.assert_array_equal(rows[:, -1], 0)
        np.testing.assert_array_equal(rows[-3:, 2:], 0)
        self.assertAlmostEqual(rows[-3, 1], records[0, width], delta=energy_tol)
        np.testing.assert_allclose(rows[:-3, 1], records[:, width], atol=energy_tol, rtol=0)
        np.testing.assert_allclose(rows[:-3, 2:-1], records[:, width+1:2*width+1], atol=tolerance, rtol=0)
        if model == "ABC_LEPS_IPI_M1":
            # LEPS_M1 uses (V+ - V-)/(4h) for Bx and Cx, with h = 1e-4.
            np.testing.assert_allclose(rows[:-3, [5, 8]], 2*records[:, 19:], atol=1e-6, rtol=0)
        if find_spec(f"merit.{system}.{model}") is not None:
            import merit

            order = [2, 0, 3, 1] if system in ("H2NSi", "H2SiN") else [n-1, *range(n-1)]
            if system == "H4O2":
                order = [3, 5, 4, 0, 2, 1]
            for point, record in zip(xyz, records):
                atoms = [[symbols[i], *point[i]] for i in order]
                energy, gradient = merit.pg(system, model, atoms)
                self.assertAlmostEqual(energy[0], record[width], delta=energy_tol)
                expected = record[width+1:2*width+1].reshape(n, 3)
                np.testing.assert_allclose(gradient[0], expected[order], atol=tolerance, rtol=0)

    def test_exchange(self):
        self.compare("ABC", "ABC_LEPS_IPI_M1", ("A", "B", "C"), 1e-8)

    def test_published_exchange(self):
        self.compare("ABC", "ABC_LEPS_JMJ_1998", ("A", "B", "C"), 1e-8)

    def test_water(self):
        self.compare("H2O", "H2O_qTIP4PF_2009", ("O", "H", "H"), 2e-12)

    def test_spring_exchange(self):
        self.compare("ABCD", "ABCD_LEPS_IPI_M2", ("A", "B", "C", "D"), 2e-10, "leps_m2.txt")

    def test_harmonic_water(self):
        self.compare("H2O", "H2O_QML_TIPS_2022", ("O", "H", "H"), 2e-10, "qml_tips.txt")

    def test_linear_proton_transfer(self):
        self.compare("AHB", "AHB_MGB_2006", ("A", "H", "B"), 2e-10, "qml_hbond.txt", count=16)

    def test_chloronium_b3lyp(self):
        self.compare("ClH2p", "ClH2p_B3LYP_V2_2023", ("Cl", "H", "H"), 2e-10,
                     "qml_clh2p.txt", count=16, energy_tol=4e-11)

    def test_hbond_confined(self):
        self.compare("AHB", "AHB_QML_Confined", ("A", "H", "B"), 2e-10,
                     "qml_hbond_confined.txt", count=16, energy_tol=4e-11)

    def test_h2sinf12b(self):
        self.compare("H2SiN", "H2SiN_RCCSDT_F12b_2011", ("Si", "N", "H", "H"), 2e-10,
                     "qml_h2sinf12b.txt", count=16, energy_tol=4e-11)

    def test_h2sincc(self):
        self.compare("H2SiN", "H2SiN_RCCSDT_AV5Z_2011", ("Si", "N", "H", "H"), 2e-10,
                     "qml_h2sincc.txt", count=16, energy_tol=4e-11)

    def test_h2nsicc(self):
        self.compare("H2NSi", "H2NSi_RCCSDT_AV5Z_2011", ("N", "Si", "H", "H"), 2e-10,
                     "qml_h2nsicc.txt", count=16, energy_tol=4e-11)

    def test_published_spring_exchange(self):
        self.compare("ABCD", "ABCD_LEPS_JMJ_1998", ("A", "B", "C", "D"), 2e-10, "jmj_m2.txt", count=15)

    def test_four_site_water(self):
        for model, fixture in [("H4O2_TIP4P_Ew_2004", "tip4pew.txt"), ("H4O2_TIP4P_FB_2014", "tip4pfb.txt"),
                               ("H4O2_TIP4P_Original_1983", "tip4p_original.txt"),
                               ("H4O2_TIP4P_2005", "tip4p_2005.txt")]:
            with self.subTest(model=model):
                self.compare("H4O2", model, ("O", "H", "H", "O", "H", "H"), 3e-9,
                             fixture, count=15, energy_tol=1e-9)

    def test_beryllium_exchange(self):
        # Check the original POTLIB constant and a separate full-precision replay.
        for fixture, tolerance in [("befh_leps.txt", 4e-8), ("befh_leps_refined.txt", 2e-12)]:
            with self.subTest(reference=fixture):
                self.compare("BeFH", "BeFH_LEPS_SCGZ_1978", ("Be", "F", "H"), tolerance,
                             fixture, count=15, energy_tol=tolerance)

    def test_three_and_five_site_water(self):
        for model, fixture in [("H4O2_TIP3P_FB_2014", "tip3pfb.txt"), ("H4O2_TIP5P_2000", "tip5p.txt")]:
            with self.subTest(model=model):
                self.compare("H4O2", model, ("O", "H", "H", "O", "H", "H"), 3e-9,
                             fixture, count=15, energy_tol=1e-9)
