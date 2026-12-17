"""Replay the authors' q-AQUA energies and all gradient rows through the public labeled API."""

import importlib.util
import json
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

import numpy as np

import merit
import merit.WaterCluster as water
from merit.core.python.units import HARTREE_TO_EV


class QAquaReferenceTest(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        """Build the public extension in isolation when testing a source checkout."""
        name = "WaterCluster_qAQUA_2022"
        if importlib.util.find_spec(f"merit.WaterCluster.{name}") is not None:
            return
        root = Path(__file__).resolve().parents[1]
        temporary = tempfile.TemporaryDirectory()
        cls.addClassCleanup(temporary.cleanup)
        work = Path(temporary.name)
        subprocess.run([sys.executable, str(root / "scripts/build_pes.py"),
                        "--surface", name, "--output-root", str(work),
                        "--report", str(work / "report.json"), "--log-root", str(work / "logs")],
                       cwd=root, check=True)
        compiled = str(work / "WaterCluster")
        water.__path__.append(compiled)
        cls.addClassCleanup(water.__path__.remove, compiled)
        cls.addClassCleanup(sys.modules.pop, f"merit.WaterCluster.{name}", None)

    def test_original_fortran(self):
        fixtures = json.loads((Path(__file__).parent / "data/qaqua_v1.json").read_text())
        for case in [*fixtures, fixtures[0]]:
            with self.subTest(geometry=case["name"]):
                energy, gradient = merit.pg("WaterCluster", "WaterCluster_qAQUA_2022", case["geometry"])
                np.testing.assert_allclose(energy, case["energy_hartree"]*HARTREE_TO_EV,
                                           rtol=0, atol=1.5e-7)
                expected = np.asarray(case["gradient_hartree_per_bohr"])*HARTREE_TO_EV/0.5291772083
                np.testing.assert_allclose(gradient[0], expected, rtol=0, atol=3e-7)
