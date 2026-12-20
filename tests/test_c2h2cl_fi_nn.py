"""Check Cl + acetylene against energies computed by the authors' five-network evaluator."""

import json
import unittest
from importlib.util import find_spec
from pathlib import Path

import numpy as np

from tests.test_chloride_ammonia_originals import HARTREE_EV, native_results


MODEL = "C2H2Cl_FI_NN_2025"
POINTS = json.loads((Path(__file__).parent / "data/c2h2cl_fi_nn_2025_original.json").read_text())


class AcetyleneChlorineTests(unittest.TestCase):
    def test_original_fortran(self):
        calls = [(0, point["angstrom"]) for point in POINTS]
        xyz = np.array(POINTS[2]["angstrom"])
        calls.extend([(0, xyz[[0, 2, 1, 4, 3]]), (1, xyz)])
        rows = native_results(MODEL, 5, calls)
        expected = [p["hartree"] for p in POINTS] + [POINTS[2]["hartree"]]*2
        # The released evaluator intentionally rounds Morse coordinates and
        # cube-root exponents in single precision.  GNU Fortran's platform
        # dependent last bits reach 1.3e-6 eV after the absolute energy shift.
        np.testing.assert_allclose(rows[:, 1], np.asarray(expected)*HARTREE_EV, rtol=0, atol=2e-6)
        np.testing.assert_array_equal(rows[:-1, 0], 0)
        self.assertEqual(rows[-1, 0], 1)
        np.testing.assert_array_equal(rows[:, 2:], 0)

    @unittest.skipUnless(find_spec(f"merit.C2H2Cl.{MODEL}"), "requires compiled Python extension")
    def test_labeled_geometry(self):
        import merit

        symbols = ["Cl", "H", "H", "C", "C"]
        for point in POINTS:
            atoms = [[symbols[i], *point["angstrom"][i]] for i in (4, 2, 0, 1, 3)]
            energy = merit.p("C2H2Cl", MODEL, atoms)
            self.assertAlmostEqual(energy[0], point["hartree"]*HARTREE_EV, delta=2e-8)
