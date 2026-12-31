"""Ordered C2H6 tight binding with H2 collisions. Bath H atoms last."""

from merit.core.python.geometry import reorder_dimer, reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ('C', 'C', 'H', 'H', 'H', 'H', 'H', 'H', 'H', 'H')
SURFACES = ('C2H8_DiNT_TB_Exp6', 'C2H8_MBnrg')


def intro():
    """List the DiNT models available for C2H8."""
    print("C2H8 models: " + ", ".join(SURFACES))


def intro_detail():
    """Document the meaning of the site labels."""
    intro()
    print("Ordered C2H6 tight binding with H2 collisions. Bath H atoms last.")


def check(system, surface, geometry):
    """Preserve occurrence order among matching site labels."""
    if system != "C2H8" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    if surface == "C2H8_MBnrg":
        return reorder_dimer(geometry, "CHHHH", "CHHHH", system)
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
