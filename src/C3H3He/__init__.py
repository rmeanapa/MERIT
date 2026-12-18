"""Ordered C3H3 tight binding with He collisions."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ('C', 'C', 'C', 'H', 'H', 'H', 'He')
SURFACES = ('C3H3He_DiNT_TB_Exp6',)


def intro():
    """List the DiNT models available for C3H3He."""
    print("C3H3He models: " + ", ".join(SURFACES))


def intro_detail():
    """Document the meaning of the site labels."""
    intro()
    print("Ordered C3H3 tight binding with He collisions.")


def check(system, surface, geometry):
    """Preserve occurrence order among matching site labels."""
    if system != "C3H3He" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
