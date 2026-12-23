"""Check three-site water dimer energies and derivatives against the published equations."""

import math
import unittest
from importlib.util import find_spec

import numpy as np

from tests.test_chloride_ammonia_originals import native_results
from scripts.capture_library_references import coordinates


def reference(x, hydrogen_charge, sigma, epsilon):
    """Return the published interaction in eV with distances in angstrom."""
    charges = (-2*hydrogen_charge, hydrogen_charge, hydrogen_charge)
    distances = np.linalg.norm(x[:3, None]-x[None, 3:], axis=2)
    # CODATA 2022 Coulomb prefactor in eV angstrom, for charges in units of e.
    electrostatic = 14.399645468658 * np.sum(np.outer(charges, charges)/distances)
    ratio = sigma/distances[0, 0]
    return electrostatic + 4*epsilon*(ratio**12-ratio**6)/23.0605478306


class WaterDimerPairTests(unittest.TestCase):
    def test_native(self):
        models = (
            ("H4O2_SPC_1981", 0.410, 3.166, 0.1553, 1.0, 109.47),
            ("H4O2_TIP3P_1983", 0.417, 3.1507, 0.1521, 0.9572, 104.52),
            ("H4O2_SPCE_1987", 0.4238, 3.166, 0.1553, 1.0, 109.47),
        )
        for name, charge, sigma, epsilon, bond, angle in models:
            with self.subTest(surface=name):
                theta = math.radians(angle/2)
                monomer = np.array([[0, 0, 0], [bond*math.sin(theta), 0, bond*math.cos(theta)],
                                    [-bond*math.sin(theta), 0, bond*math.cos(theta)]])
                geometries = [
                    np.vstack((monomer, monomer * orientation + [0.1, 0.2, separation]))
                    for separation in (2.7, 3.0, 3.5, 4.5, 7.0)
                    for orientation in (1, -1)
                ]
                if name == "H4O2_SPC_1981":
                    geometries.extend(np.asarray(coordinates(6, i, system_name="SPC_dimer")) for i in range(1, 10))
                result = native_results(name, 6, [(1, x) for x in geometries])
                np.testing.assert_array_equal(result[:, 0], 0)
                np.testing.assert_array_equal(result[:, -1], 0)
                for row, x in zip(result, geometries):
                    energy = reference(x, charge, sigma, epsilon)
                    self.assertAlmostEqual(row[1], energy, delta=2e-9)
                    gradient = np.empty_like(x)
                    step = 1e-5
                    for index in np.ndindex(x.shape):
                        delta = np.zeros_like(x)
                        delta[index] = step
                        gradient[index] = (reference(x+delta, charge, sigma, epsilon)
                                           - reference(x-delta, charge, sigma, epsilon))/(2*step)
                    np.testing.assert_allclose(row[2:-1].reshape(x.shape), gradient, atol=2e-8, rtol=0)
                    if find_spec(f"merit.H4O2.{name}") is not None:
                        import merit

                        symbols = ("O", "H", "H", "O", "H", "H")
                        order = [3, 5, 4, 0, 2, 1]
                        geometry = [[symbols[i], *x[i]] for i in order]
                        energy, cartesian = merit.pg("H4O2", name, geometry)
                        self.assertAlmostEqual(energy[0], row[1], delta=2e-12)
                        np.testing.assert_allclose(
                            cartesian[0], row[2:-1].reshape(x.shape)[order], atol=2e-12, rtol=0,
                        )
