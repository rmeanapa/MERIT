"""Native-coordinate PyPES Fortran sources and their published coordinate definitions."""
import json
from pathlib import Path


def models():
    """Return model descriptors keyed by their standalone Fortran module name."""
    return json.loads(Path(__file__).with_name("models.json").read_text())
