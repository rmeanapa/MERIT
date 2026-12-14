"""Compare the water dissociation fit and every Cartesian derivative with pot_nasa."""
import importlib.util
import json
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

import numpy as np

import chempeslib
from scripts.build_pes import core_fortran_dependencies
from scripts.capture_library_references import coordinates
from tests.verify_water_ps import FIXTURE, MODEL

ROOT = Path(__file__).resolve().parents[1]
TOLERANCE = 2e-12
DRIVER = """program check
    use chempeslib_h2o_ps_1997_pes, only: evaluate
    use chempeslib_kinds, only: wp
    use chempeslib_status, only: chempeslib_status_t
    implicit none
    real(wp) :: x(3,3), p(1), g(1,3,3), d(1,1,3,3)
    integer :: ios, atom, order
    type(chempeslib_status_t) :: status
    do
        read(*,*,iostat=ios) order, (x(atom,:),atom=1,3)
        if (ios /= 0) exit
        call evaluate(x,order,p,g,d,status)
        write(*,'(i3,11(1x,es25.16e3))') status%code, p, (g(1,atom,:),atom=1,3), maxval(abs(d))
    enddo
end program
"""


class WaterDissociationTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        data = json.loads(FIXTURE.read_text())
        cls.xyz = np.array(data["xyz_angstrom"])
        cls.expected = np.array(data["energy_and_gradient_ev"])

    @unittest.skipUnless(shutil.which("gfortran"), "requires GNU Fortran")
    def test_fortran(self):
        source = ROOT / "chempeslib" / "H2O" / (MODEL + ".f90")
        with tempfile.TemporaryDirectory() as tmp:
            directory = Path(tmp)
            (directory / "check.f90").write_text(DRIVER)
            subprocess.run(["gfortran", "-std=f2018", "-O2", "-fcheck=all", "-Wall", "-Wextra", "-Werror",
                            *core_fortran_dependencies(source.read_text(), []), source, "check.f90", "-o", "check"],
                           check=True, cwd=directory)
            calls = [(1, x) for x in self.xyz] + [(0, self.xyz[0]), (2, self.xyz[0]), (1, np.zeros((3,3)))]
            rows = [str(order)+" "+" ".join(map(str, x.ravel())) for order, x in calls]
            run = subprocess.run([directory / "check"], cwd=directory, check=True, capture_output=True,
                                 text=True, input="\n".join(rows)+"\n")
        values = np.loadtxt(run.stdout.splitlines())
        np.testing.assert_array_equal(values[:,0], [0]*(len(self.xyz)+1)+[1,2])
        np.testing.assert_allclose(values[:-3,1:11], self.expected, rtol=0, atol=TOLERANCE)
        np.testing.assert_array_equal(values[:-2,-1], 0)
        np.testing.assert_allclose(values[-3,1], self.expected[0,0], rtol=0, atol=TOLERANCE)
        np.testing.assert_array_equal(values[-3,2:], 0)
        self.assertTrue(np.isnan(values[-2:,1:]).all())

    def test_catalog(self):
        for i in range(9):
            np.testing.assert_allclose(coordinates(3,i+1,system_name="H2O"), self.xyz[i], rtol=0, atol=2e-15)
        catalog = json.loads(FIXTURE.with_name("all_surface_references.json").read_text())["surfaces"]
        values = np.asarray(catalog["H2O/"+MODEL]["values"], dtype=float)
        np.testing.assert_allclose(values, self.expected[:9,0], rtol=0, atol=TOLERANCE)

    @unittest.skipUnless(importlib.util.find_spec("chempeslib.H2O."+MODEL), "requires the built H2O extension")
    def test_python_atom_order(self):
        for x, expected in zip(self.xyz, self.expected):
            for order in ([1,0,2], [2,1,0]):
                atoms = [[("O","H","H")[i], *x[i]] for i in order]
                p, g = chempeslib.pg("H2O", MODEL, atoms)
                np.testing.assert_allclose(p, expected[0], rtol=0, atol=TOLERANCE)
                np.testing.assert_allclose(g[0], expected[1:].reshape(3,3)[order], rtol=0, atol=TOLERANCE)
