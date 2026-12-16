"""Compare the complete equal-mass H3+ PES with the released ExoMol potv routine."""
import unittest

import numpy as np

from tests.test_chloride_ammonia_originals import BOHR_ANGSTROM, HARTREE_EV, native_results


class MiZATePTest(unittest.TestCase):
    def test_original_jacobi_energies(self):
        # Original potv(v, r, s, cosine), /MASS/ set to 1.007537 u, g1=0.5, g2=0.
        # Distances are in bohr and energies are in hartrees.
        reference = [
            (1.65, 1.43, 0.01, 0.0005227331035601954),
            (1.4, 4, 0.3, 0.1427795223436142),
            (2, 2.1, -0.42, 0.045280357867553134),
            (1.4, 12, 0.7, 0.17004471516386138),
            (3, 3.4, 0.95, 0.14330458483159636),
            (2.7, 1.8, -0.99, 0.785625412788011),
            (1.1, 1.1, 0.1, 0.09145247978863066),
            (4, 5, 0.8, 0.2549924626751084),
            (1.8, 8, 0.5, 0.18852967092465428),
        ]
        calls = []
        expected = []
        for r, s, cosine, energy in reference:
            xyz = BOHR_ANGSTROM * np.array([
                [-r/2, 0, 0], [r/2, 0, 0], [s*cosine, s*np.sqrt(1-cosine**2), 0],
            ])
            for permutation in ([0, 1, 2], [2, 1, 0]):
                calls.append((0, xyz[permutation]))
                expected.append(energy)
        rows = native_results("H3p_MiZATeP_2017", 3, calls + [(1, xyz)])
        np.testing.assert_array_equal(rows[:-1, 0], 0)
        np.testing.assert_allclose(rows[:-1, 1]/HARTREE_EV, expected, atol=1e-13, rtol=0)
        self.assertEqual(rows[-1, 0], 1)
