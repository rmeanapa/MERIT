"""H + H2 exchange against the MADWAVE3 H + HD example."""

import json
import unittest
from pathlib import Path

import numpy as np

from merit.core.python.units import BOHR_TO_ANGSTROM
from scripts.capture_library_references import coordinates
from tests.test_chloride_ammonia_originals import native_results


class MadwaveExchangeTest(unittest.TestCase):
    def test_original_and_cartesian_derivatives(self):
        points = json.loads((Path(__file__).parent / "data/h3_madwave3_original.json").read_text())
        x = np.array([p["x"] for p in points])
        e = np.array([p["energy"] for p in points])
        g = np.array([p["gradient"] for p in points])
        self.assertEqual(x.shape, (16, 3, 3))
        for i in range(9):
            np.testing.assert_allclose(x[i], coordinates(3, i+1, system_name="H3"), atol=2e-15, rtol=0)
        order = [2, 0, 1]
        calls = [(1, xyz) for xyz in x] + [(1, xyz[order]) for xyz in x]
        reference = BOHR_TO_ANGSTROM*np.array([[-.7, 0, 0], [.7, 0, 0], [0, np.sqrt(100**2-.7**2), 0]])
        calls.extend([(0, reference), (2, x[0])])
        step = 2e-6
        for xyz in x:
            for delta in np.eye(9).reshape(9, 3, 3)*step:
                calls.extend([(0, xyz+delta), (0, xyz-delta)])
        rows = native_results("H3_MADWAVE3_FI_NN_2024", 3, calls)
        n = len(x)
        self.assertNotEqual(rows[2*n+1, 0], 0)
        np.testing.assert_array_equal(np.delete(rows[:, 0], 2*n+1), 0)
        np.testing.assert_array_equal(rows[:, -1], 0)
        self.assertAlmostEqual(rows[2*n, 1], 0., places=11)
        for block, expected in ((rows[:n], g), (rows[n:2*n], g[:, order])):
            np.testing.assert_allclose(block[:, 1], e, atol=1e-12, rtol=0)
            np.testing.assert_allclose(block[:, 2:-1].reshape(g.shape), expected, atol=2e-12, rtol=0)
        displaced = rows[2*n+2:]
        np.testing.assert_array_equal(displaced[:, 2:], 0)
        numerical = (displaced[::2, 1]-displaced[1::2, 1])/(2*step)
        np.testing.assert_allclose(numerical.reshape(g.shape), g, atol=5e-8, rtol=0)
