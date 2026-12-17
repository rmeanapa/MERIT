"""Two-mode retinal photoisomerization model of Hahn and Stock."""
import numpy as np


def evaluate(q):
    """Return H (eV) and dH[i,j,k] for torsion (rad) and dimensionless stretch."""
    q = np.asarray(q, dtype=float)
    if q.shape != (2,) or not np.isfinite(q).all():
        raise ValueError("Expected a finite torsion and stretch")
    phi, stretch = q
    twist = 1.0 - np.cos(phi)
    harmonic = 0.095*stretch**2
    coupling = 0.19*stretch
    matrix = np.array([[1.8*twist + harmonic, coupling],
                       [coupling, 2.48 - 0.545*twist + harmonic + 0.1*stretch]])
    gradient = np.array([[[1.8*np.sin(phi), coupling], [0., 0.19]],
                         [[0., 0.19], [-0.545*np.sin(phi), coupling + 0.1]]])
    return matrix, gradient
