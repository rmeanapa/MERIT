"""Regenerate the published spring exchange and rigid water dimer references."""
import hashlib
from pathlib import Path
import subprocess
import sys
import tempfile

import numpy as np

from scripts.capture_library_references import coordinates
from tests.verify_leps_qml import capture

DRIVER = """program reference
    implicit none
    real(8) :: x(4,3), e, rab, rac
    integer :: n, i, ios
    do
        read(*,*,iostat=ios) n
        if( ios /= 0 ) exit
        if( n /= 4 ) error stop
        read(*,*) (x(i,:),i=1,4)
        call V_LEPS(x(:3,:), [0.05d0,0.80d0,0.05d0], [4.746d0,4.746d0,3.445d0], 0.742d0, 1.942d0, e)
        rab = norm2(x(1,:)-x(2,:))
        rac = norm2(x(1,:)-x(3,:))
        ! Published equation 18 with the i-PI convention for the additional coordinate.
        e = e + 2*0.2025d0*(rab-(rac/2-(x(2,1)-x(4,1))/1.154d0))**2
        write(*,'(a,1x,es26.17)') 'REF',e
    enddo
end program reference
"""


def verify(path, digest):
    if hashlib.sha256(path.read_bytes()).hexdigest() != digest:
        raise ValueError(f"Unexpected reference release for {path}")


def exchange(leps):
    """Use the original i-PI LEPS kernel with Appendix A.2 parameters."""
    verify(leps, "c3ff31bfa653d08635dfd257f460bf6419f32a5c27a59d93192766168f1717fd")
    points = [coordinates(4, i, system_name="JMJ_dimer_exchange") for i in range(1, 10)]
    for b, shift in [(.742, 0.), (3., 0.), (1.871, -1.), (1.871, 1.), (1., 1.005134), (2.742, -1.005134)]:
        points.append([[0., 0., 0.], [b, 0., 0.], [3.742, 0., 0.], [b-shift, -1., 0.]])
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp)
        (work/"driver.f90").write_text(DRIVER)
        subprocess.run(["gfortran", "-O0", "-fcheck=all", leps, "driver.f90", "-o", "reference"],
                       cwd=work, check=True)
        return capture(work/"reference", np.array(points))


def water(model, digest):
    """Evaluate only the intermolecular nonbonded force with the OpenMM Reference platform."""
    import openmm as mm
    from openmm import app, unit

    path = Path(app.__file__).parent/"data"/(model+".xml")
    verify(path, digest)
    topology = app.Topology()
    chain = topology.addChain()
    virtual = {"tip3pfb": (), "tip5p": ("M1", "M2")}.get(model, ("M",))
    sites = 3 + len(virtual)
    for _ in range(2):
        residue = topology.addResidue("HOH", chain)
        oxygen = topology.addAtom("O", app.element.oxygen, residue)
        for name in ("H1", "H2"):
            topology.addBond(oxygen, topology.addAtom(name, app.element.hydrogen, residue))
        for name in virtual:
            topology.addAtom(name, None, residue)
    system = app.ForceField(str(path)).createSystem(topology, nonbondedMethod=app.NoCutoff, rigidWater=True)
    for force in system.getForces():
        if isinstance(force, mm.NonbondedForce):
            force.setForceGroup(1)
    ctx = mm.Context(system, mm.VerletIntegrator(0.001), mm.Platform.getPlatformByName("Reference"))
    geometry = "TIP3P_FB_dimer" if model == "tip3pfb" else "TIP4P_dimer"
    points = [np.array(coordinates(6, i, system_name=geometry)) for i in range(1, 10)]
    monomer = points[0][:3]
    for distance in (2.5, 3.2, 8.):
        for sign in (-1, 1):
            points.append(np.vstack([monomer, sign*monomer[:, [2, 0, 1]] + [.3, distance, -.2]]))
    rows = []
    physical = [0, 1, 2, sites, sites+1, sites+2]
    kjmol = unit.kilojoule_per_mole
    conversion = 6.02214076e23*1.602176634e-19/1000
    for x in points:
        positions = np.zeros((2*sites, 3))
        positions[physical] = x
        ctx.setPositions(positions*unit.angstrom)
        ctx.computeVirtualSites()
        state = ctx.getState(getEnergy=True, getForces=True, groups={1})
        energy = state.getPotentialEnergy().value_in_unit(kjmol)/conversion
        forces = state.getForces(asNumpy=True).value_in_unit(kjmol/unit.angstrom)
        rows.append(np.r_[x.ravel(), energy, -forces[physical].ravel()/conversion])
    return rows


def main(leps, destination):
    header = "Coordinates (angstrom), energy (eV), Cartesian gradient (eV/angstrom)"
    np.savetxt(destination/"jmj_m2.txt", exchange(leps), header=header)
    for model, digest in [
        ("tip3pfb", "2c8bf8b0d32656ecf68a86a7e984bd48142a0e7c1d79518b59e40c8ad28cd21d"),
        ("tip5p", "629be658c89f301747f5aef2ab151ef261df9a52ed426347e38b12657f714b52"),
        ("tip4pew", "67ee2f4c2d73eec3ecf9b6c1ac19ecf1143a9205a45ac275b1749a410a495106"),
        ("tip4pfb", "31f97467a70b9ade315029ff8a5a613db964ecd0340ffa4aa297556b3298674f"),
    ]:
        np.savetxt(destination/(model+".txt"), water(model, digest), header=header)


if __name__ == "__main__":
    main(*(Path(arg).resolve() for arg in sys.argv[1:]))
