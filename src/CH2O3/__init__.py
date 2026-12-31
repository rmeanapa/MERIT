"""Flexible h2o co2 gas-phase dimer."""
from merit.core.python.geometry import reorder_dimer, reverse_order, reverse_order_dpem
SURFACES = ("CH2O3_MBnrg",)


def intro():
    print("CH2O3_MBnrg: flexible h2o co2 dimer energy and Cartesian gradient")


def intro_detail():
    intro()


def check(system, surface, geometry):
    if surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_dimer(geometry, "OHH", "COO", system)
