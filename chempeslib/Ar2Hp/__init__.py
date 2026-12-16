"""Geometry ordering helpers for the Ar2Hp system."""

from chempeslib.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem


ATOM_SYMBOLS = ('H', 'Ar', 'Ar')
SURFACES = ("Ar2Hp_Koner_PIP",)


def intro():
    """Print the surfaces currently registered for this system."""

    print("Ar2Hp potential energy surfaces: {}".format(", ".join(SURFACES)))


def intro_detail():
    """Print the detailed surface list for this system."""

    print("Ar2Hp_Koner_PIP gives the Ar–H–Ar cation energy and gradient.")


def check(system, surface, geometry):
    """Validate and reorder one geometry into the system's canonical order."""

    if system != "Ar2Hp" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
