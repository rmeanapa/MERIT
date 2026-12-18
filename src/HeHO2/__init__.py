"""Geometry ordering helpers for the helium and hydroperoxyl."""

from collections import Counter

import numpy as np


ATOM_SYMBOLS = ("He", "H", "O", "O")
SURFACES = ("HeHO2_DiNT_LS", "HeHO2_DiNT_LS2", "HeHO2_DiNT_Exp6")


def intro():
    """Print the surfaces currently registered for this system."""

    print("HeHO2 potential energy surfaces: {}".format(", ".join(SURFACES)))


def intro_detail():
    """Print the detailed surface list for this system."""

    print("HeHO2_DiNT_LS and HeHO2_DiNT_LS2: helium collisions with HO2, energy and numerical gradient.")
    print("HeHO2_DiNT_Exp6: damped exp-6 helium interaction with analytic bath gradient.")
    print("Preserve oxygen order. LS2 symmetrizes only the helium interaction.")


def check(system, surface, geometry):
    """Validate and order one geometry as He-H-O-O."""

    del system, surface
    if len(geometry) != len(ATOM_SYMBOLS):
        raise ValueError("HeHO2 requires four atoms")
    supplied_symbols = tuple(str(atom[0]) for atom in geometry)
    if Counter(supplied_symbols) != Counter(ATOM_SYMBOLS):
        raise ValueError("HeHO2 requires He, H and two O atoms")
    hydrogen = supplied_symbols.index("H")
    oxygens = [index for index, symbol in enumerate(supplied_symbols) if symbol == "O"]
    order = [supplied_symbols.index("He"), hydrogen] + oxygens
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
