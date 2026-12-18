"""Ordered NO2 dissociation against the DiNT pot/no2.f Cartesian driver."""

import json
import unittest
from importlib.util import find_spec
from pathlib import Path

import numpy as np

from scripts.capture_library_references import coordinates
from tests.test_chloride_ammonia_originals import native_results


class DiNTDissociationTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        points = json.loads((Path(__file__).parent / "data/no2_dint_original.json").read_text())
        cls.xyz = np.array([p["x"] for p in points])
        cls.energy = np.array([p["energy"] for p in points])
        cls.gradient = np.array([p["gradient"] for p in points])

    def test_original(self):
        self.assertEqual(self.xyz.shape, (16, 3, 3))
        for i in range(9):
            np.testing.assert_allclose(self.xyz[i], coordinates(3, i+1, system_name="NO2_DiNT"), atol=2e-15, rtol=0)
        calls = [(order, x) for order in (0, 1) for x in self.xyz]
        calls.extend([(1, np.zeros((3, 3))), (2, self.xyz[0])])
        rows = native_results("NO2_DiNT", 3, calls)
        self.assertTrue(np.all(rows[-2:, 0] != 0))
        np.testing.assert_array_equal(rows[:-2, [0, -1]], 0)
        energies, gradients = np.split(rows[:-2], 2)
        np.testing.assert_array_equal(energies[:, 2:], 0)
        for group in (energies, gradients):
            np.testing.assert_allclose(group[:, 1], self.energy, atol=5e-10, rtol=0)
        actual = gradients[:, 2:-1].reshape(self.gradient.shape)
        np.testing.assert_allclose(actual, self.gradient, atol=5e-6, rtol=0)
        np.testing.assert_allclose(actual.sum(axis=1), 0, atol=1e-12, rtol=0)

    def test_ordered_python(self):
        import merit

        if find_spec("merit.NO2.NO2_DiNT") is None:
            self.skipTest("Build NO2_DiNT for the Python interface test")
        for x, e, g in zip(self.xyz, self.energy, self.gradient):
            for order in ([2, 0, 1], [0, 2, 1]):
                geometry = [["OON"[i], *x[i]] for i in order]
                p, gradient = merit.pg("NO2", "NO2_DiNT", geometry)
                np.testing.assert_allclose(p[0], e, atol=5e-10, rtol=0)
                np.testing.assert_allclose(gradient[0], g[order], atol=5e-6, rtol=0)
