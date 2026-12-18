"""Replay ANT nh3potnocg.f at catalog and dissociating geometries."""

import json
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

import numpy as np

from merit.core.python.units import BOHR_TO_ANGSTROM, HARTREE_TO_EV
from scripts.build_pes import core_fortran_dependencies

ROOT = Path(__file__).resolve().parents[1]
DRIVER = """
program compare
    use merit_kinds, only: wp
    implicit none
    real(wp) :: x(4,3), u(2,2), ug(2,2,4,3), p(2), g(2,4,3), d(2,2,4,3)
    integer  :: ios
    do
        read(*,*,iostat=ios) x
        if( ios /= 0 ) exit
        call dpem(x, 1, u, ug)
        call pes(x, 2, p, g, d)
        write(*,'(*(es26.17e3))') u(1,1), u(2,2), u(1,2), p, transpose(ug(1,1,:,:)), &
            transpose(ug(2,2,:,:)), transpose(ug(1,2,:,:)), transpose(g(1,:,:)), transpose(g(2,:,:))
    enddo
end program compare
"""


@unittest.skipUnless(shutil.which("gfortran"), "requires GNU Fortran")
class AmmoniaTests(unittest.TestCase):
    def test_original_fortran(self):
        data = json.loads((ROOT / "tests/data/nh3_ant_noc.json").read_text())
        folder = ROOT / "src/NH3"
        source = folder / "NH3_ANT_NOC_2023.f90"
        matrix = folder / "NH3_ANT_NOC_2023_DPEM.f90"
        support = folder / "merit_nh3_ffw.f90"
        core = core_fortran_dependencies(source.read_text(), [support])
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory)
            (path / "compare.f90").write_text(DRIVER)
            subprocess.run(["gfortran", "-O2", "-fcheck=all", *core, support, source, matrix,
                            "compare.f90", "-o", "compare"], cwd=path, check=True)
            lines = [" ".join(map(str, np.asarray(x).T.ravel())) for x in data["angstrom"]]
            result = subprocess.check_output([path / "compare"], cwd=path, text=True,
                                             input="\n".join(lines)+"\n")
        expected = np.asarray(data["atomic_units"]) * HARTREE_TO_EV
        expected[:, 5:] /= BOHR_TO_ANGSTROM
        actual = np.fromstring(result, sep=" ").reshape(expected.shape)
        np.testing.assert_allclose(actual, expected, rtol=0, atol=1e-9, equal_nan=False)
