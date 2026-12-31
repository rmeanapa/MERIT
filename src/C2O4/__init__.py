"""Flexible co2 co2 gas-phase dimer."""
from merit.core.python.geometry import reorder_dimer, reverse_order, reverse_order_dpem
SURFACES = ("C2O4_MBnrg",)


def intro():
    print("C2O4_MBnrg: flexible co2 co2 dimer energy and Cartesian gradient")


def intro_detail():
    intro()


def check(system, surface, geometry):
    if surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_dimer(geometry, "COO", "COO", system)
