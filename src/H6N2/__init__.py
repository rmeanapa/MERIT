"""Flexible nh3 nh3 gas-phase dimer."""
from merit.core.python.geometry import reorder_dimer, reverse_order, reverse_order_dpem
SURFACES = ("H6N2_MBnrg",)


def intro():
    print("H6N2_MBnrg: flexible nh3 nh3 dimer energy and Cartesian gradient")


def intro_detail():
    intro()


def check(system, surface, geometry):
    if surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_dimer(geometry, "NHHH", "NHHH", system)
