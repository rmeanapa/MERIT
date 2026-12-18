"""Ordered C1H4 tight binding with Kr collisions."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ('C', 'H', 'H', 'H', 'H', 'Kr')
SURFACES = ('CH4Kr_DiNT_TB_Exp6',)


def intro():
    """List the DiNT models available for CH4Kr."""
    print("CH4Kr models: " + ", ".join(SURFACES))


def intro_detail():
    """Document the meaning of the site labels."""
    intro()
    print("Ordered C1H4 tight binding with Kr collisions.")


def check(system, surface, geometry):
    """Preserve occurrence order among matching site labels."""
    if system != "CH4Kr" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
