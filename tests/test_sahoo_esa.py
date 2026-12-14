"""Regress reactive HeH2+ and A-state water against their independently compiled releases."""
import importlib.util
import json
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

import numpy as np

import chempeslib
from scripts.build_pes import SUPPORT_SOURCES, core_fortran_dependencies
from scripts.capture_library_references import coordinates
from tests.verify_sahoo_esa import FIXTURE, HELIUM, WATER

ROOT = Path(__file__).resolve().parents[1]
SYSTEMS = {HELIUM: "HeH2p", WATER: "H2O"}
TOLERANCE = 2e-11

DRIVER = """program check
    use chempeslib_MODEL_pes, only: evaluate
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
        write(*,'(i3,11(1x,es25.16e3))') status%code,p,(g(1,atom,:),atom=1,3),maxval(abs(d))
    enddo
end program
"""


class ReactiveReleaseTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.reference = json.loads(FIXTURE.read_text())

    def test_catalog(self):
        catalog = json.loads(FIXTURE.with_name("all_surface_references.json").read_text())["surfaces"]
        for model, system in SYSTEMS.items():
            with self.subTest(model=model):
                record = self.reference[model]
                variant = "HeH2p_RKHS" if model == HELIUM else system
                xyz = [coordinates(3, i+1, system_name=variant) for i in range(9)]
                np.testing.assert_allclose(xyz, record["xyz_angstrom"][:9], rtol=0, atol=2e-15)
                baseline = np.asarray(catalog[system+"/"+model]["values"], dtype=float)
                np.testing.assert_allclose(baseline, np.array(record["outputs"])[:9,0], rtol=0, atol=TOLERANCE)

    @unittest.skipUnless(shutil.which("gfortran"), "requires GNU Fortran")
    def test_fortran(self):
        for model, system in SYSTEMS.items():
            with self.subTest(model=model), tempfile.TemporaryDirectory() as tmp:
                directory = Path(tmp)
                source = ROOT / "chempeslib" / system / (model+".f90")
                support = [source.with_name(name) for name in SUPPORT_SOURCES[system,model]]
                deps = core_fortran_dependencies(source.read_text(),support)
                (directory/"check.f90").write_text(DRIVER.replace("MODEL",model.lower()))
                subprocess.run(["gfortran","-std=f2018","-O2","-fcheck=all","-Wall","-Wextra","-Werror",
                                *deps,*support,source,"check.f90","-o","check"],cwd=directory,check=True)
                xyz = np.asarray(self.reference[model]["xyz_angstrom"])
                expected = np.asarray(self.reference[model]["outputs"])
                order = int(model == HELIUM)
                calls = [(order,x) for x in xyz] + [(0,xyz[0]),(order+1,xyz[0]),(0,np.zeros((3,3)))]
                rows = [str(k)+" "+" ".join(map(str,x.ravel())) for k,x in calls]
                run = subprocess.run([directory/"check"],cwd=directory,input="\n".join(rows)+"\n",
                                     capture_output=True,text=True,check=True)
                values = np.loadtxt(run.stdout.splitlines())
                np.testing.assert_array_equal(values[:,0],[0]*(len(xyz)+1)+[1,2])
                np.testing.assert_allclose(values[:-3,1:1+expected.shape[1]], expected, rtol=0, atol=TOLERANCE)
                np.testing.assert_array_equal(values[:-3,1+expected.shape[1]:],0)
                np.testing.assert_allclose(values[-3,1], expected[0,0], rtol=0, atol=TOLERANCE)
                np.testing.assert_array_equal(values[-3,2:],0)
                self.assertTrue(np.isnan(values[-2:,1:]).all())

    def test_python_atoms_and_derivatives(self):
        for model, system in SYSTEMS.items():
            with self.subTest(model=model):
                if not importlib.util.find_spec(f"chempeslib.{system}.{model}"):
                    self.skipTest("Build the extension to exercise the labeled-atom interface")
                record = self.reference[model]
                for x,row in zip(record["xyz_angstrom"],record["outputs"]):
                    for order in ([1,0,2],[2,1,0]):
                        atoms = [[record["atom_order"][i],*x[i]] for i in order]
                        if model == HELIUM:
                            p,g = chempeslib.pg(system,model,atoms)
                            np.testing.assert_allclose(g[0], np.reshape(row[1:],(3,3))[order],rtol=0,atol=TOLERANCE)
                        else:
                            p = chempeslib.p(system,model,atoms)
                        np.testing.assert_allclose(p,row[0],rtol=0,atol=TOLERANCE)
