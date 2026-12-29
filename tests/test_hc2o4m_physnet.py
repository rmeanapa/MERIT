"""Compare embedded hydrogen-oxalate PhysNet to the released TensorFlow checkpoint."""

import json
from pathlib import Path
import unittest

import numpy as np

from tests.test_chloride_ammonia_originals import native_results


class HydrogenOxalatePhysNetTests(unittest.TestCase):
    """Check CCSD(T) energies, Cartesian gradients and labeled atom order."""

    def test_released_checkpoint(self):
        from merit.HC2O4m import check, reverse_order

        fixture = json.loads((Path(__file__).parent / "data/hc2o4m_physnet_original.json").read_text())
        points = fixture["points"]
        self.assertEqual(len(points), 11)
        surface = "HC2O4m_PhysNet_CCSDT_2025"
        calls = [(1, np.asarray(point["x"])) for point in points]
        first = np.asarray(points[0]["x"])
        supplied = [[symbol, *first[index]] for index, symbol in enumerate(fixture["atom_order"])]
        permutation = [2, 1, 0, 4, 5, 3, 6]
        supplied = [supplied[index] for index in permutation]
        ordered, rank = check("HC2O4m", surface, supplied)
        calls.append((1, ordered))
        actual = native_results(surface, 7, calls)
        np.testing.assert_array_equal(actual[:, 0], 0)
        np.testing.assert_array_equal(actual[:, -1], 0)
        np.testing.assert_allclose(actual[:-1, 1], [point["energy_ev"] for point in points],
                                   rtol=0, atol=8.0e-12)
        np.testing.assert_allclose(actual[:-1, 2:-1].reshape(-1, 7, 3),
                                   [point["gradient_ev_per_angstrom"] for point in points],
                                   rtol=0, atol=3.0e-8)
        self.assertLess(np.max(abs(actual[:-1, 2:-1].reshape(-1, 7, 3).sum(axis=1))), 2.0e-8)
        energy, gradient, coupling = reverse_order(actual[-1, 1:2],
            actual[-1, 2:-1].reshape(1, 7, 3), np.zeros((1,1,7,3)), supplied, rank)
        np.testing.assert_allclose(energy, actual[0, 1:2], rtol=0, atol=8.0e-12)
        np.testing.assert_allclose(gradient[0], actual[0, 2:-1].reshape(7,3)[permutation],
                                   rtol=0, atol=3.0e-8)
        np.testing.assert_array_equal(coupling, 0.0)


if __name__ == "__main__":
    unittest.main()
