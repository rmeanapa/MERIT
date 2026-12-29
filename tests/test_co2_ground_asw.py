"""Compare the embedded ground-state CO2 fit with the released Fortran evaluator."""

import importlib.util
import json
import sys
import tempfile
import unittest
from pathlib import Path

import numpy as np


class CO2GroundASWTests(unittest.TestCase):
    """Check off-grid energies, all Cartesian derivatives and atom ordering."""

    def test_original_fortran_points(self):
        from merit.CO2 import check, reverse_order
        from scripts.build_pes import build_surface
        from scripts.export_standalone import select_surface

        source = select_surface("CO2/CO2_Ground_CCSDTF12_RKHS")
        temporary = tempfile.TemporaryDirectory(prefix="merit-co2-asw-")
        self.addCleanup(temporary.cleanup)
        root = Path(temporary.name)
        result = build_surface(source, root/"build", root/"out", root/"logs",
                               sys.executable, "meson", False)
        if not result.passed:
            self.fail(Path(result.log_path).read_text()[-4000:])
        spec = importlib.util.spec_from_file_location(source.surface_name, result.artifact_path)
        extension = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(extension)
        pes = extension.pes

        fixture = json.loads((Path(__file__).parent / "data/co2_ground_asw_original.json").read_text())
        self.assertEqual(len(fixture["points"]), 10)
        maximum_energy_error = 0.0
        maximum_gradient_error = 0.0
        for point in fixture["points"]:
            x = np.asarray(point["x"])
            energy, gradient, coupling = pes(x, 1)
            maximum_energy_error = max(maximum_energy_error, abs(energy[0]-point["energy_ev"]))
            maximum_gradient_error = max(maximum_gradient_error, np.max(abs(
                gradient[0]-point["gradient_ev_per_angstrom"])))
            np.testing.assert_array_equal(coupling, 0.0)
            reordered = [["C", *x[1]], ["O", *x[0]], ["O", *x[2]]]
            ordered_x, rank = check("CO2", "CO2_Ground_CCSDTF12_RKHS", reordered)
            reordered_energy, reordered_gradient, reordered_coupling = pes(ordered_x, 1)
            restored_energy, restored_gradient, restored_coupling = reverse_order(
                reordered_energy, reordered_gradient, reordered_coupling, reordered, rank)
            np.testing.assert_allclose(restored_energy, energy, rtol=0, atol=2.0e-7)
            np.testing.assert_allclose(restored_gradient[0], gradient[0, [1, 0, 2]],
                                       rtol=0, atol=2.0e-7)
            np.testing.assert_array_equal(restored_coupling, 0.0)
        self.assertLess(maximum_energy_error, 6.0e-8)
        self.assertLess(maximum_gradient_error, 2.0e-6)


if __name__ == "__main__":
    unittest.main()
