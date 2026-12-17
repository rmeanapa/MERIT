"""Capture reference matrices and gradients from a built QuantumModelLib checkout."""
import json
from pathlib import Path
import subprocess
import sys
import tempfile

import numpy as np


def capture(root):
    revision = subprocess.check_output(["git", "-C", root, "rev-parse", "HEAD"], text=True).strip()
    if revision != "64d14d724dc5c5fc6350c837d93c3b2c35bca4ee":
        raise ValueError("Unexpected QuantumModelLib revision")
    result = {}
    for name, ndim in [("fulvene", 30), ("retinal_jpcb2000", 2)]:
        generator = np.random.default_rng(2024)
        points = np.vstack([np.zeros(ndim), generator.uniform(-1, 1, (8, ndim))])
        if ndim == 2:
            points[1:, 0] = [0.1, -0.1, 1.2, -1.2, np.pi/2, -np.pi/2, np.pi, -np.pi]
        with tempfile.TemporaryDirectory() as tmp:
            work = Path(tmp)
            driver = work / "reference.f90"
            driver.write_text(f"""program reference
use QDUtil_NumParameters_m
use ADdnSVM_m
use Model_m
implicit none
type(Model_t) :: model
type(dnMat_t) :: v
real(Rkind) :: q({ndim})
integer :: ios
call Init_Model(model,pot_name='{name}',option=1,PubliUnit=.true.,Print_init=.false.)
model%QM%adiabatic=.false.
do
    read(*,*,iostat=ios) q
    if (ios /= 0) exit
    call Eval_Pot(model,q,v,nderiv=1)
    write(*,'(a,*(1x,es25.16))') 'REFERENCE',get_d0(v),get_d1(v)
enddo
end program
""")
            includes = [str(next(root.rglob(module)).parent) for module in
                        ("qdutil_numparameters_m.mod", "addnsvm_m.mod", "model_m.mod")]
            exe = work / "reference"
            subprocess.run(["gfortran", *["-I"+i for i in includes], driver,
                            root/"libQMLFull.a", "-o", exe], check=True)
            output = subprocess.check_output([exe], text=True, input="".join(
                " ".join(map(str, q))+"\n" for q in points))
        rows = [list(map(float, line.split()[1:])) for line in output.splitlines()
                if line.startswith("REFERENCE")]
        assert np.shape(rows) == (len(points), 4*(ndim+1))
        result[name] = [{"q": q.tolist(), "reference": row} for q, row in zip(points, rows)]
    return result


if __name__ == "__main__":
    print(json.dumps(capture(Path(sys.argv[1]).resolve()), indent=2))
