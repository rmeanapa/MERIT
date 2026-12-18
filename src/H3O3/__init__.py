"""HO2 + water. Preserve H,O,O target and O,H,H bath occurrence order."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ('H', 'O', 'O', 'O', 'H', 'H')
SURFACES = (
    "H3O3_DiNT_LS2",
)


def intro():
    """List the DiNT models available for H3O3."""
    print("H3O3 models: " + ", ".join(SURFACES))


def intro_detail():
    """Document the meaning of the site labels."""
    intro()
    print("HO2 + water. Preserve H,O,O target and O,H,H bath occurrence order.")


def check(system, surface, geometry):
    """Preserve occurrence order among matching site labels."""
    if system != "H3O3" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
