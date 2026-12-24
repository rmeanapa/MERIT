"""Reproduce Model II and harmonic water fixtures using external Fortran releases."""

import hashlib
from pathlib import Path
import subprocess
import sys
import tempfile

import numpy as np

from scripts.capture_library_references import coordinates
from tests.test_ipi_triatomics import reference

DRIVER = """program reference
    use QDUtil_NumParameters_m
    use ADdnSVM_m
    use Model_m
    implicit none
    type(Model_t) :: model
    type(dnMat_t) :: v
    real(Rkind)   :: q(3), xyz(4,3), energy, forces(4,3)
    integer       :: i, ios, n
    call Init_Model(model,pot_name='h2o',option=1,PubliUnit=.true.,Print_init=.false.)
    model%QM%adiabatic = .false.
    do
        read(*,*,iostat=ios) n
        if( ios /= 0 ) exit
        if( n == 3 )then
            read(*,*) q
            call Eval_Pot(model,q,v,nderiv=1)
            write(*,'(a,*(1x,es26.17))') 'REF',get_d0(v),get_d1(v)
        else
            read(*,*) (xyz(i,:),i=1,4)
            call LEPS_M2(4,xyz,energy,forces)
            write(*,'(a,1x,es26.17)') 'REF',energy
        endif
    enddo
end program reference
"""


def internal(x):
    a, b = x[1:] - x[0]
    return np.array([np.linalg.norm(a)/0.529177210544, np.linalg.norm(b)/0.529177210544,
                     np.arctan2(np.linalg.norm(np.cross(a, b)), a @ b)])


def capture(exe, xyz):
    n = xyz.shape[1]
    h = 1e-4
    offsets = np.eye(3*n).reshape(-1, n, 3)*h
    stencil = np.concatenate([np.zeros((1, n, 3)), -2*offsets, -offsets, offsets, 2*offsets])
    points = [x + delta for x in xyz for delta in stencil]
    inputs = np.array([internal(x) if n == 3 else x.ravel() for x in points])
    request = "".join(f"{n}\n" + " ".join(map(str, row)) + "\n" for row in inputs)
    output = subprocess.check_output([exe], text=True, input=request)
    rows = np.array([list(map(float, line.split()[1:])) for line in output.splitlines()
                     if line.startswith("REF ")])
    rows = rows.reshape(len(xyz), len(stencil), -1)
    if n == 3:
        rows *= 27.211386245981

    def derivative(values):
        a, b, c, d = np.split(values[:, 1:], 4, axis=1)
        return (a-8*b+8*c-d)/(12*h)

    gradient = derivative(rows[:, :, 0])
    if n == 3:
        jac = derivative(inputs.reshape(len(xyz), len(stencil), 3))
        projected = np.einsum("nij,nj->ni", jac, rows[:, 0, 1:])
        np.testing.assert_allclose(gradient, projected, atol=2e-10, rtol=0)
        gradient = projected
    return np.column_stack([xyz.reshape(len(xyz), -1), rows[:, 0, 0], gradient])


def main(qml, leps, destination):
    for path, digest in [
        (qml/"SRC/QML/H2O_m.f90", "76edb2f133b98b270872ac0d3b40ea07259d243610915b78742110fc7dd99b11"),
        (leps, "c3ff31bfa653d08635dfd257f460bf6419f32a5c27a59d93192766168f1717fd"),
    ]:
        if hashlib.sha256(path.read_bytes()).hexdigest() != digest:
            raise ValueError(f"Unexpected revision of {path}")
    exchange = [coordinates(4, i, system_name="ABCD") for i in range(1, 10)]
    for b, c, d in [(0.742, 4., -0.7), (3.258, 4., 4.7), (1.1, 2.2, 1.1),
                    (1.1, 2.2, 0.5), (1.1, 2.2, 1.7)]:
        exchange.append([[0., 0., 0.], [b, 0., 0.], [c, 0., 0.], [d, -1., 0.]])
    water = reference("H2O")[:, :9].reshape(-1, 3, 3)
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        (work/"driver.f90").write_text(DRIVER)
        includes = ["-I"+str(next(qml.rglob(name)).parent) for name in
                    ("qdutil_numparameters_m.mod", "addnsvm_m.mod", "model_m.mod")]
        subprocess.run(["gfortran", "-O0", *includes, "driver.f90", leps, qml/"libQMLFull.a",
                        "-o", "reference"], cwd=work, check=True)
        for name, xyz in [("leps_m2", np.array(exchange)), ("qml_tips", water)]:
            np.savetxt(destination/(name+".txt"), capture(work/"reference", xyz),
                       header="Cartesian coordinates (angstrom), energy (eV), Cartesian gradient (eV/angstrom)")


if __name__ == "__main__":
    main(*(Path(arg).resolve() for arg in sys.argv[1:]))
