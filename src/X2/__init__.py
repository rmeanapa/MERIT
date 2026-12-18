"""Two-site benchmarks. X denotes a site, not an atom type."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ('X', 'X')
SURFACES = (
    "X2_DiNT_LJ",
    "X2_DiNT_BUCK",
    "X2_DiNT_1DSO_DPEM",
    "X2_DiNT_1DSO2_DPEM",
)


def intro():
    """List the DiNT models available for X2."""
    print("X2 models: " + ", ".join(SURFACES))


def intro_detail():
    """Document the meaning of the site labels."""
    intro()
    print("Two-site benchmarks. X denotes a site, not an atom type.")


def check(system, surface, geometry):
    """Preserve occurrence order among matching site labels."""
    if system != "X2" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
