"""Local cyclic and linear C2N anion force fields. Linear fits use the first carbon as the central atom."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ('C', 'C', 'N')
SURFACES = ('C2Nm_Cyclic_MORSE_COSINE', 'C2Nm_Linear_MORSE_SINE', 'C2Nm_Cyclic_QFF', 'C2Nm_Linear_QFF')


def intro():
    """List the force fields available for C2Nm."""
    print("C2Nm models: " + ", ".join(SURFACES))


def intro_detail():
    """Document the meaning of the site labels."""
    intro()
    print("Local cyclic and linear C2N anion force fields. Linear fits use the first carbon as the central atom.")


def check(system, surface, geometry):
    """Preserve occurrence order among matching site labels."""
    if system != "C2Nm" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
