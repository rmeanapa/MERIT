"""Geometry ordering helpers for the LiH2 system."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem


ATOM_SYMBOLS = ('Li', 'H', 'H')
SURFACES = ("LiH2_Yuan_2015",)


def intro():
    """Print the surfaces currently registered for this system."""

    print("LiH2 potential energy surfaces: {}".format(", ".join(SURFACES)))


def intro_detail():
    """Print the detailed surface list for this system."""

    print("LiH2_Yuan_2015 gives the neutral LiH₂ energy and gradient.")


def check(system, surface, geometry):
    """Validate and reorder one geometry into the system's canonical order."""

    if system != "LiH2" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
