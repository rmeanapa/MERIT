"""Compare the exchange and water models with the independently compiled i-PI routines."""

import unittest
from importlib.util import find_spec
from pathlib import Path

import numpy as np

from scripts.capture_library_references import coordinates
from tests.test_chloride_ammonia_originals import native_results


def reference(system):
    """Read site-major coordinates, energies and Cartesian derivatives in public units."""
    lines = (Path(__file__).parent / "data/ipi_triatomics.txt").read_text().splitlines()
    return np.array([list(map(float, line.split()[1:])) for line in lines if line.startswith(system + " ")])


class TriatomicTests(unittest.TestCase):
    def compare(self, system, model, symbols, tolerance):
        records = reference(system)
        if model == "ABC_LEPS_JMJ_1998":
            published = np.loadtxt(Path(__file__).parent / "data/abc_jmj_1998.txt")
            records = np.column_stack((records[:, :9], published))
        self.assertEqual(len(records), 14)
        xyz = records[:, :9].reshape(-1, 3, 3)
        np.testing.assert_array_equal(xyz[:9], [coordinates(3, i, system_name=system) for i in range(1, 10)])
        calls = [(1, point) for point in xyz]
        calls.extend([(0, xyz[0]), (2, xyz[0]), (1, np.zeros((3, 3)))])
        rows = native_results(model, 3, calls)
        np.testing.assert_array_equal(rows[:-2, 0], 0)
        np.testing.assert_array_equal(rows[-2:, 0], [1, 2])
        np.testing.assert_array_equal(rows[:, -1], 0)
        np.testing.assert_array_equal(rows[-3:, 2:], 0)
        np.testing.assert_allclose(rows[:-3, 1], records[:, 9], atol=2e-12, rtol=0)
        np.testing.assert_allclose(rows[:-3, 2:11], records[:, 10:19], atol=tolerance, rtol=0)
        if model == "ABC_LEPS_IPI_M1":
            # LEPS_M1 uses (V+ - V-)/(4h) for Bx and Cx, with h = 1e-4.
            np.testing.assert_allclose(rows[:-3, [5, 8]], 2*records[:, 19:], atol=1e-6, rtol=0)
        if find_spec(f"merit.{system}.{model}") is not None:
            import merit

            order = [2, 0, 1]
            for point, record in zip(xyz, records):
                atoms = [[symbols[i], *point[i]] for i in order]
                energy, gradient = merit.pg(system, model, atoms)
                self.assertAlmostEqual(energy[0], record[9], delta=2e-12)
                np.testing.assert_allclose(gradient[0], record[10:19].reshape(3, 3)[order], atol=tolerance, rtol=0)

    def test_exchange(self):
        self.compare("ABC", "ABC_LEPS_IPI_M1", ("A", "B", "C"), 1e-8)

    def test_published_exchange(self):
        self.compare("ABC", "ABC_LEPS_JMJ_1998", ("A", "B", "C"), 1e-8)

    def test_water(self):
        self.compare("H2O", "H2O_qTIP4PF_2009", ("O", "H", "H"), 2e-12)
