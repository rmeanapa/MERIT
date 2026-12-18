"""Geometry ordering helpers for the ArH2p system."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem


ATOM_SYMBOLS = ('H', 'H', 'Ar')
SURFACES = ("ArH2p_Konings_GPR",)


def intro():
    """Print the surfaces currently registered for this system."""

    print("ArH2p potential energy surfaces: {}".format(", ".join(SURFACES)))


def intro_detail():
    """Print the detailed surface list for this system."""

    print("ArH2p_Konings_GPR gives the Ar–H–H cation energy and gradient.")


def check(system, surface, geometry):
    """Validate and reorder one geometry into the system's canonical order."""

    if system != "ArH2p" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
