"""Compare both HBr abstraction models with the original de Oliveira-Filho releases."""

import json
import unittest
from pathlib import Path

import numpy as np

from tests.test_chloride_ammonia_originals import native_results


class BromineAbstractionTest(unittest.TestCase):
    def test_original_fortran(self):
        for surface, symbols, tolerance in (
            ("HOBr_3App_PIP", ["H", "O", "Br"], 6e-8),
            ("H2OBr_PIP", ["H", "H", "O", "Br"], 2e-8),
        ):
            with self.subTest(surface=surface):
                system = surface.split("_")[0]
                fixture = Path(__file__).parent / "data" / (system.lower() + "_original.json")
                points = json.loads(fixture.read_text())
                self.assertEqual(len(points), 15)
                calls = [(order, np.asarray(p["x"])) for order in (0, 1) for p in points]
                rows = native_results(surface, len(symbols), calls)
                np.testing.assert_array_equal(rows[:, [0, -1]], 0)
                energy, gradient = np.split(rows, 2)
                np.testing.assert_array_equal(energy[:, 2:], 0)
                np.testing.assert_allclose(energy[:, 1], gradient[:, 1], atol=1e-11, rtol=0)
                expected = [p["energy"] for p in points]
                np.testing.assert_allclose(gradient[:, 1], expected, atol=tolerance, rtol=0)
                actual = gradient[:, 2:-1].reshape(len(points), len(symbols), 3)
                np.testing.assert_allclose(actual, [p["gradient"] for p in points], atol=tolerance, rtol=0)

    def test_python_atom_order(self):
        import merit
        from importlib.util import find_spec
        for surface, symbols in (("HOBr_3App_PIP", ["H", "O", "Br"]),
                                 ("H2OBr_PIP", ["H", "H", "O", "Br"])):
            system = surface.split("_")[0]
            fixture = Path(__file__).parent / "data" / (system.lower() + "_original.json")
            if find_spec(f"merit.{system}.{surface}") is None:
                self.skipTest(f"Build the {surface} extension to test merit.pg")
            order = [-1, -2, *range(len(symbols)-2)]
            for point in json.loads(fixture.read_text()):
                geometry = [[symbols[i], *point["x"][i]] for i in order]
                e, g = merit.pg(system, surface, geometry)
                np.testing.assert_allclose(e[0], point["energy"], atol=6e-8, rtol=0)
                np.testing.assert_allclose(g[0], np.asarray(point["gradient"])[order], atol=6e-8, rtol=0)
