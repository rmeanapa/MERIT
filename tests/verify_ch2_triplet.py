"""Replay the published triplet CH2 Fortran listing from its versioned Word supplement."""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import tempfile
import xml.etree.ElementTree as ET
import zipfile

import numpy as np

MODEL = "CH2_3App_NN_2026_DPEM"
FIXTURE = Path(__file__).with_name("data") / "ch2_triplet_original.json"
SHA256 = "2503ace5b5508ca7eaff750df8c3e599118291e3cbc30af0a5adcd2440330884"
BOHR_ANGSTROM = 0.529177210544
EV_PER_HARTREE = 27.211386245981
STEP = 0.00012


def original_results(document, xyz, compiler="gfortran"):
    """Compile the original distance entry point and difference the full Cartesian matrices."""
    if hashlib.sha256(document.read_bytes()).hexdigest() != SHA256:
        raise ValueError("Unexpected revision of the Zhang et al. supplement")
    with zipfile.ZipFile(document) as archive:
        root = ET.fromstring(archive.read("word/document.xml"))
    ns = {"w": "http://schemas.openxmlformats.org/wordprocessingml/2006/main"}
    listing = "\n".join("".join(p.itertext()) for p in root.findall(".//w:p", ns))
    source, weights = listing.split("! --------------------w and b-----------------------")
    source = source[source.index("        subroutine chh3ppes"):].rstrip() + "\n"
    xyz = np.asarray(xyz, dtype=float)
    axes = np.eye(9).reshape(9,3,3)
    offsets = np.array([k*STEP*axis for axis in axes for k in (-2,-1,1,2)])
    points = np.concatenate((xyz[:,None], xyz[:,None]+offsets), axis=1).reshape(-1,3,3)
    distances = np.column_stack([np.linalg.norm(points[:,i]-points[:,j], axis=1)
                                 for i,j in ((0,1),(0,2),(1,2))])/BOHR_ANGSTROM
    driver = """program reference
    implicit none
    real(8) :: distances(3), hd(2,2)
    integer :: ios
    do
        read(*,*,iostat=ios) distances
        if (ios /= 0) exit
        call chh3ppes(distances,hd)
        write(*,'(3(es25.16e3,1x))') hd(1,1), hd(1,2), hd(2,2)
    enddo
end program
"""
    with tempfile.TemporaryDirectory() as directory:
        work = Path(directory)
        (work/"release.f").write_text(source)
        (work/"chh3pwb.txt").write_text(weights.strip()+"\n")
        (work/"driver.f90").write_text(driver)
        subprocess.run([compiler,"-O0","-fcheck=all","-ffixed-line-length-132","release.f",
                        "driver.f90","-lblas","-o","original"],cwd=work,check=True)
        data = "\n".join(" ".join(map(str,row)) for row in distances)
        run = subprocess.run([work/"original"],cwd=work,input=data+"\n",text=True,capture_output=True,check=True)
    matrices = np.loadtxt(run.stdout.splitlines()).reshape(len(xyz),37,3)*EV_PER_HARTREE
    samples = matrices[:,1:].reshape(-1,9,4,3)
    gradients = np.einsum("pacs,c->psa", samples,[1,-8,8,-1])/(12*STEP)
    return matrices[:,0],gradients.reshape(-1,3,3,3)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("supplement", type=Path)
    args = parser.parse_args()
    fixture = json.loads(FIXTURE.read_text())
    matrix, gradient = original_results(args.supplement, fixture["xyz_angstrom"])
    np.testing.assert_allclose(matrix, fixture["matrix_ev"], atol=3e-11, rtol=0)
    np.testing.assert_allclose(gradient, fixture["gradient_ev_per_angstrom"], atol=1e-7, rtol=0)
    print(f"Verified {matrix.size} independent matrix entries and {gradient.size} Cartesian derivatives.")
