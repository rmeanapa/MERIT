"""Check the single Konings surface supplied with Smite."""
import json
from pathlib import Path
import unittest

import numpy as np

from tests.test_chloride_ammonia_originals import native_results


class ArH2pTest(unittest.TestCase):
    def test_reactive_channels(self):
        points = json.loads(Path(__file__).with_name("data").joinpath("arh2p_konings.json").read_text())
        values = native_results("ArH2p_Konings_GPR", 3, [(1, point["x"]) for point in points])
        for point, row in zip(points, values, strict=True):
            with self.subTest(x=point["x"]):
                self.assertEqual(row[0], 0)
                self.assertAlmostEqual(row[1], point["original"], delta=1e-5)
                self.assertAlmostEqual(row[1], point["energy"], delta=1e-9)
                np.testing.assert_allclose(row[2:-1].reshape(3, 3), point["gradient"],
                                           atol=1e-8, rtol=0, equal_nan=False)
