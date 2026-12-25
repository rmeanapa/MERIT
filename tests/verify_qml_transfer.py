"""Replay the internal-coordinate models with a separately built QuantumModelLib."""

import hashlib
from pathlib import Path
import subprocess
import sys
import tempfile

import numpy as np

from scripts.capture_library_references import coordinates

SOURCES = {
    "InternalData/H2NSi/h2nsicc.pot": "1624bdad8d9126f49d2be772736236553b79d39b20c0e092c02c8b523727cf05",
    "InternalData/H2SiN/h2sinf12b.pot": "b059905d7fa0baac50a3f2ee00d8914865eb105ff3e6c3184b667155519e2a1f",
    "InternalData/H2SiN/h2sincc.pot": "b004d8d7a9dd441064d8b8af4617e5d382de9672ba4834e306815d5849bfe18e",
    "SRC/QML/H2NSi_m.f90": "46079a69714e9c2798aed819e6ca1111d335f16def908b3f6f6d285506403b86",
    "SRC/QML/H2SiN_m.f90": "15341a49f8c9674647ae767f8d126a4909a66481a363024d2076c9429b4954e4",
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


def points(system, option):
    n = 4 if system in ("H2SiN", "H2NSi") else 3
    xyz = list(coordinates(n, i, system_name=system) for i in range(1, 10))
    if n == 4:
        base = np.asarray(xyz[1])
        for atom, delta in [(1, [0, 0, .04]), (2, [.03, 0, 0]), (3, [0, 0, -.04]),
                            (3, [0, .15, 0]), (3, [0, -.15, 0])]:
            point = base.copy()
            point[atom] += delta
            xyz.append(point)
        xyz.extend([base[[0, 1, 3, 2]], base[:, [2, 0, 1]] + 1.5])
    elif system == "AHB":
        samples = [(2.35, 0.), (2.6, -0.2), (2.6, 0.2), (3.4, -0.75), (3.4, 0.75),
                                 (6., -2.05), (6., 2.05)]
        if option == 2:
            samples = [(1.65, 0.), (1.9, .05), (2.6, -.2), (2.6, .2), (3.2, 0.), (3.44, -.77), (3.44, .77)]
        for distance, offset in samples:
            axis = np.array([1., -2., 2.])/3
            xyz.append([np.zeros(3), axis*(distance/2+offset), axis*distance])
    else:
        for a, b, angle in [(1.315, 1.315, 94.7), (1.25, 1.38, 92.), (1.38, 1.25, 92.),
                            (1.32, 1.32, 83.), (1.32, 1.32, 108.), (1.24, 1.24, 95.), (1.4, 1.4, 95.)]:
            theta = np.deg2rad(angle)
            xyz.append([[0., 0., 0.], [a, 0., 0.], [b*np.cos(theta), 0., b*np.sin(theta)]])
    return np.asarray(xyz)


def internal(system, x):
    if len(x) == 4:
        axis, u, v = x[1:] - x[0]
        z = axis / np.linalg.norm(axis)
        def angle(bond):
            return np.arctan2(np.linalg.norm(np.cross(z, bond)), z @ bond)
        normal = u - (z @ u)*z
        phi = np.arctan2(v @ np.cross(normal, z), v @ normal) % (2*np.pi)
        r, a, b = np.linalg.norm([axis, u, v], axis=1)/0.529177210544
        return [r, a, angle(u), b, angle(v), phi]
    a, b = x[1:] - x[0]
    if system == "AHB":
        distance = np.linalg.norm(b)
        return [distance, (a-b/2) @ b/distance]
    return [np.linalg.norm(a)/0.529177210544, np.linalg.norm(b)/0.529177210544,
            np.arctan2(np.linalg.norm(np.cross(a, b)), a @ b)]


def capture(exe, system, option):
    xyz = points(system, option)
    width = xyz[0].size
    step = 1e-4
    offsets = np.eye(width).reshape(width, -1, 3)*step
    stencil = np.concatenate([np.zeros_like(xyz[:1]), -2*offsets, -offsets, offsets, 2*offsets])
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
    np.testing.assert_allclose(projected, differences, rtol=0, atol=1e-9 if system == "AHB" else 2e-7)
    return np.column_stack([xyz.reshape(-1, width), rows[:, 0, 0], projected])


def main(root, destination):
    for name, digest in SOURCES.items():
        if hashlib.sha256((root/name).read_bytes()).hexdigest() != digest:
            raise ValueError(f"Unexpected source revision for {name}")
    includes = ["-I"+str(next(root.rglob(module)).parent)
                for module in ("qdutil_numparameters_m.mod", "addnsvm_m.mod", "model_m.mod")]
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        for system, name, option, ndim, label in [
            ("AHB", "hbond", 1, 2, "hbond"), ("ClH2p", "clh2p", 4, 3, "clh2p"),
            ("AHB", "hbond", 2, 2, "hbond_confined"),
            ("H2SiN", "h2sin", 2, 6, "h2sinf12b"), ("H2SiN", "h2sin", 3, 6, "h2sincc"),
            ("H2NSi", "h2nsi", 2, 6, "h2nsicc"),
        ]:
            (work/"driver.f90").write_text(DRIVER.format(name=name, option=option, ndim=ndim))
            subprocess.run(["gfortran", "-O0", *includes, "driver.f90", root/"libQMLFull.a",
                            "-o", "reference"], cwd=work, check=True)
            np.savetxt(destination/f"qml_{label}.txt", capture(work/"reference", system, option),
                       header="Coordinates (angstrom), energy (eV), Cartesian gradient (eV/angstrom)")


if __name__ == "__main__":
    main(*(Path(arg).resolve() for arg in sys.argv[1:]))
