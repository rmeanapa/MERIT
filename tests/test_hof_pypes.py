"""Compare PyPES HOF option 1 with its original Cartesian transform."""
import json
from pathlib import Path
import subprocess
import tempfile
import unittest

import numpy as np


class HOFReferenceTests(unittest.TestCase):
    def test_original_cartesian_outputs(self):
        root = Path(__file__).resolve().parents[1]
        cases = json.loads((root / "tests/data/hof_pypes_reference.json").read_text())
        driver = """
program reference
    use merit_kinds, only: wp
    implicit none
    real(wp) :: x(3,3), p(1), g(1,3,3), d(1,1,3,3)
    integer :: i
    do i=1,9
        read(*,*) x
        call pes(x,1,p,g,d)
        write(*,'(10es25.16)') p,transpose(g(1,:,:))
    enddo
end program
"""
        with tempfile.TemporaryDirectory() as tmp:
            src = root / "src"
            files = [src / "core/merit_kinds.f90", src / "core/merit_constants.f90",
                     src / "HOF/HOF_PyPES_QFF_1999.f90"]
            Path(tmp, "driver.f90").write_text(driver)
            subprocess.run(["gfortran", *files, "driver.f90", "-o", "compare"], cwd=tmp, check=True)
            coords = [" ".join(map(str, np.asarray(case["x"]).T.flat)) for case in cases]
            result = subprocess.check_output(["./compare"], cwd=tmp, input="\n".join(coords)+"\n", text=True)
        actual = np.fromstring(result, sep=" ").reshape(len(cases), 10)
        expected = [[case["energy"], *case["gradient"]] for case in cases]
        np.testing.assert_allclose(actual, expected, atol=1.e-12, rtol=1.e-12)
