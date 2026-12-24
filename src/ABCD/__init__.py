"""Four labeled sites in the i-PI Model II exchange benchmark."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ("A", "B", "C", "D")
SURFACES = ("ABCD_LEPS_IPI_M2",)


def intro():
    """List the four-site benchmark."""
    print("ABCD_LEPS_IPI_M2: spring-coupled A + BC exchange, energy and gradient.")


def intro_detail():
    """Explain the laboratory frame of the original model."""
    print("Fix A and C on the x axis with B between them. Site D couples through Bx - Dx.")


def check(system, surface, geometry):
    """Order sites by their unique model labels."""
    if system != "ABCD" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
