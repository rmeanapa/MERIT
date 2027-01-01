"""Flexible Cs⁺(H₂O)₂ gas-phase complex."""
from merit.core.python.geometry import reorder_dihydrate, reverse_order, reverse_order_dpem

SURFACES = ("CsH4O2p_MBnrg",)


def intro():
    print("CsH4O2p_MBnrg: total energy and Cartesian gradient of Cs⁺(H₂O)₂")


def intro_detail():
    intro()


def check(system, surface, geometry):
    if surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_dihydrate(geometry, "Cs", system)
