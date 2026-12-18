"""HO2 + nitrogen. Preserve the ordered H,O,O target."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ('H', 'O', 'O', 'N', 'N')
SURFACES = (
    "HO2N2_DiNT_LS",
    "HO2N2_DiNT_LS3C",
    "HO2N2_DiNT_LSB",
    "HO2N2_DiNT_LSC",
    "HO2N2_DiNT_LSD",
    "HO2N2_DiNT_LSE",
)


def intro():
    """List the DiNT models available for HO2N2."""
    print("HO2N2 models: " + ", ".join(SURFACES))


def intro_detail():
    """Document the meaning of the site labels."""
    intro()
    print("HO2 + nitrogen. Preserve the ordered H,O,O target.")


def check(system, surface, geometry):
    """Preserve occurrence order among matching site labels."""
    if system != "HO2N2" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
