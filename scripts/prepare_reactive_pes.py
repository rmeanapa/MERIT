#!/usr/bin/env python3
"""Prepare local Fortran fit parameters from verified author releases."""

import argparse
import hashlib
import io
import os
from pathlib import Path
import runpy
import sys
import tarfile
import tempfile
import zipfile

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT))
from scripts.generate_abc_parameters import HASHES as ABC_FILES, generate as generate_abc

ABC_TAR_SHA = "fb818fd043b422203b6acd31bc862558a351935233b09da255fcd7d52748277b"
ABC_TAR_NAME = "admx_v1_0.tar.gz"
FNH3_SHA = "52791b5e5f1ff1f79858fb9d1b570ae3f0b9b66b31c98a8370d485ab1f47a3f5"
MODULES = {
    "FH2/merit_fh2_abc_parameters.f90": "1fbbdd0fe90c7bb3da8fdde1b2ecfe3dfd52bbe91c21550eeb96a57c93b2faf1",
    "ClH2/merit_clh2_abc_parameters.f90": "66b551c528db54b6190455dddd63adaa2d410405dd2e6c4c83abe547a890ec3b",
    "FNH3/merit_fnh3_finn_parameters.f90": "924647e4f240e1e0f826c05d44fe68cca2c384962cab76af68ebd7dd119a5429",
}
ABC_MODULES = tuple(name for name in MODULES if not name.startswith("FNH3/"))
FNH3_MODULE = "FNH3/merit_fnh3_finn_parameters.f90"
MAX_BYTES = 2 * 1024 * 1024  # The two pinned releases are each below 500 kB.


def matches(path, digest):
    return path.is_file() and path.stat().st_size <= MAX_BYTES and hashlib.sha256(path.read_bytes()).hexdigest() == digest


def check_bytes(data, digest, label):
    if hashlib.sha256(data).hexdigest() != digest:
        raise ValueError(f"{label} does not match the pinned release (expected SHA-256 {digest})")
    return data


def abc_tarball(data):
    """Accept the author's tarball or its Mendeley ZIP envelope, without extracting paths."""
    stream = io.BytesIO(data)
    if zipfile.is_zipfile(stream):
        with zipfile.ZipFile(stream) as archive:
            entries = [info for info in archive.infolist() if Path(info.filename).name == ABC_TAR_NAME]
            if len(entries) != 1 or entries[0].file_size > MAX_BYTES:
                raise ValueError(f"The Mendeley ZIP must contain one {ABC_TAR_NAME}")
            data = archive.read(entries[0])
    return check_bytes(data, ABC_TAR_SHA, ABC_TAR_NAME)


def abc_directory(source, work):
    """Locate extracted ABC data or copy just four data members from the verified tarball."""
    if source.is_dir():
        for parent in (source, source / "abc"):
            if all((parent / name).is_file() for name in ABC_FILES):
                return parent
        for anchor in sorted(source.rglob("SW.2p")):
            if all(matches(anchor.parent / name, digest) for name, digest in ABC_FILES.items()):
                return anchor.parent
        archives = sorted(source.rglob(ABC_TAR_NAME))
        if not archives:
            raise ValueError(f"No ABC v1.0 data or {ABC_TAR_NAME} under {source}")
        source = archives[0]
    if not source.is_file():
        raise ValueError(f"Expected an ABC release directory or archive at {source}")
    if source.stat().st_size > MAX_BYTES:
        raise ValueError(f"ABC source exceeds the size of the published archive: {source}")
    raw = abc_tarball(source.read_bytes())
    target = work / "abc-input"
    target.mkdir()
    with tarfile.open(fileobj=io.BytesIO(raw), mode="r:gz") as archive:
        for name, digest in ABC_FILES.items():
            member = archive.getmember("abc/" + name)
            if not member.isfile() or member.size > MAX_BYTES:
                raise ValueError(f"Invalid ABC tar member: {name}")
            with archive.extractfile(member) as handle:
                (target / name).write_bytes(check_bytes(handle.read(), digest, name))
    return target


def prepare(package, *, abc_source=None, fnh3_source=None):
    """Stage and verify every needed module before replacing any existing output."""
    need_abc = abc_source is not None or not all(matches(package / f, MODULES[f]) for f in ABC_MODULES)
    need_fnh3 = fnh3_source is not None or not matches(package / FNH3_MODULE, MODULES[FNH3_MODULE])
    if not (need_abc or need_fnh3):
        return
    # Keep outputs on the destination filesystem so their final replacements are atomic.
    with tempfile.TemporaryDirectory(prefix=".prepare-reactive-", dir=package) as directory:
        work = Path(directory)
        pending = []
        if need_abc:
            source = abc_source
            if source is None:
                raise ValueError("Missing or corrupt bundled ABC parameters")
            for name in ABC_MODULES:
                (work / name).parent.mkdir()
            generate_abc(abc_directory(source, work), work)
            pending.extend(ABC_MODULES)
        if need_fnh3:
            source = fnh3_source
            if source is None:
                raise ValueError("Missing or corrupt bundled FNH3 parameters")
            if source.is_dir():
                source = source / "fnh3_finn.f" if (source / "fnh3_finn.f").is_file() else source / "PES/fnh3_finn.f"
            if not matches(source, FNH3_SHA):
                raise ValueError(f"Expected the pinned AB-CDE PES/fnh3_finn.f at {source} (SHA-256 {FNH3_SHA})")
            (work / FNH3_MODULE).parent.mkdir()
            # The importer is a local MERIT parser. Upstream Fortran is used only as input data.
            importer = runpy.run_path(str(ROOT / "src/FNH3/import_release.py"))
            importer["materialize"](source, work / FNH3_MODULE)
            pending.append(FNH3_MODULE)
        for name in pending:
            if not matches(work / name, MODULES[name]):
                raise ValueError(f"Generated {name} differs from the verified module (expected SHA-256 {MODULES[name]})")
        for name in pending:
            destination = package / name
            if not matches(destination, MODULES[name]):
                os.replace(work / name, destination)


def main(argv=None):
    parser = argparse.ArgumentParser(
        description=__doc__,
        epilog="See the surface-specific .license files for the ABC nonprofit terms and the FNH3 authors' rights.")
    parser.add_argument("--abc-source", type=Path, metavar="PATH",
                        help="extracted ABC directory, checkout, original tarball, or Mendeley ZIP")
    parser.add_argument("--fnh3-source", type=Path, metavar="PATH",
                        help="unmodified fnh3_finn.f, PES directory, or pinned AB-CDE checkout")
    args = parser.parse_args(argv)
    try:
        prepare(ROOT / "src", **vars(args))
    except (OSError, ValueError, RuntimeError, tarfile.TarError, zipfile.BadZipFile) as exc:
        parser.exit(1, f"Reactive PES preparation failed: {exc}\n")
    print("Verified local parameter modules for FH2_SW_1996, ClH2_BW4_ABC_2000 and FNH3_FI_NN_2019.")


if __name__ == "__main__":
    main()
