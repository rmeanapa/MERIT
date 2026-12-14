"""Regress the independent components and signed couplings of neutral triplet CH2."""
import importlib.util
import json
import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

import numpy as np

import chempeslib
from scripts.build_pes import SUPPORT_SOURCES, core_fortran_dependencies
from scripts.capture_library_references import REGRESSION_GEOMETRY_NAMES, coordinates
from tests.verify_ch2_triplet import FIXTURE, MODEL

ROOT = Path(__file__).resolve().parents[1]
MATRIX_TOL = 3e-12
DERIVATIVE_TOL = 4e-8

DRIVER = """program compare
    use chempeslib_ch2_3app_nn_2026_dpem_pes, only: evaluate
    use chempeslib_status, only: chempeslib_status_t
    use chempeslib_kinds, only: wp
    implicit none
    real(wp) :: x(3,3), u(2,2), ug(2,2,3,3)
    integer :: order, ios, i, j, atom
    type(chempeslib_status_t) :: status
    do
        read(*,*,iostat=ios) order, (x(i,:),i=1,3)
        if (ios /= 0) exit
        call evaluate(x,order,u,ug,status)
        write(*,'(i3,*(1x,es26.17e3))') status%code, u, (((ug(i,j,atom,:),atom=1,3),i=1,2),j=1,2)
    enddo
end program
"""


def native(calls):
    source = ROOT/"chempeslib"/"CH2"/(MODEL+".f90")
    support = [source.with_name(name) for name in SUPPORT_SOURCES["CH2",MODEL]]
    deps = core_fortran_dependencies(source.read_text(), support)
    compiler = shutil.which("gfortran")
    if not compiler:
        raise unittest.SkipTest("GNU Fortran is required for this comparison")
    with tempfile.TemporaryDirectory() as directory:
        work = Path(directory)
        (work/"compare.f90").write_text(DRIVER)
        subprocess.run([compiler,"-std=f2018","-O2","-fcheck=all","-Wall","-Wextra","-Werror",
                        *deps,*support,source,"compare.f90","-o","compare"],cwd=work,check=True)
        data = "\n".join(str(order)+" "+" ".join(map(str, np.ravel(x))) for order,x in calls)
        run = subprocess.run([work/"compare"],cwd=work,input=data+"\n",text=True,capture_output=True,check=True)
    return np.loadtxt(run.stdout.splitlines())


class TripletMethyleneTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.ref = json.loads(FIXTURE.read_text())
        cls.xyz = np.asarray(cls.ref["xyz_angstrom"])
        cls.ev = np.asarray(cls.ref["matrix_ev"])
        cls.grad = np.asarray(cls.ref["gradient_ev_per_angstrom"])

    def test_native_original_and_catalog(self):
        for i, region in enumerate(REGRESSION_GEOMETRY_NAMES):
            self.assertEqual(region, self.ref["regions"][i])
            np.testing.assert_allclose(self.xyz[i], coordinates(3,i+1,system_name="CH2"),rtol=0,atol=2e-15)
        catalog = json.loads(FIXTURE.with_name("all_surface_references.json").read_text())["surfaces"]
        baseline = np.array(catalog["CH2/"+MODEL]["values"],float).reshape(-1,4)
        np.testing.assert_allclose(baseline,self.ev[:len(baseline),[0,1,1,2]],rtol=0,atol=MATRIX_TOL)
        n = len(self.xyz)
        linear = [[2,0,0],[-0.5,0,0],[0.5,0,0]]
        rows = native([(1,x) for x in self.xyz]+[(0,self.xyz[0]),(0,linear),(1,linear),
                      (0,[[0,0,0],[-1,0,0],[1,0,0]]),(1,np.zeros((3,3))),(2,self.xyz[0])])
        np.testing.assert_array_equal(rows[:,0],[0]*(n+2)+[1,2,2,1])
        np.testing.assert_allclose(rows[:n,1:5], self.ev[:,[0,1,1,2]], rtol=0, atol=MATRIX_TOL)
        gradients = rows[:n,5:].reshape(n,4,3,3)
        np.testing.assert_allclose(gradients, self.grad[:,[0,1,1,2]], rtol=0, atol=DERIVATIVE_TOL)
        np.testing.assert_allclose(gradients.sum(axis=2),0,rtol=0,atol=DERIVATIVE_TOL)
        np.testing.assert_array_equal(rows[n:n+2,5:],0)
        np.testing.assert_array_equal(rows[n+1,2:4],0)
        self.assertTrue(np.isnan(rows[n+2:,1:]).all())

    def test_python_diabatic_basis_and_atom_order(self):
        if importlib.util.find_spec("chempeslib.CH2."+MODEL) is None:
            self.skipTest("Build the CH2 extension for the Python comparison")
        for x,u,g in zip(self.xyz,self.ev,self.grad):
            for order,phase in (([1,0,2],1),([2,0,1],-1)):
                atoms = [[self.ref["atom_order"][i],*x[i]] for i in order]
                m,grad = chempeslib.ug("CH2",MODEL,atoms)
                signs = np.array([1,phase,phase,1])
                np.testing.assert_allclose(m.ravel(),u[[0,1,1,2]]*signs,rtol=0,atol=MATRIX_TOL)
                expected = g[[0,1,1,2]][:,order,:]*signs[:,None,None]
                np.testing.assert_allclose(grad.reshape(4,3,3),expected,rtol=0,atol=DERIVATIVE_TOL)
