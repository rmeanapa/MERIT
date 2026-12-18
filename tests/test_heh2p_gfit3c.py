"""GFIT3C HeH2+ comparisons against the authors' Example-ABB fit3d routine."""

import json
import unittest
from pathlib import Path

import numpy as np

from scripts.capture_library_references import coordinates
from tests.test_chloride_ammonia_originals import native_results


class Gfit3cTest(unittest.TestCase):
    def test_exchange_and_original_grid(self):
        points = json.loads((Path(__file__).parent / "data/heh2p_gfit3c_original.json").read_text())
        x = np.array([p["x"] for p in points])
        energy = np.array([p["energy"] for p in points])
        gradient = np.array([p["gradient"] for p in points])
        self.assertEqual(x.shape, (15+555, 3, 3))
        for i in range(9):
            np.testing.assert_allclose(x[i], coordinates(3, i+1, system_name="HeH2p"), atol=2e-15, rtol=0)
        order = [1, 0, 2]
        calls = [(1, xyz) for xyz in x] + [(1, xyz[order]) for xyz in x]
        calls.append((1, np.eye(3)*100))
        step = 2e-5
        for xyz in x[:15]:
            for delta in np.eye(9).reshape(9, 3, 3)*step:
                calls.extend([(0, xyz+delta), (0, xyz-delta)])
        calls.extend([(1, np.zeros((3, 3))), (2, x[0])])
        rows = native_results("HeH2p_GFIT3C_ABB", 3, calls)
        self.assertTrue(np.all(rows[-2:, 0] != 0))
        np.testing.assert_array_equal(rows[:-2, 0], 0)
        np.testing.assert_array_equal(rows[:-2, -1], 0)
        n = len(x)
        for block, expected in ((rows[:n], gradient), (rows[n:2*n], gradient[:, order])):
            np.testing.assert_allclose(block[:, 1], energy, atol=3e-12, rtol=0)
            actual = block[:, 2:-1].reshape(gradient.shape)
            np.testing.assert_allclose(actual, expected, atol=8e-12, rtol=0)
            np.testing.assert_allclose(actual.sum(axis=1), 0, atol=1e-12, rtol=0)
        np.testing.assert_allclose(rows[2*n], 0, atol=1e-40, rtol=0)
        displaced = rows[2*n+1:-2]
        np.testing.assert_array_equal(displaced[:, 2:], 0)
        numerical = (displaced[::2, 1]-displaced[1::2, 1])/(2*step)
        np.testing.assert_allclose(numerical.reshape(-1, 3, 3), gradient[:15], atol=2e-6, rtol=0)

    def test_python_reordered_gradient(self):
        from importlib.util import find_spec

        import merit

        if find_spec("merit.HeH2p.HeH2p_GFIT3C_ABB") is None:
            self.skipTest("Build the HeH2p_GFIT3C_ABB extension for the Python comparison")
        fixture = Path(__file__).parent / "data/heh2p_gfit3c_original.json"
        symbols = ("H", "H", "He")
        for point in json.loads(fixture.read_text()):
            for order in ([2, 0, 1], [1, 2, 0]):
                geometry = [[symbols[i], *point["x"][i]] for i in order]
                energy, gradient = merit.pg("HeH2p", "HeH2p_GFIT3C_ABB", geometry)
                np.testing.assert_allclose(energy[0], point["energy"], atol=3e-12, rtol=0)
                expected = np.asarray(point["gradient"])[order]
                np.testing.assert_allclose(gradient[0], expected, atol=8e-12, rtol=0)
