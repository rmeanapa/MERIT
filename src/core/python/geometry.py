"""Shared geometry-ordering helpers for Python PES adapters."""

from collections import Counter

import numpy as np


def reorder_geometry(geometry, atom_symbols, system_name):
    """Validate and reorder a labeled geometry into a canonical atom order."""

    canonical = tuple(atom_symbols)
    if len(geometry) != len(canonical):
        raise ValueError(
            "{} requires {} atoms".format(system_name, len(canonical))
        )
    supplied = tuple(str(atom[0]) for atom in geometry)
    if Counter(supplied) != Counter(canonical):
        raise ValueError(
            "{} requires atoms {}".format(system_name, ", ".join(canonical))
        )
    available = {}
    for index, symbol in enumerate(supplied):
        available.setdefault(symbol, []).append(index)
    ordered_indices = [available[symbol].pop(0) for symbol in canonical]
    coordinates = np.asarray(
        [
            [float(value) for value in geometry[index][1:4]]
            for index in ordered_indices
        ],
        dtype=float,
    )
    rank = np.asarray(
        [
            (canonical[index], original)
            for index, original in enumerate(ordered_indices)
        ],
        dtype=object,
    )
    return coordinates, rank


def reverse_order(energy, gradient, coupling, geometry, rank_ordered):
    """Restore adiabatic derivatives to the caller's atom order."""

    del geometry
    reordered_gradient = np.zeros_like(gradient)
    reordered_coupling = np.zeros_like(coupling)
    for ordered, (_, original) in enumerate(rank_ordered):
        reordered_gradient[:, int(original), :] = gradient[:, ordered, :]
        reordered_coupling[:, :, int(original), :] = coupling[:, :, ordered, :]
    return energy, reordered_gradient, reordered_coupling


def reverse_order_dpem(matrix, matrix_gradient, geometry, rank_ordered):
    """Restore diabatic derivatives to the caller's atom order."""

    del geometry
    reordered_gradient = np.zeros_like(matrix_gradient)
    for ordered, (_, original) in enumerate(rank_ordered):
        reordered_gradient[:, :, int(original), :] = matrix_gradient[:, :, ordered, :]
    return matrix, reordered_gradient


def reorder_dimer(geometry, first, second, system_name):
    """Assign the labeled atoms to two intact monomers by their shortest total squared bond length."""
    from itertools import combinations

    coords, rank = reorder_geometry(geometry, first + second, system_name)
    labels = rank[:, 0]
    best = None
    for a in np.flatnonzero(labels == first[0]):
        for b in np.flatnonzero(labels == second[0]):
            if a == b:
                continue
            remaining = [i for i in range(len(rank)) if i not in (a, b)]
            for outer in combinations((i for i in remaining if labels[i] == first[1]), len(first)-1):
                tail = [i for i in remaining if i not in outer]
                if any(labels[i] != second[1] for i in tail):
                    continue
                cost = np.sum((coords[list(outer)]-coords[a])**2) + np.sum((coords[tail]-coords[b])**2)
                order = [a, *outer, b, *tail]
                if best is None or cost < best[0]:
                    best = cost, order
    return coords[best[1]], rank[best[1]]


def reorder_dihydrate(geometry, ion, system_name):
    """Group two intact waters and place the alkali ion last, retaining the derivative permutation."""
    symbols = ("O", "H", "H", "O", "H", "H", ion)
    coords, rank = reorder_geometry(geometry, symbols, system_name)
    waters = [[label, *point] for label, point in zip(symbols[:6], coords[:6])]
    _, water_rank = reorder_dimer(waters, "OHH", "OHH", system_name)
    order = [int(index) for index in water_rank[:, 1]] + [6]
    return coords[order], rank[order]
