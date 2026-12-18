"""Compare all four local C2N anion fits with the original Fortran energies."""

import json
import math
import subprocess
import sys
from importlib.util import find_spec
from pathlib import Path
import unittest

import merit
from merit.core.python.units import HARTREE_TO_EV


class C2NmQuarticTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        from merit.C2Nm import SURFACES

        if any(find_spec(f"merit.C2Nm.{name}") is None for name in SURFACES):
            root = Path(__file__).resolve().parents[1]
            subprocess.run([sys.executable, "scripts/build_pes.py", "--system", "C2Nm",
                            "--python", sys.executable, "--jobs", "1"], cwd=root, check=True)

    def test_original_energies(self):
        path = Path(__file__).parent / "data" / "c2nm_qff_original.json"
        originals = json.loads(path.read_text())
        self.assertEqual(len(originals), 4)
        for source, rows in originals.items():
            cyclic = "_c_" in source
            variant = source.split("_c_" if cyclic else "_l_")[0]
            name = "C2Nm_" + ("Cyclic_" if cyclic else "Linear_") + variant
            self.assertEqual(len(rows), 5)
            for row in rows:
                with self.subTest(surface=name, distances=row["pair_distances_angstrom"]):
                    r1, r2, r3 = row["pair_distances_angstrom"]
                    cc, nc1, nc2 = (r1, r2, r3) if cyclic else (r3, r1, r2)
                    nx = (cc*cc+nc1*nc1-nc2*nc2)/(2*cc)
                    ny = math.sqrt(max(0.0, nc1*nc1-nx*nx))
                    geometry = [["N", nx, ny, 0], ["C", 0, 0, 0], ["C", cc, 0, 0]]
                    actual = merit.p("C2Nm", name, geometry)[0]/HARTREE_TO_EV
                    self.assertAlmostEqual(actual, row["energy_hartree"], delta=1e-13)
