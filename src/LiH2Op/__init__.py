"""Flexible Li⁺·H₂O gas-phase dimer."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ("O", "H", "H", "Li")
SURFACES = ("LiH2Op_MBnrg",)


def intro():
    print("LiH2Op_MBnrg: flexible alkali-ion–water dimer energy and Cartesian gradient")


def intro_detail():
    intro()


def check(system, surface, geometry):
    if surface not in SURFACES:
        raise ValueError(f"unknown LiH2Op surface: {surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, "LiH2Op")
