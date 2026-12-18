"""Ordered C2H6 tight binding with N2 collisions."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ('C', 'C', 'H', 'H', 'H', 'H', 'H', 'H', 'N', 'N')
SURFACES = ('C2H6N2_DiNT_TB_Exp6',)


def intro():
    """List the DiNT models available for C2H6N2."""
    print("C2H6N2 models: " + ", ".join(SURFACES))


def intro_detail():
    """Document the meaning of the site labels."""
    intro()
    print("Ordered C2H6 tight binding with N2 collisions.")


def check(system, surface, geometry):
    """Preserve occurrence order among matching site labels."""
    if system != "C2H6N2" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
