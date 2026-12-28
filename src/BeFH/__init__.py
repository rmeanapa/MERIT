"""Collinear beryllium exchange with hydrogen fluoride."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ("Be", "F", "H")
SURFACES = ("BeFH_LEPS_SCGZ_1978",)


def intro():
    """List the exchange surface."""
    print("BeFH_LEPS_SCGZ_1978: Be + FH to BeF + H, energy and gradient.")


def intro_detail():
    """Describe the model domain and energy convention."""
    print("Collinear LEPS comparison model with F between Be and H. Zero at separated Be and relaxed HF.")


def check(system, surface, geometry):
    """Order the atoms as Be, F, H."""
    if system != "BeFH" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
