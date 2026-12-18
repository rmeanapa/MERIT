"""HO2 + argon. Preserve the ordered H,O,O target."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ("Ar", "H", "O", "O")
SURFACES = ("ArHO2_DiNT_Exp6",)


def intro():
    """List the DiNT models available for ArHO2."""
    print("ArHO2 models: " + ", ".join(SURFACES))


def intro_detail():
    """Document the meaning of the site labels."""
    intro()
    print("HO2 + argon. Preserve the ordered H,O,O target.")


def check(system, surface, geometry):
    """Preserve occurrence order among matching site labels."""
    if system != "ArHO2" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
