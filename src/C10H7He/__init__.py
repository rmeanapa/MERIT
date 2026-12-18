"""Ordered C10H7 tight binding with He collisions. Radical carbon first."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ('C', 'C', 'C', 'C', 'C', 'C', 'C', 'C', 'C', 'C', 'H', 'H', 'H', 'H', 'H', 'H', 'H', 'He')
SURFACES = ('C10H7He_DiNT_TB_Exp6',)


def intro():
    """List the DiNT models available for C10H7He."""
    print("C10H7He models: " + ", ".join(SURFACES))


def intro_detail():
    """Document the meaning of the site labels."""
    intro()
    print("Ordered C10H7 tight binding with He collisions. Radical carbon first.")


def check(system, surface, geometry):
    """Preserve occurrence order among matching site labels."""
    if system != "C10H7He" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
