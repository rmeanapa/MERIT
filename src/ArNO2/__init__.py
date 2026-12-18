"""Geometry ordering helpers for argon and nitrogen dioxide."""

from collections import Counter

import numpy as np


ATOM_SYMBOLS = ("Ar", "N", "O", "O")
SURFACES = ("ArNO2_DiNT", "ArNO2_DiNT_B", "ArNO2_DiNT_C")


def intro():
    """Print the surfaces currently registered for this system."""

    print("ArNO2 potential energy surfaces: {}".format(", ".join(SURFACES)))


def intro_detail():
    """Print the detailed surface list for this system."""

    print("NO2 dissociation with Ar collisions. Numerical target and analytic interaction gradients.")
    print("Preserve oxygen order. B changes the NO2 fit and C changes the Ar parameters.")


def check(system, surface, geometry):
    """Validate and order one geometry as Ar-N-O-O."""

    del system, surface
    if len(geometry) != len(ATOM_SYMBOLS):
        raise ValueError("ArNO2 requires four atoms")
    supplied_symbols = tuple(str(atom[0]) for atom in geometry)
    if Counter(supplied_symbols) != Counter(ATOM_SYMBOLS):
        raise ValueError("ArNO2 requires Ar, N and two O atoms")
    nitrogen = supplied_symbols.index("N")
    oxygens = [index for index, symbol in enumerate(supplied_symbols) if symbol == "O"]
    order = [supplied_symbols.index("Ar"), nitrogen] + oxygens
    coordinates = np.asarray(
        [[float(value) for value in geometry[index][1:4]] for index in order],
        dtype=float,
    )
    rank = np.asarray([(ATOM_SYMBOLS[position], order[position]) for position in range(4)], dtype=object)
    return coordinates, rank


def reverse_order(energy, gradient, coupling, geometry, rank_ordered):
    """Restore Cartesian tensors to the caller's atom ordering."""

    del geometry
    inverse = np.argsort(np.asarray(rank_ordered[:, 1], dtype=int))
    return energy, gradient[:, inverse, :], coupling[:, :, inverse, :]


def reverse_order_dpem(matrix, matrix_gradient, geometry, rank_ordered):
    """Restore diabatic Cartesian tensors to the caller's atom ordering."""

    del geometry
    inverse = np.argsort(np.asarray(rank_ordered[:, 1], dtype=int))
    return matrix, matrix_gradient[:, :, inverse, :]
