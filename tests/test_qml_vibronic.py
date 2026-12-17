"""Compare native-coordinate vibronic models to QuantumModelLib automatic derivatives."""
import json
from pathlib import Path
import unittest

import numpy as np
from merit.core.python.registry import VIBRONIC_MODULES
from merit.Fulvene import lvc_2024
from merit.Retinal import hahn_stock_2000


class VibronicTests(unittest.TestCase):
    def test_original_fortran(self):
        fixture = Path(__file__).parent / "data/qml_vibronic_reference.json"
        rows = json.loads(fixture.read_text())
        for key, model in [("fulvene", lvc_2024), ("retinal_jpcb2000", hahn_stock_2000)]:
            for row in rows[key]:
                with self.subTest(model=key, q=row["q"]):
                    matrix, gradient = model.evaluate(row["q"])
                    values = np.r_[matrix.ravel(order="F"), gradient.ravel(order="F")]
                    np.testing.assert_allclose(values, row["reference"], rtol=0, atol=5e-14)

    def test_native_fortran(self):
        import subprocess
        import tempfile

        root = Path(__file__).resolve().parents[1]
        fixture = json.loads((root/"tests/data/qml_vibronic_reference.json").read_text())
        for key, family, n in [("fulvene", "Fulvene", 30), ("retinal_jpcb2000", "Retinal", 2)]:
            module = VIBRONIC_MODULES[family]
            with tempfile.TemporaryDirectory() as tmp:
                work = Path(tmp)
                driver = work/"driver.f90"
                driver.write_text(f"""program driver
use merit_kinds, only: wp
use {module}, only: evaluate
implicit none
real(wp) :: q({n}), h(2,2), dh(2,2,{n})
integer :: ios
do
    read(*,*,iostat=ios) q
    if (ios /= 0) exit
    call evaluate(q,h,dh)
    write(*,'(*(1x,es25.16))') h,dh
enddo
end program
""")
                exe = work/"driver"
                subprocess.run(["gfortran", root/"src/core/merit_kinds.f90",
                                root/"src"/family/(module+".f90"), driver, "-o", exe],
                               cwd=work, check=True)
                rows = fixture[key]
                text = subprocess.check_output([exe], input="".join(
                    " ".join(map(str, row["q"]))+"\n" for row in rows), text=True)
                np.testing.assert_allclose(np.loadtxt(text.splitlines()),
                                           [r["reference"] for r in rows], rtol=0, atol=5e-14)
