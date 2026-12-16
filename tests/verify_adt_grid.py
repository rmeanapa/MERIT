"""Verify a published real ADT grid against its adiabatic energies and rotations."""
import argparse
from pathlib import Path

import numpy as np


def verify_grid(energies_path, matrix_directory):
    energies = np.loadtxt(energies_path, ndmin=2)
    rows = sorted(matrix_directory.glob("Diabatic_Row_*.dat"),
                  key=lambda path: int(path.stem.rsplit("_", 1)[1]))
    states = len(rows)
    axes = energies.shape[1] - states
    if states < 2 or axes < 1:
        raise ValueError("Expected grid coordinates and at least two electronic states")

    def read_rows(prefix):
        values = []
        for i in range(1, states + 1):
            row = np.loadtxt(matrix_directory / f"{prefix}_Row_{i}.dat", ndmin=2)
            if row.shape != energies.shape:
                raise ValueError("Grid dimensions differ")
            np.testing.assert_allclose(row[:, :axes], energies[:, :axes], atol=1e-6, rtol=0)
            values.append(row[:, axes:])
        return np.stack(values, axis=1)

    rotation = read_rows("Matrix")
    reference = read_rows("Diabatic")
    transpose = rotation.transpose(0, 2, 1)
    computed = transpose @ (energies[:, axes:, None] * rotation)
    # The released rotations and energies have eight decimal places. Propagate
    # half a last digit through both rotation factors for each grid point.
    bound = 1.1e-8 * (1 + np.abs(energies[:, axes:]).sum(axis=1))
    if not np.all(np.abs(computed - reference) <= bound[:, None, None]):
        raise ValueError("Diabatic matrices disagree beyond tabulation precision")
    return len(energies), states, np.max(np.abs(computed - reference))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("energies", type=Path)
    parser.add_argument("matrix_directory", type=Path)
    args = parser.parse_args()
    print("nodes, states, maximum absolute difference:", *verify_grid(args.energies, args.matrix_directory))
