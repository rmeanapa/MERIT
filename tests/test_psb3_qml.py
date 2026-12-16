"""Check the PSB3 Cartesian DPEM against nine independently evaluated QML geometries."""
import json
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

import numpy as np

from chempeslib.PSB3 import ATOM_SYMBOLS, check, reverse_order_dpem
from scripts.build_pes import core_fortran_dependencies


ROOT = Path(__file__).resolve().parents[1]
NAME = "PSB3_Marsili_2020_DPEM"


@unittest.skipUnless(shutil.which("gfortran"), "requires GNU Fortran")
class CartesianPSB3Tests(unittest.TestCase):
    def test_matrix_and_gradient(self):
        fixture = json.loads((ROOT / "tests/data/psb3_qml.json").read_text())
        system = ROOT / "chempeslib/PSB3"
        source = system / (NAME + ".f90")
        support = [system / "chempeslib_psb3_hamiltonian.f90"]
        core = core_fortran_dependencies(source.read_text(), support)
        driver = """program compare
    use chempeslib_psb3_marsili_2020_dpem_pes, only: evaluate
    use chempeslib_kinds, only: wp
    implicit none
    real(wp) :: x(14,3), u(2,2), ug(2,2,14,3)
    integer :: i, ios
    do
        read(*,*,iostat=ios) (x(i,:), i=1,14)
        if (ios /= 0) exit
        call evaluate(x,1,u,ug)
        write(*,'(*(1x,es25.16))') u,ug
    enddo
end program
"""
        # Interleave elements while preserving site order within each element.
        permutation = [6, 0, 7, 1, 8, 2, 9, 3, 10, 4, 11, 5, 12, 13]
        calls, orders = [], []
        for point in fixture:
            geometry = [[ATOM_SYMBOLS[i], *point["x"][i]] for i in permutation]
            x, rank = check("PSB3", NAME, geometry)
            calls.append(" ".join(map(str, x.ravel())))
            orders.append((geometry, rank))
        with tempfile.TemporaryDirectory() as directory:
            work = Path(directory)
            (work / "compare.f90").write_text(driver)
            subprocess.run(["gfortran", "-std=f2018", "-O2", "-fcheck=all", *core, *support, source,
                            "compare.f90", "-o", "compare"], cwd=work, check=True)
            rows = subprocess.check_output([work / "compare"], input="\n".join(calls)+"\n", text=True)
        matrices = np.loadtxt(rows.splitlines())
        self.assertEqual(matrices.shape, (len(fixture), 172))
        for row, point, order in zip(matrices, fixture, orders):
            matrix, grad = reverse_order_dpem(row[:4].reshape((2, 2), order="F"),
                                              row[4:].reshape((2, 2, 14, 3), order="F"), *order)
            np.testing.assert_allclose(matrix, point["matrix"], rtol=0, atol=2e-13)
            np.testing.assert_allclose(grad, np.asarray(point["gradient"])[:, :, permutation],
                                       rtol=0, atol=1e-9)
