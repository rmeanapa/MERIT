"""Compare ground-state HO2 energy and projected radial derivatives."""
import json
from pathlib import Path
import unittest

import numpy as np

from tests.test_chloride_ammonia_originals import native_results


class HooGroundTest(unittest.TestCase):
    def test_original_cartesian_gradients(self):
        records = json.loads(Path(__file__).with_name("data").joinpath("hoo_ground_original.json").read_text())
        rows = native_results("HOO_Xie_Guo_Ground_2007", 3, [(1, record["x"]) for record in records])
        for record, row in zip(records, rows, strict=True):
            self.assertEqual(row[0], 0)
            self.assertAlmostEqual(row[1], record["energy"], delta=2e-11)
            np.testing.assert_allclose(row[2:-1].reshape(3, 3), record["gradient"], rtol=0, atol=2e-10)
