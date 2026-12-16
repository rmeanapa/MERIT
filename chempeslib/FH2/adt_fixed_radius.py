"""Three-state Path-6 ADT matrix on the published rho=10 bohr hypersphere."""
from pathlib import Path

import numpy as np


class FixedRadiusADT:
    """Interpolate the authors' matrix rows in theta and phi (radians)."""

    radius_bohr = 10.0

    def __init__(self, directory):
        directory = Path(directory)
        rows = [np.loadtxt(directory / f"Diabatic_Row_{i}.dat") for i in range(1, 4)]
        if any(row.shape != (3751, 5) or not np.isfinite(row).all() for row in rows):
            raise ValueError("Expected three finite 31 by 121 Path-6 matrix rows")
        grid = rows[0][:, :2].reshape(31, 121, 2)
        self.theta = grid[:, 0, 0].copy()
        self.phi = grid[0, :, 1].copy()
        if (not np.all(grid[:, :, 0] == self.theta[:, None])
                or not np.all(grid[:, :, 1] == self.phi)
                or np.any(np.diff(self.theta) <= 0) or np.any(np.diff(self.phi) <= 0)
                or any(not np.array_equal(row[:, :2], rows[0][:, :2]) for row in rows[1:])):
            raise ValueError("Inconsistent angular grids")
        self.matrix = np.stack([row[:, 2:] for row in rows], axis=1).reshape(31, 121, 3, 3)
        if not np.array_equal(self.matrix, self.matrix.swapaxes(-1, -2)):
            raise ValueError("The supplied diabatic matrix is asymmetric")

    def evaluate(self, theta, phi):
        """Return the bilinear matrix in the released units and electronic basis."""
        indices = []
        fractions = []
        for axis, angle in ((self.theta, theta), (self.phi, phi)):
            # Admit exact pi/2 and 2*pi despite six-decimal rounding in the tables.
            if not axis[0] <= angle <= max(axis[-1], round(axis[-1]/(np.pi/2))*np.pi/2):
                raise ValueError("Angle outside the released ADT grid")
            angle = min(angle, axis[-1])
            k = min(np.searchsorted(axis, angle, side="right") - 1, len(axis)-2)
            indices.append(k)
            fractions.append((angle-axis[k])/(axis[k+1]-axis[k]))
        i, j = indices
        t, p = fractions
        m = self.matrix
        return (1-t)*((1-p)*m[i,j]+p*m[i,j+1]) + t*((1-p)*m[i+1,j]+p*m[i+1,j+1])
