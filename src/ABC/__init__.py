"""Labeled sites for the A + BC exchange benchmark."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ("A", "B", "C")
SURFACES = ("ABC_LEPS_IPI_M1",)


def intro():
    """List the exchange benchmark."""
    print("ABC_LEPS_IPI_M1: A + BC exchange, energy and gradient.")


def intro_detail():
    """Describe the reference geometry and conventions."""
    print("i-PI LEPS model I uses three distinct sites with B between A and C on the collinear path.")


def check(system, surface, geometry):
    """Order benchmark coordinates by site label."""
    if system != "ABC" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
