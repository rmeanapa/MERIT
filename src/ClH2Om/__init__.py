"""Flexible Cl⁻·H₂O gas-phase dimer."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ("O", "H", "H", "Cl")
SURFACES = ("ClH2Om_MBnrg",)


def intro():
    print("ClH2Om_MBnrg: flexible halide–water dimer energy and Cartesian gradient")


def intro_detail():
    intro()


def check(system, surface, geometry):
    if surface not in SURFACES:
        raise ValueError(f"unknown ClH2Om surface: {surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, "ClH2Om")
