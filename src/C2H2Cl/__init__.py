"""Geometry ordering helpers for the C2H2Cl system."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem


ATOM_SYMBOLS = ("Cl", "H", "H", "C", "C")
SURFACES = ("C2H2Cl_FI_NN_2025",)


def intro():
    """Print the surfaces currently registered for this system."""

    print("C2H2Cl potential energy surfaces: {}".format(", ".join(SURFACES)))


def intro_detail():
    """Print the detailed surface list for this system."""

    print("C2H2Cl_FI_NN_2025 gives the Cl + acetylene reaction energy.")


def check(system, surface, geometry):
    """Validate and reorder one geometry into the system's canonical order."""

    if system != "C2H2Cl" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
