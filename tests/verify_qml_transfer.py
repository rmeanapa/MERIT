"""Replay the two internal-coordinate models with a separately built QuantumModelLib."""

import hashlib
from pathlib import Path
import subprocess
import sys
import tempfile

import numpy as np

from scripts.capture_library_references import coordinates

SOURCES = {
    "SRC/QML/LinearHBond_m.f90": "8e571a144a6ec324534cefd18f926e287d7fad8308c60623230421ceb537af45",
    "SRC/QML/ClH2p_m.f90": "2e34b6de0783e02055f31c747bdb972bf9efbb57e2ded250e751b86d26cf4985",
    "InternalData/ClH2p/ClH2p_B3LYP_cc-pVTZ_v2.txt":
        "731c698bcf85818b83981494f3c58578a8614b22f2fba59702f7cdd47d505c8d",
}

DRIVER = """program reference
    use QDUtil_NumParameters_m
    use ADdnSVM_m
    use Model_m
    implicit none
    type(Model_t) :: model
    type(dnMat_t) :: v
    real(Rkind)   :: q({ndim})
    integer       :: ios
    call Init_Model(model,pot_name='{name}',option={option},PubliUnit=.true.,Print_init=.false.)
    model%QM%adiabatic = .false.
    do
        read(*,*,iostat=ios) q
        if( ios /= 0 ) exit
        call Eval_Pot(model,q,v,nderiv=1)
        write(*,'(a,*(1x,es26.17))') 'REF',get_d0(v),get_d1(v)
    enddo
end program reference
"""


def points(system):
    xyz = list(coordinates(3, i, system_name=system) for i in range(1, 10))
    if system == "AHB":
        for distance, offset in [(2.35, 0.), (2.6, -0.2), (2.6, 0.2), (3.4, -0.75), (3.4, 0.75),
                                 (6., -2.05), (6., 2.05)]:
            axis = np.array([1., -2., 2.])/3
            xyz.append([np.zeros(3), axis*(distance/2+offset), axis*distance])
    else:
        for a, b, angle in [(1.315, 1.315, 94.7), (1.25, 1.38, 92.), (1.38, 1.25, 92.),
                            (1.32, 1.32, 83.), (1.32, 1.32, 108.), (1.24, 1.24, 95.), (1.4, 1.4, 95.)]:
            theta = np.deg2rad(angle)
            xyz.append([[0., 0., 0.], [a, 0., 0.], [b*np.cos(theta), 0., b*np.sin(theta)]])
    return np.asarray(xyz)


def internal(system, x):
    a, b = x[1:] - x[0]
    if system == "AHB":
        distance = np.linalg.norm(b)
        return [distance, (a-b/2) @ b/distance]
    return [np.linalg.norm(a)/0.529177210544, np.linalg.norm(b)/0.529177210544,
            np.arctan2(np.linalg.norm(np.cross(a, b)), a @ b)]


def capture(exe, system):
    xyz = points(system)
    step = 1e-4
    offsets = np.eye(9).reshape(9, 3, 3)*step
    stencil = np.concatenate([np.zeros((1, 3, 3)), -2*offsets, -offsets, offsets, 2*offsets])
    inputs = np.array([internal(system, x+dx) for x in xyz for dx in stencil])
    request = "".join(" ".join(map(str, row)) + "\n" for row in inputs)
    output = subprocess.check_output([exe], text=True, input=request)
    rows = np.array([list(map(float, line.split()[1:])) for line in output.splitlines()
                     if line.startswith("REF ")])
    rows = rows.reshape(len(xyz), len(stencil), inputs.shape[1]+1)
    rows *= 4184/(6.02214076e23*1.602176634e-19) if system == "AHB" else 27.211386245981

    def derivative(values):
        a, b, c, d = np.split(values[:, 1:], 4, axis=1)
        return (a-8*b+8*c-d)/(12*step)

    jac = derivative(inputs.reshape(len(xyz), len(stencil), -1))
    projected = np.einsum("nij,nj->ni", jac, rows[:, 0, 1:])
    # Subtract the large chloronium offset only for the finite-difference cross-check.
    differences = derivative(rows[:, :, 0]-rows[:, :1, 0])
    print(system, "energy difference vs projected derivative", abs(differences-projected).max())
    np.testing.assert_allclose(projected, differences, rtol=0, atol=2e-7 if system == "ClH2p" else 1e-9)
    return np.column_stack([xyz.reshape(-1, 9), rows[:, 0, 0], projected])


def main(root, destination):
    for name, digest in SOURCES.items():
        if hashlib.sha256((root/name).read_bytes()).hexdigest() != digest:
            raise ValueError(f"Unexpected source revision for {name}")
    includes = ["-I"+str(next(root.rglob(module)).parent)
                for module in ("qdutil_numparameters_m.mod", "addnsvm_m.mod", "model_m.mod")]
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        for system, name, option, ndim in [("AHB", "hbond", 1, 2), ("ClH2p", "clh2p", 4, 3)]:
            (work/"driver.f90").write_text(DRIVER.format(name=name, option=option, ndim=ndim))
            subprocess.run(["gfortran", "-O0", *includes, "driver.f90", root/"libQMLFull.a",
                            "-o", "reference"], cwd=work, check=True)
            np.savetxt(destination/f"qml_{name}.txt", capture(work/"reference", system),
                       header="Coordinates (angstrom), energy (eV), Cartesian gradient (eV/angstrom)")


if __name__ == "__main__":
    main(*(Path(arg).resolve() for arg in sys.argv[1:]))
