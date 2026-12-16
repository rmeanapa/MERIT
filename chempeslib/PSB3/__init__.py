"""Geometry ordering helpers for the PSB3 system."""

from chempeslib.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem


ATOM_SYMBOLS = ('C',)*5 + ('N',) + ('H',)*8
SURFACES = ("PSB3_Marsili_2020_DPEM",)


def intro():
    """Print the surfaces currently registered for this system."""

    print("PSB3 potential energy surfaces: {}".format(", ".join(SURFACES)))


def intro_detail():
    """Print the detailed surface list for this system."""

    print("PSB3_Marsili_2020_DPEM expects C1-C5, N, H1-H4, H5a, H5b, HNa, HNb.")


def check(system, surface, geometry):
    """Validate and reorder one geometry into the system's canonical order."""

    if system != "PSB3" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
