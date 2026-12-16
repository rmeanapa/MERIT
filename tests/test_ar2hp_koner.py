"""Compare Koner's separately compiled energy and projected radial derivatives."""
import json
from pathlib import Path
import unittest

import numpy as np

from tests.test_chloride_ammonia_originals import native_results


class Ar2HpTest(unittest.TestCase):
    def test_original_cartesian_gradients(self):
        records = json.loads(Path(__file__).with_name("data").joinpath("ar2hp_koner_original.json").read_text())
        rows = native_results("Ar2Hp_Koner_PIP", 3, [(1, record["x"]) for record in records])
        for record, row in zip(records, rows):
            self.assertEqual(row[0], 0)
            self.assertAlmostEqual(row[1], record["energy"], delta=2e-9)
            np.testing.assert_allclose(row[2:-1].reshape(3, 3), record["gradient"], rtol=0, atol=3e-8)
