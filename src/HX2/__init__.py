"""Geometry ordering helpers for the ANT H-X-X benchmark system."""

from merit.core.python.geometry import reorder_geometry, reverse_order, reverse_order_dpem

ATOM_SYMBOLS = ("H", "X", "X")
SURFACES = (
    "HX2_ANT_ad_2023", "HX2_ANT_ad_2023_DPEM",
    "HX2_ANT_exb_2023", "HX2_ANT_exb_2023_DPEM",
    "HX2_ANT_OH_2023", "HX2_ANT_OH_2023_DPEM",
)

def intro():
    """Print the benchmark models currently registered for this system."""
    print("ANT H-X-X benchmarks: {}".format(", ".join(SURFACES)))

def intro_detail():
    """Describe the H-X-X benchmark family."""
    print("H-X-X uses placeholder X atoms to test two-state nonadiabatic algorithms.")

def check(system, surface, geometry):
    """Validate and reorder one geometry into H, X, X order."""
    if system != "HX2" or surface not in SURFACES:
        raise ValueError(f"Unknown surface {system}/{surface}")
    return reorder_geometry(geometry, ATOM_SYMBOLS, system)
