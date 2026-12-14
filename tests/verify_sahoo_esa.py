"""Replay the original HeH2+ AP and excited-state water fits, in their published units."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import subprocess
import tarfile
import tempfile

import numpy as np

FIXTURE = Path(__file__).with_name("data") / "sahoo_esa_original.json"
HELIUM = "HeH2p_AP_LR_2024"
WATER = "H2O_ESA_1988"
BOHR = 0.529177210544
HARTREE = 27.211386245981
ARCHIVE_SHA = "79dc59d5ccb848e85b563abb312be1dab15ddecabfda900b7314b189708ec12b"
WATER_SHA = "7a4a23c9be3286054e1840696482c61784c707265b3331730c247b342b315279"
HE_DRIVER = """program reference
    implicit none
    double precision :: r(3), v, dv(3)
    integer :: ios
    do
        read(*,*,iostat=ios) r
        if (ios /= 0) exit
        call heh2p_refined(r(1),r(2),r(3),v,dv)
        write(*,'(4es25.16e3)') v, dv
    enddo
end program
"""
WATER_DRIVER = """program reference
    implicit none
    double precision :: r(3), v, poti
    integer :: ios
    r = 1d0
    v = poti(r)
    do
        read(*,*,iostat=ios) r
        if (ios /= 0) exit
        call hho_esa_pes(r,v)
        write(*,'(es25.16e3)') v
    enddo
end program
"""


def reference(source, driver, distances, legacy=False, checked=True):
    with tempfile.TemporaryDirectory() as tmp:
        directory = Path(tmp)
        fit = directory / ("fit.f" if legacy else "fit.f90")
        fit.write_bytes(source)
        (directory / "reference.f90").write_text(driver)
        flags = ["-O0", "-std=legacy"] + (["-fcheck=all"] if checked else [])
        subprocess.run(["gfortran", *flags, fit.name, "reference.f90", "-o", "original"], cwd=directory, check=True)
        rows = [" ".join(map(str, row)) for row in distances]
        proc = subprocess.run([directory / "original"], cwd=directory, check=True, capture_output=True,
                              text=True, input="\n".join(rows)+"\n")
    return np.loadtxt([s for s in proc.stdout.splitlines() if "Nach Einlesen" not in s], ndmin=2)


def compare_sources(model, path, xyz):
    """Convert published bond derivatives using independently assembled Cartesian bond vectors."""
    checksum = hashlib.sha256(path.read_bytes()).hexdigest()
    if checksum != (ARCHIVE_SHA if model == HELIUM else WATER_SHA):
        raise ValueError("Unrecognized original release")
    xyz = np.asarray(xyz)
    pairs = [(2,0),(2,1),(0,1)] if model == HELIUM else [(1,2),(0,1),(0,2)]
    vectors = np.array([xyz[:,i]-xyz[:,j] for i,j in pairs]).transpose(1,0,2)
    lengths = np.linalg.norm(vectors, axis=2)
    if model == WATER:
        return reference(path.read_bytes(), WATER_DRIVER, lengths/BOHR, legacy=True)*HARTREE
    with tarfile.open(path) as archive:
        source = archive.extractfile("pes_heh2p.f90").read()
    base = reference(source, HE_DRIVER, lengths/BOHR, checked=False)
    # The release reads one power below the lower bound when the exponent is zero.
    guarded, n = re.subn(rb'f(12|13|23)\(0: 7\)', rb'f\1(-1: 7)', source)
    if n != 3:
        raise ValueError("Unexpected power recurrence")
    guarded = guarded.replace(b'      f12(0)=1.d0', b'      f12(-1)=0; f13(-1)=0; f23(-1)=0\n      f12(0)=1.d0')
    safe = reference(guarded, HE_DRIVER, lengths/BOHR)
    np.testing.assert_allclose(base, safe, rtol=0, atol=5e-13)
    gradient = np.zeros_like(xyz)
    for k, (i,j) in enumerate(pairs):
        contribution = (vectors[:,k,:]/lengths[:,k,None]) * base[:,k+1,None]
        gradient[:,i] += contribution
        gradient[:,j] -= contribution
    cartesian = gradient.reshape(-1, 9)*HARTREE/BOHR
    # Differentiate the original energies independently of its bond derivatives.
    step = 2e-4  # angstrom
    displacements = np.eye(9).reshape(9, 3, 3)
    scales = np.array([-2, -1, 1, 2])
    shifted = xyz[:, None, None] + step*scales[None, :, None, None]*displacements[:, None]
    bonds = np.stack([np.linalg.norm(shifted[..., i, :] - shifted[..., j, :], axis=-1)
                      for i, j in pairs], axis=-1)
    samples = reference(source, HE_DRIVER, bonds.reshape(-1, 3)/BOHR, checked=False)
    energies = samples[:, 0].reshape(len(xyz), 9, 4)*HARTREE
    numerical = (energies @ np.array([1, -8, 8, -1]))/(12*step)
    np.testing.assert_allclose(numerical, cartesian, rtol=0, atol=1e-8)
    return np.column_stack([base[:, 0]*HARTREE, cartesian])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("helium_archive", type=Path)
    parser.add_argument("water_source", type=Path)
    args = parser.parse_args()
    fixture = json.loads(FIXTURE.read_text())
    for name, path in ((HELIUM,args.helium_archive), (WATER,args.water_source)):
        actual = compare_sources(name, path, fixture[name]["xyz_angstrom"])
        np.testing.assert_allclose(actual, fixture[name]["outputs"], rtol=0, atol=2e-11)
        print(f"{name}: verified {len(actual)} energies and {actual[:,1:].size} Cartesian gradient components")
