"""Check the three ordered NO2 + Ar fits against DiNT energies and Cartesian gradients."""

import json
import unittest
from importlib.util import find_spec
from pathlib import Path

import numpy as np

from scripts.capture_library_references import coordinates
from tests.test_chloride_ammonia_originals import native_results


MODELS = ("ArNO2_DiNT", "ArNO2_DiNT_B", "ArNO2_DiNT_C")


def reference(name):
    path = Path(__file__).parent / "data" / (name.lower() + "_original.json")
    rows = json.loads(path.read_text())
    return tuple(np.array([row[key] for row in rows]) for key in ("x", "energy", "gradient"))


class DiNTArgonTest(unittest.TestCase):
    def test_original_fortran(self):
        for name in MODELS:
            with self.subTest(surface=name):
                x, energy, gradient = reference(name)
                n, atoms, _ = x.shape
                self.assertEqual(n, 17)
                system = "ArNO2"
                for i in range(9):
                    np.testing.assert_allclose(x[i], coordinates(atoms, i+1, system_name=system), atol=2e-15, rtol=0)
                calls = [(level, xyz) for level in (0, 1) for xyz in x]
                calls.extend([(2, x[0]), (1, x[0, [1, 1, 2, 3]]), (1, np.zeros_like(x[0]))])
                rows = native_results(name, atoms, calls)
                self.assertTrue(np.all(rows[-3:, 0] != 0))
                np.testing.assert_array_equal(rows[:-3, [0, -1]], 0)
                np.testing.assert_array_equal(rows[:n, 2:], 0)
                np.testing.assert_allclose(rows[:-3, 1], np.tile(energy, 2), atol=5e-10, rtol=0)
                actual = rows[n:-3, 2:-1].reshape(gradient.shape)
                np.testing.assert_allclose(actual, gradient, atol=5e-6, rtol=0)
                np.testing.assert_allclose(actual[:, 0], gradient[:, 0], atol=1e-12, rtol=0)
                np.testing.assert_allclose(actual.sum(axis=1), 0, atol=1e-12, rtol=0)

    def test_python_order(self):
        import merit

        for name in MODELS:
            with self.subTest(surface=name):
                system = name.split("_")[0]
                if find_spec(f"merit.{system}.{name}") is None:
                    self.skipTest(f"Build {name} for Python comparisons")
                symbols = ["Ar", "N", "O", "O"]
                order = [2, 1, 3, 0]
                for xyz, energy, gradient in zip(*reference(name)):
                    geometry = [[symbols[i], *xyz[i]] for i in order]
                    p, g = merit.pg(system, name, geometry)
                    np.testing.assert_allclose(p[0], energy, atol=5e-10, rtol=0)
                    np.testing.assert_allclose(g[0], gradient[order], atol=5e-6, rtol=0)
