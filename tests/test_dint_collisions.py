"""Compare DiNT monomer collisions and two-site benchmarks with separately compiled originals."""

import json
import unittest
from importlib.util import find_spec
from pathlib import Path

import numpy as np

from scripts.capture_library_references import coordinates
from tests.test_chloride_ammonia_originals import native_results


SYSTEMS = {
    "ArHO2": (("Ar", "H", "O", "O"), [2, 3, 1, 0], ("Exp6",)),
    "HeHO2": (("He", "H", "O", "O"), [2, 3, 1, 0], ("Exp6",)),
    "HO2N2": ("HOONN", [3, 1, 0, 4, 2], ("LS", "LSB", "LSC", "LS3C", "LSD", "LSE")),
    "H3O3": ("HOOOHH", [1, 0, 2, 4, 3, 5], ("LS2",)),
    "X2": ("XX", [1, 0], ("BUCK", "LJ", "1DSO_DPEM", "1DSO2_DPEM")),
}


def cases():
    for system, (symbols, permutation, variants) in SYSTEMS.items():
        for variant in variants:
            name = system + "_DiNT_" + variant
            fixture = Path(__file__).parent / "data" / (name.lower() + "_original.json")
            rows = json.loads(fixture.read_text())
            yield system, name, symbols, permutation, rows


class DiNTCollisionTests(unittest.TestCase):
    def test_native(self):
        for system, name, symbols, _, rows in cases():
            with self.subTest(model=name):
                n = len(symbols)
                self.assertEqual(len(rows), 17)
                for index, row in enumerate(rows[:9], 1):
                    np.testing.assert_allclose(row["x"], coordinates(n, index, system_name=system), atol=2e-15, rtol=0)
                matrix = name.endswith("_DPEM")
                calls = [(level, row["x"]) for level in (0, 1) for row in rows]
                calls.extend([(1, np.zeros((n, 3))), (2, rows[0]["x"])])
                output = native_results(name, n, calls, 2 if matrix else 1)
                self.assertTrue(np.all(output[-2:, 0] != 0))
                np.testing.assert_array_equal(output[:-2, 0], 0)
                size = 4 if matrix else 1
                np.testing.assert_array_equal(output[:len(rows), 1+size:], 0)
                energy = np.array([np.ravel(row["energy"], order="F") for row in rows])
                gradient = np.array([np.ravel(row["gradient"], order="F" if matrix else "C") for row in rows])
                # LSE has especially strong cancellation in the fitted cross terms.
                e_tol, g_tol = (5e-9, 1e-5) if name.endswith("LSE") else (5e-10, 5e-6)
                if system == "X2":
                    e_tol = g_tol = 1e-12
                np.testing.assert_allclose(output[:-2, 1:1+size], np.tile(energy, (2, 1)), atol=e_tol, rtol=0)
                actual = output[len(rows):-2, 1+size:]
                if not matrix:
                    np.testing.assert_array_equal(actual[:, -1], 0)
                    actual = actual[:, :-1]
                np.testing.assert_allclose(actual, gradient, atol=g_tol, rtol=0)

    def test_labelled_atoms(self):
        import merit

        for system, name, symbols, permutation, rows in cases():
            with self.subTest(model=name):
                if find_spec(f"merit.{system}.{name}") is None:
                    self.skipTest(f"Build {name} to compare Python results")
                for row in rows:
                    geometry = [[symbols[i], *row["x"][i]] for i in permutation]
                    if name.endswith("_DPEM"):
                        energy, gradient = merit.ug(system, name, geometry)
                    else:
                        p, g = merit.pg(system, name, geometry)
                        energy, gradient = p[0], g[0]
                    np.testing.assert_allclose(energy, row["energy"], atol=5e-9, rtol=0)
                    expected = np.array(row["gradient"])[..., permutation, :]
                    np.testing.assert_allclose(gradient, expected, atol=1e-5, rtol=0)
                    np.testing.assert_allclose(gradient.sum(axis=-2), 0, atol=1e-10, rtol=0)
