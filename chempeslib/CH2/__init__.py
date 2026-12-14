"""Geometry helpers for the two-state CH2 diabatic surface."""

from chempeslib.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem


ATOM_SYMBOLS = ("C", "H", "H")
SURFACES = ("CH2_3App_NN_2026_DPEM",)


def intro():
    """Print the available CH2 potential energy surfaces."""

    print("CH2 potential energy surfaces: CH2_3App_NN_2026_DPEM (U/UG)")


def intro_detail():
    """Print the scientific scope of the CH2 diabatic model."""

    print(
        "CH2_3App_NN_2026_DPEM: two-state neural-network diabatic "
        "Hamiltonian for C(3P) + H2 exchange; matrix and numerical "
        "matrix gradient. J. Chem. Phys. 164, 064304 (2026), "
        "doi:10.1063/5.0314304."
    )


def check(system, surface, geometry):
    """Validate CH2 and order it as C-H-H without permuting equivalent H atoms."""

    del system
    if surface not in SURFACES:
        raise ValueError("unknown CH2 surface: {}".format(surface))
    return reorder_geometry(geometry, ATOM_SYMBOLS, "CH2")
