"""Linear proton transfer between two equivalent model sites."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ("A", "H", "B")
SURFACES = ("AHB_MGB_2006", "AHB_QML_Confined")


def intro():
    """List the available proton-transfer models."""
    print("Linear proton transfer with analytic gradients:", ", ".join(SURFACES))


def intro_detail():
    """Describe the labels and the coordinate domain."""
    print("Use A and B for the two ends and H for the shared proton. Only motion along AB enters the model.")


def check(system, surface, geometry):
    """Order the donor, proton and acceptor by site label."""
    if system != "AHB" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
