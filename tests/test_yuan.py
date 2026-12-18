"""Compare both 2015 reactive networks with the authors' fixed-form evaluators."""
import json
from pathlib import Path
import unittest

import numpy as np

from tests.test_chloride_ammonia_originals import native_results


class YuanTests(unittest.TestCase):
    def test_original_fortran(self):
        data = json.loads(Path(__file__).with_name("data").joinpath("yuan_original.json").read_text())
        for name in ("LiH2_Yuan_2015", "H2S_Yuan_2015"):
            points = data[name]
            self.assertEqual(len(points), 19)
            rows = native_results(name, 3, [(1, point["x"]) for point in points])
            self.assertEqual(rows.shape, (19, 12))
            for point, row in zip(points, rows):
                with self.subTest(surface=name, geometry=point["x"]):
                    self.assertEqual(row[0], 0)
                    self.assertAlmostEqual(row[1], point["energy"], delta=2e-11)
                    np.testing.assert_allclose(row[2:-1].reshape(3, 3), point["gradient"],
                                               atol=3e-7, rtol=0, equal_nan=False)
