"""Fulvene two-state linear vibronic coupling model (PCCP 2024)."""
import numpy as np

OMEGA = np.array([
    0.02610, 0.04530, 0.06174, 0.07760, 0.08560, 0.08750,
    0.09489, 0.09766, 0.10603, 0.11074, 0.11154, 0.11242,
    0.11739, 0.12811, 0.12909, 0.14578, 0.14629, 0.16851,
    0.18011, 0.18285, 0.19361, 0.20310, 0.20964, 0.22047,
    0.41409, 0.42437, 0.42759, 0.42790, 0.43081, 0.43248,
])
OMEGA.flags.writeable = False

KAPPA_1 = np.array([
    0.0, 0.0, 0.0, 0.0, 0.0, -0.00799,
    0.0, 0.0, 0.0, 0.0, 0.0, 0.0,
    0.00608, 0.0, 0.00487, 0.0, -0.01463, 0.0,
    0.0, -0.01265, -0.00096, -0.00421, 0.0, -0.00090,
    0.00464, 0.0, 0.0, 0.01287, 0.0, 0.05083,
])
KAPPA_1.flags.writeable = False

KAPPA_2 = np.array([
    0.0, 0.0, 0.0, 0.0, 0.0, -0.16463,
    0.0, 0.0, 0.0, 0.0, 0.0, 0.0,
    0.16902, 0.0, 0.20870, 0.0, -0.19129, 0.0,
    0.0, 0.12386, -0.06968, -0.38302, 0.0, 0.49293,
    -0.05766, 0.0, 0.0, 0.01640, 0.0, 0.03264,
])
KAPPA_2.flags.writeable = False

COUPLING = np.array([
    0.0, -0.02235, 0.0, 0.0, 0.0, 0.0,
    0.0, 0.0, -0.14659, 0.0, 0.0, 0.0,
    0.0, 0.04999, 0.0, 0.02678, 0.0, -0.07546,
    -0.14017, 0.0, 0.0, 0.0, 0.04228, 0.0,
    0.0, 0.00122, 0.00416, 0.0, -0.00788, 0.0,
])
COUPLING.flags.writeable = False

def evaluate(q):
    """Return the diabatic matrix (eV) and dH[i,j,k] for 30 dimensionless modes."""
    q = np.asarray(q, dtype=float)
    if q.shape != (30,) or not np.isfinite(q).all():
        raise ValueError("Expected 30 finite dimensionless normal coordinates")
    slope = OMEGA*q
    harmonic = 0.5*np.dot(slope, q)
    coupling = np.dot(COUPLING, q)
    matrix = np.array([[harmonic + np.dot(KAPPA_1, q), coupling],
                       [coupling, harmonic + np.dot(KAPPA_2, q) + 4.16142]])
    gradient = np.array([[slope + KAPPA_1, COUPLING], [COUPLING, slope + KAPPA_2]])
    return matrix, gradient
