"""Ordered C2H6 tight binding with CO collisions. Bath C last among carbons."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ('C', 'C', 'H', 'H', 'H', 'H', 'H', 'H', 'C', 'O')
SURFACES = ('C3H6O_DiNT_TB_Exp6',)


def intro():
    """List the DiNT models available for C3H6O."""
    print("C3H6O models: " + ", ".join(SURFACES))


def intro_detail():
    """Document the meaning of the site labels."""
    intro()
    print("Ordered C2H6 tight binding with CO collisions. Bath C last among carbons.")


def check(system, surface, geometry):
    """Preserve occurrence order among matching site labels."""
    if system != "C3H6O" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
