"""Ordered C10H7 tight binding with Ar collisions."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ('C', 'C', 'C', 'C', 'C', 'C', 'C', 'C', 'C', 'C', 'H', 'H', 'H', 'H', 'H', 'H', 'H', 'Ar')
SURFACES = ('ArC10H7_DiNT_TB_Exp6',)


def intro():
    """List the DiNT models available for ArC10H7."""
    print("ArC10H7 models: " + ", ".join(SURFACES))


def intro_detail():
    """Document the meaning of the site labels."""
    intro()
    print("Ordered C10H7 tight binding with Ar collisions.")


def check(system, surface, geometry):
    """Preserve occurrence order among matching site labels."""
    if system != "ArC10H7" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
