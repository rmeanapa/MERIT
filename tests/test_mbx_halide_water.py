"""Compare gas-phase dimer energies and Cartesian gradients to an independent MBX build."""

from collections import defaultdict
import importlib.util
import json
from pathlib import Path
import subprocess
import tempfile
import unittest

import numpy as np

import merit
from scripts.build_pes import core_fortran_dependencies

ROOT = Path(__file__).resolve().parents[1]
KCAL_MOL_PER_EV = 1.602176634e-19 * 6.02214076e23 / 4184
ENERGY_ATOL = 2e-9
GRADIENT_ATOL = 1.5e-8
DRIVER = """program check
    use merit_kinds, only: wp
    use MODEL_MODULE, only: evaluate
    implicit none
    integer :: atom, ios
    real(wp) :: x(4,3), p(1), interaction, g(1,4,3), d(1,1,4,3)
    do
        read(*,*,iostat=ios) (x(atom,:),atom=1,4)
        if( ios /= 0 ) exit
        call evaluate(x, 1, p, g, d, interaction)
        write(*,'(14(es25.16,1x))') p, interaction, (g(1,atom,:),atom=1,4)
    enddo
end program check
"""


class HalideWaterTests(unittest.TestCase):
    fixture_name = "mbx_halide_water.json"
    system_suffix = "H2Om"
    energy_atol = ENERGY_ATOL
    gradient_atol = GRADIENT_ATOL

    @classmethod
    def setUpClass(cls):
        cls.dimers = defaultdict(list)
        fixture = json.loads((ROOT / "tests/data" / cls.fixture_name).read_text())
        for case in fixture["cases"]:
            cls.dimers[case["ion"]].append(case)

    def test_fortran_against_mbx(self):
        for ion, cases in self.dimers.items():
            system = ion + self.system_suffix
            model = system + "_MBnrg"
            source = ROOT / "src" / system / (model + ".f90")
            with self.subTest(ion=ion), tempfile.TemporaryDirectory() as tmp:
                driver = Path(tmp) / "driver.f90"
                driver.write_text(DRIVER.replace("MODEL_MODULE", "merit_" + model.lower() + "_pes"))
                subprocess.run(["gfortran", "-std=f2018", "-O2", "-fcheck=all",
                                *core_fortran_dependencies(source.read_text(), []), source, driver, "-o", "check"],
                               cwd=tmp, check=True)
                lines = [" ".join(map(str, np.ravel(row["xyz_angstrom"]))) for row in cases]
                output = subprocess.check_output(["./check"], cwd=tmp, text=True, input="\n".join(lines)+"\n")
                actual = np.loadtxt(output.splitlines())
                expected = np.array([[row["total_kcal_mol"], row["interaction_kcal_mol"],
                                      *np.ravel(row["gradient_kcal_mol_angstrom"])] for row in cases]) / KCAL_MOL_PER_EV
                np.testing.assert_allclose(actual[:,:2], expected[:,:2], rtol=0, atol=self.energy_atol)
                np.testing.assert_allclose(actual[:,2:], expected[:,2:], rtol=0, atol=self.gradient_atol)

    def test_labeled_python_geometry(self):
        for ion, cases in self.dimers.items():
            system = ion + self.system_suffix
            model = system + "_MBnrg"
            with self.subTest(ion=ion):
                if importlib.util.find_spec(f"merit.{system}.{model}") is None:
                    self.skipTest(f"requires the built {model} extension")
                row = cases[2]
                order = [3, 2, 0, 1]
                labels = ["O", "H", "H", ion]
                atoms = [[labels[i], *row["xyz_angstrom"][i]] for i in order]
                p, g = merit.pg(system, model, atoms)
                np.testing.assert_allclose(p, row["total_kcal_mol"]/KCAL_MOL_PER_EV, rtol=0, atol=self.energy_atol)
                gradient = np.array(row["gradient_kcal_mol_angstrom"])[order]/KCAL_MOL_PER_EV
                np.testing.assert_allclose(g[0], gradient, rtol=0, atol=self.gradient_atol)


class AlkaliWaterTests(HalideWaterTests):
    fixture_name = "mbx_alkali_water.json"
    system_suffix = "H2Op"
    energy_atol = 3e-9
    gradient_atol = 4e-8
