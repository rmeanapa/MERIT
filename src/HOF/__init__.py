"""Hypofluorous acid near its bent equilibrium geometry."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ("H", "O", "F")
SURFACES = ("HOF_PyPES_QFF_1999",)


def intro():
    print("HOF_PyPES_QFF_1999: energy and analytic Cartesian gradient")


def intro_detail():
    print("HOF_PyPES_QFF_1999: Breidung et al. quartic force field, PyPES option 1")


def check(system, surface, geometry):
    if surface not in SURFACES:
        raise ValueError("unknown HOF surface: {}".format(surface))
    return reorder_geometry(geometry, ATOM_SYMBOLS, "HOF")
