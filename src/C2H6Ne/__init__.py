"""Ordered C2H6 tight binding with Ne collisions."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ('C', 'C', 'H', 'H', 'H', 'H', 'H', 'H', 'Ne')
SURFACES = ('C2H6Ne_DiNT_TB_Exp6',)


def intro():
    """List the DiNT models available for C2H6Ne."""
    print("C2H6Ne models: " + ", ".join(SURFACES))


def intro_detail():
    """Document the meaning of the site labels."""
    intro()
    print("Ordered C2H6 tight binding with Ne collisions.")


def check(system, surface, geometry):
    """Preserve occurrence order among matching site labels."""
    if system != "C2H6Ne" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
