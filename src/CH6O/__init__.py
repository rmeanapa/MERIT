"""Flexible h2o ch4 gas-phase dimer."""
from merit.core.python.geometry import reorder_dimer, reverse_order, reverse_order_dpem
SURFACES = ("CH6O_MBnrg",)


def intro():
    print("CH6O_MBnrg: flexible h2o ch4 dimer energy and Cartesian gradient")


def intro_detail():
    intro()


def check(system, surface, geometry):
    if surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_dimer(geometry, "OHH", "CHHHH", system)
