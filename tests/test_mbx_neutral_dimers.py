"""Compare every neutral dimer with the separately compiled MBX evaluator."""

import json
import subprocess
import tempfile
import unittest
from pathlib import Path

import numpy as np

import merit
from scripts.build_pes import SUPPORT_SOURCES, core_fortran_dependencies

ROOT = Path(__file__).resolve().parents[1]
KCAL_MOL_PER_EV = 1.602176634e-19 * 6.02214076e23 / 4184
DRIVER = """program check
    use merit_kinds, only: wp
    use merit_{system}_mbnrg_pes, only: evaluate
    implicit none
    integer, parameter :: n = {natoms}
    integer :: atom, ios
    real(wp) :: x(n,3), p(1), interaction, g(1,n,3), d(1,1,n,3)
    do
        read(*,*,iostat=ios) (x(atom,:),atom=1,n)
        if( ios /= 0 ) exit
        call evaluate(x, 1, p, g, d, interaction)
        write(*,'(*(es25.16,1x))') p, interaction, (g(1,atom,:),atom=1,n)
    enddo
end program check
"""


class NeutralDimerTests(unittest.TestCase):
    fixture_name = "mbx_neutral_dimers.json"
    component = "interaction_kcal_mol"
    total_atol = 2e-9
    component_atol = 2e-9
    gradient_atol = 6e-8

    @classmethod
    def setUpClass(cls):
        fixture = json.loads((ROOT / "tests/data" / cls.fixture_name).read_text())
        cls.systems = {}
        for case in fixture["cases"]:
            cls.systems.setdefault(case["system"], []).append(case)

    def test_original_mbx(self):
        for system, cases in self.systems.items():
            source = ROOT / "src" / system / (system + "_MBnrg.f90")
            with self.subTest(system=system), tempfile.TemporaryDirectory() as tmp:
                driver = Path(tmp) / "driver.f90"
                driver.write_text(DRIVER.format(system=system.lower(), natoms=len(cases[0]["labels"])))
                support = [source.parent / name for name in SUPPORT_SOURCES[system, system + "_MBnrg"]]
                subprocess.run(["gfortran", "-std=f2018", "-O2", "-fcheck=all",
                                *core_fortran_dependencies(source.read_text(), support), *support, source, driver, "-o", "check"],
                               cwd=tmp, check=True)
                lines = [" ".join(map(str, np.ravel(case["xyz_angstrom"]))) for case in cases]
                output = subprocess.check_output(["./check"], cwd=tmp, text=True, input="\n".join(lines)+"\n")
                actual = np.loadtxt(output.splitlines())
                expected = np.array([[case["total_kcal_mol"], case[self.component],
                                      *np.ravel(case["gradient_kcal_mol_angstrom"])] for case in cases]) / KCAL_MOL_PER_EV
                np.testing.assert_allclose(actual[:,0], expected[:,0], rtol=0, atol=self.total_atol)
                np.testing.assert_allclose(actual[:,1], expected[:,1], rtol=0, atol=self.component_atol)
                np.testing.assert_allclose(actual[:,2:], expected[:,2:], rtol=0, atol=self.gradient_atol)

    def test_python_permuted_atoms(self):
        import importlib.util
        for system, cases in self.systems.items():
            model = system + "_MBnrg"
            with self.subTest(system=system):
                if importlib.util.find_spec(f"merit.{system}.{model}") is None:
                    self.skipTest(f"requires the built {model} extension")
                case = cases[4]
                order = np.random.default_rng(17).permutation(len(case["labels"]))
                atoms = [[case["labels"][i], *case["xyz_angstrom"][i]] for i in order]
                energy, gradient = merit.pg(system, model, atoms)
                np.testing.assert_allclose(energy, case["total_kcal_mol"]/KCAL_MOL_PER_EV, rtol=0, atol=self.total_atol)
                expected = np.array(case["gradient_kcal_mol_angstrom"])[order]/KCAL_MOL_PER_EV
                np.testing.assert_allclose(gradient[0], expected, rtol=0, atol=self.gradient_atol)
