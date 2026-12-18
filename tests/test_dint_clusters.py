"""Original DiNT comparisons for hydrocarbon targets, their baths and aluminum clusters."""

import json
import unittest
from importlib import import_module
from importlib.util import find_spec
from pathlib import Path

import numpy as np

from scripts.capture_library_references import coordinates
from tests.test_chloride_ammonia_originals import native_results


DATA = Path(__file__).parent / "data"
ALUMINUM = ("Aln_HalP", "Aln_ER2", "Aln_reGol", "Aln_NP_Ad", "Aln_NP_Bd")
HYDROCARBONS = ("C2H6_DiNT_TB101AJ", "C2H6_DiNT_TB101WM") + tuple(
    system + "_DiNT_TB_Exp6" for system in (
        "CH4He", "CH4Ne", "ArCH4", "CH4Kr", "C2H6He", "C2H6Ne", "ArC2H6", "C2H6Kr",
        "C2H8", "C2H6N2", "C2H6O2", "C3H6O", "C2H3He", "ArC2H4", "C3H3He",
        "ArC3H3", "ArC10H7", "C10H7He", "C10H7N2",
    )
)


def cases():
    for name in ALUMINUM + HYDROCARBONS:
        suffix = "_dint_original.json" if name in ALUMINUM else "_original.json"
        yield name.split("_")[0], name, json.loads((DATA / (name.lower()+suffix)).read_text())


class DiNTClusterTests(unittest.TestCase):
    def test_native(self):
        for system, name, data in cases():
            with self.subTest(surface=name):
                n = len(data[0]["x"])
                self.assertEqual(len(data), 15 if system == "Aln" else 13)
                for i, row in enumerate(data[:9], 1):
                    np.testing.assert_allclose(row["x"], coordinates(n, i, system_name=system), atol=2e-15, rtol=0)
                fixed = [row for row in data if len(row["x"]) == n]
                calls = [(level, row["x"]) for level in (0, 1) for row in fixed]
                calls.append((2, fixed[0]["x"]))
                result = native_results(name, n, calls)
                self.assertNotEqual(result[-1, 0], 0)
                np.testing.assert_array_equal(result[:-1, [0, -1]], 0)
                np.testing.assert_array_equal(result[:len(fixed), 2:], 0)
                energies = [row["energy"] for row in fixed]
                np.testing.assert_allclose(result[:-1, 1], energies*2, atol=1e-9, rtol=0)
                actual = result[len(fixed):-1, 2:-1].reshape(-1, n, 3)
                reference = [row["gradient"] for row in fixed]
                tolerance = 1e-9 if system == "Aln" else 5e-6
                np.testing.assert_allclose(actual, reference, atol=tolerance, rtol=0)
                np.testing.assert_allclose(actual.sum(axis=1), 0, atol=1e-10, rtol=0)

    def test_python(self):
        import merit

        for system, name, data in cases():
            with self.subTest(surface=name):
                if find_spec(f"merit.{system}.{name}") is None:
                    self.skipTest(f"Build {name} to run the labelled comparisons")
                for row in data:
                    symbols = (["Al"]*len(row["x"]) if system == "Aln"
                               else import_module("merit."+system).ATOM_SYMBOLS)
                    order = sorted(range(len(symbols)), key=symbols.__getitem__, reverse=True)
                    geometry = [[symbols[i], *row["x"][i]] for i in order]
                    energy, grad = merit.pg(system, name, geometry)
                    np.testing.assert_allclose(energy[0], row["energy"], atol=1e-9, rtol=0)
                    tolerance = 1e-9 if system == "Aln" else 5e-6
                    np.testing.assert_allclose(grad[0], np.array(row["gradient"])[order], atol=tolerance, rtol=0)

    def test_short_bond_gradient(self):
        """Check the largest C-H discrepancy against the derivative of the fitted energy."""
        import merit

        name = "C2H3He_DiNT_TB_Exp6"
        if find_spec(f"merit.C2H3He.{name}") is None:
            self.skipTest(f"Build {name} to compare Cartesian derivatives")
        row = json.loads((DATA / (name.lower()+"_original.json")).read_text())[10]
        x = np.array(row["x"])

        def geometry(coords):
            return [[symbol, *position] for symbol, position in zip(("C", "C", "H", "H", "H", "He"), coords)]

        gradient = merit.pg("C2H3He", name, geometry(x))[1][0]
        step = 1e-5
        numeric = np.empty_like(x)
        for index in np.ndindex(x.shape):
            displacement = np.zeros_like(x)
            displacement[index] = step
            values = [merit.p("C2H3He", name, geometry(x+k*displacement))[0] for k in (-2, -1, 1, 2)]
            numeric[index] = (values[0]-8*values[1]+8*values[2]-values[3])/(12*step)
        np.testing.assert_allclose(gradient, numeric, atol=2e-7, rtol=0)
