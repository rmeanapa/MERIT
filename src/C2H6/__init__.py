"""Ordered C2H6 tight binding."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ('C', 'C', 'H', 'H', 'H', 'H', 'H', 'H')
SURFACES = ('C2H6_DiNT_TB101AJ', 'C2H6_DiNT_TB101WM')


def intro():
    """List the DiNT models available for C2H6."""
    print("C2H6 models: " + ", ".join(SURFACES))


def intro_detail():
    """Document the meaning of the site labels."""
    intro()
    print("Ordered C2H6 tight binding.")


def check(system, surface, geometry):
    """Preserve occurrence order among matching site labels."""
    if system != "C2H6" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
