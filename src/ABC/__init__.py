"""Labeled sites for the A + BC exchange benchmark."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ("A", "B", "C")
SURFACES = ("ABC_LEPS_IPI_M1", "ABC_LEPS_JMJ_1998")


def intro():
    """List the exchange benchmark."""
    print(", ".join(SURFACES) + ": A + BC exchange, energy and gradient.")


def intro_detail():
    """Describe the reference geometry and conventions."""
    print("Model I places B between A and C. ABC_LEPS_JMJ_1998 uses 0.30 for BC and ABC_LEPS_IPI_M1 for AC.")


def check(system, surface, geometry):
    """Order benchmark coordinates by site label."""
    if system != "ABC" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
