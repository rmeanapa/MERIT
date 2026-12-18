"""GFIT4C H4 comparisons against the authors' Example-AAAA fit6d routine."""

import json
import unittest
from pathlib import Path

import numpy as np

from scripts.capture_library_references import coordinates
from tests.test_chloride_ammonia_originals import native_results


class Gfit4cTest(unittest.TestCase):
    def test_exchange_and_original_grid(self):
        points = json.loads((Path(__file__).parent / "data/h4_gfit4c_original.json").read_text())
        x = np.array([p["x"] for p in points])
        energy = np.array([p["energy"] for p in points])
        gradient = np.array([p["gradient"] for p in points])
        self.assertEqual(x.shape, (15+850, 4, 3))
        for i in range(9):
            np.testing.assert_allclose(x[i], coordinates(4, i+1, system_name="H4"), atol=2e-15, rtol=0)
        order = [3, 1, 0, 2]
        calls = [(1, xyz) for xyz in x] + [(1, xyz[order]) for xyz in x]
        calls.append((1, np.arange(12).reshape(4, 3)*100))
        step = 2e-5
        for xyz in x[:15]:
            for delta in np.eye(12).reshape(12, 4, 3)*step:
                calls.extend([(0, xyz+delta), (0, xyz-delta)])
        calls.extend([(1, np.zeros((4, 3))), (2, x[0])])
        rows = native_results("H4_GFIT4C_AAAA", 4, calls)
        self.assertTrue(np.all(rows[-2:, 0] != 0))
        np.testing.assert_array_equal(rows[:-2, 0], 0)
        np.testing.assert_array_equal(rows[:-2, -1], 0)
        n = len(x)
        for block, expected in ((rows[:n], gradient), (rows[n:2*n], gradient[:, order])):
            np.testing.assert_allclose(block[:, 1], energy, atol=2e-12, rtol=0)
            actual = block[:, 2:-1].reshape(gradient.shape)
            np.testing.assert_allclose(actual, expected, atol=3e-12, rtol=0)
            np.testing.assert_allclose(actual.sum(axis=1), 0, atol=1e-12, rtol=0)
        np.testing.assert_allclose(rows[2*n], 0, atol=1e-40, rtol=0)
        displaced = rows[2*n+1:-2]
        np.testing.assert_array_equal(displaced[:, 2:], 0)
        numerical = (displaced[::2, 1]-displaced[1::2, 1])/(2*step)
        np.testing.assert_allclose(numerical.reshape(-1, 4, 3), gradient[:15], atol=2e-6, rtol=0)
