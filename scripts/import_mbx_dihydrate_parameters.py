"""Embed the MB-pol water pair and the alkali-metal and halide MB-nrg dihydrate fits from a pinned local MBX checkout."""

import argparse
import re
import subprocess
from pathlib import Path

from import_mbx_neutral_polynomials import (
    DESTINATION,
    REVISION,
    clean,
    polynomial_graph,
)


def array(name, values, kind="real(wp)"):
    """Wrap parameter arrays within free-form Fortran continuation limits."""
    width = 3 if kind == "real(wp)" else 12
    items = [str(value) + ("_wp" if kind == "real(wp)" else "") for value in values]
    lines = [f"    {kind}, parameter :: {name}({len(items)}) = [ &"]
    for pos in range(0, len(items), width):
        lines.append(
            "        "
            + ", ".join(items[pos : pos + width])
            + (", &" if pos + width < len(items) else " ]")
        )
    return lines


def coefficients(text):
    return (
        re.search(r"(?:thefit|the_poly)\[\]\s*=\s*\{([^}]+)", text)[1]
        .replace("\n", "")
        .strip()
        .strip(",")
        .split(",")
    )


def emit_basis(path, name, expression, nvars, ncoeff):
    ops, constants, result = polynomial_graph(expression, nvars, ncoeff)
    base = nvars + ncoeff + 10
    mod = "merit_mbx_" + name + "_basis"
    lines = [
        "! Generated from released model data, MBX " + REVISION + ".",
        "module " + mod,
        "    use merit_kinds, only: wp",
        "    use merit_mbx_polynomial_graph, only: apply",
        "    implicit none",
        "    private",
        "    public :: polynomial",
    ]
    for i in range(0, len(ops), 800):
        lines += array(
            "op" + str(i), [v for pair in ops[i : i + 800] for v in pair], "integer"
        )
    lines += [
        "",
        "    contains",
        "",
        "    !> @brief Evaluate the fitted invariant polynomial in its original evaluation order.",
        "    function polynomial( x, a ) result(e)",
        f"        real(wp), intent(in) :: x({nvars}), a({ncoeff})",
        "        real(wp) :: e",
        "        real(wp), allocatable :: work(:)",
        "        integer :: offset",
        f"        allocate(work({base + len(ops)}))",
        f"        work(:{nvars}) = x",
        f"        work({nvars + 1}:{nvars + ncoeff}) = a",
        f"        offset = {base}",
    ]
    for i, c in enumerate(constants):
        lines.append(f"        work({nvars + ncoeff + i + 1}) = {float(c)}_wp")
    for i in range(0, len(ops), 800):
        lines.append(f"        call apply(work, offset, op{i})")
    lines += [
        f"        e = work({result})",
        "    end function polynomial",
        "end module " + mod,
    ]
    (path / (mod + ".f90")).write_text("\n".join(lines) + "\n")


def emit_fit(path, name, coeff, params):
    mod = "merit_mbx_" + name + "_coefficients"
    lines = [
        "! Generated from released model data, MBX " + REVISION + ".",
        "module " + mod,
        "    use merit_kinds, only: wp",
        "    implicit none",
        "    private",
        "    public :: coeff, " + ", ".join(params),
    ]
    blocks = []
    for i in range(0, len(coeff), 300):
        blocks.append(f"block{i}")
        lines += array(blocks[-1], [x.strip() for x in coeff[i : i + 300]])
    declaration = f"    real(wp), parameter :: coeff({len(coeff)}) = ["
    for start in range(0, len(blocks), 6):
        group = ", ".join(blocks[start : start + 6])
        prefix = declaration if start == 0 else "        & "
        suffix = ", &" if start + 6 < len(blocks) else "]"
        lines.append(prefix + group + suffix)
    for key, values in params.items():
        lines += array(key, values)
    lines += ["end module " + mod]
    (path / (mod + ".f90")).write_text("\n".join(lines) + "\n")


def generate(root):
    water = clean((root / "2b/x2b-v9x.cpp").read_text())
    wpoly = clean((root / "2b/poly-2b-v6x-nogrd.cpp").read_text())
    wpoly = re.sub(r"x\[nv \+ nd \* (\d+)\]", r"x[\1]", wpoly).replace("x[nv]", "x[0]")
    wpoly = re.sub(
        r"energy\[nv\] = ([^;]+);.*", "return " + r"\1;", wpoly, flags=re.DOTALL
    )
    coeff = coefficients(water)
    emit_basis(DESTINATION / "core", "water_pair", wpoly, 31, len(coeff))
    params = dict(re.findall(r"x2b_v9x::(\w+) = ([-+.\deE]+);", water))
    radial = [
        "k_HH_intra",
        "k_OH_intra",
        "k_HH_coul",
        "k_OH_coul",
        "k_OO_coul",
        "k_XH_main",
        "k_XO_main",
        "k_XX_main",
    ]
    emit_fit(
        DESTINATION / "core",
        "water_pair",
        coeff,
        dict(
            radial=[params[k] for k in radial],
            switch_r=[params["r2i"], params["r2f"]],
            virtual_site=[params["in_plane_gamma"], params["out_of_plane_gamma"]],
        ),
    )
    text = clean((root / "3b/x3b-h2o-ion-v1x-deg4-filtered.cpp").read_text())
    poly = clean((root / "3b/poly-3b-h2o-ion-v1x_deg4_filtered.cpp").read_text())
    # The subsequent temporaries in the upstream evaluator compute derivatives only.
    target = re.search(r"double e = (t\d+);", poly)[1]
    last_assignment = re.search(r"const double " + target + r"\s*=\s*[^;]+;", poly)
    poly = poly[: last_assignment.end()] + "\nreturn " + target + ";"
    for ion in ("Li", "Na", "K", "Rb", "Cs"):
        block = text.split(f'm3 == "{ion.lower()}+"')[1].split("std::copy")[0]
        coeff = coefficients(block)
        if ion == "Li":
            emit_basis(DESTINATION / "core", "dihydrate", poly, 21, len(coeff))
        params = dict(re.findall(r"\b(m_\w+)\s*=\s*([-+.\deE]+);", block))
        groups = ["OH_intra", "HH_intra", "HH", "OH", "OO", "XH", "XO"]
        path = DESTINATION / (ion + "H4O2p")
        path.mkdir(exist_ok=True)
        emit_fit(
            path,
            ion.lower() + "_dihydrate",
            coeff,
            dict(
                k=[params["m_k" + g] for g in groups],
                r0=[params["m_d" + g] for g in groups],
                switch_r=[params["m_r3i"], params["m_r3f"]],
            ),
        )


def generate_halides(root):
    source = clean((root / "3b/mbnrg_3b_A1_B1C2X2_B1C2X2_deg4_v1.cpp").read_text())
    basis = clean((root / "3b/poly_3b_A1_B1C2X2_B1C2X2_deg4_nograd_v1.cpp").read_text())
    emit_basis(DESTINATION / "core", "halide_dihydrate", basis, 41, 3173)
    radial_names = [
        "m_k_x_inter_A_B_0",
        "m_k_x_inter_A_C_0",
        "m_k_x_inter_A_X_0",
        "m_k_x_inter_B_B_0",
        "m_k_x_intra_B_C_1",
        "m_k_x_inter_B_C_0",
        "m_k_x_inter_B_X_0",
        "m_k_x_intra_C_C_1",
        "m_k_x_inter_C_C_0",
        "m_k_x_inter_C_X_0",
        "m_k_x_inter_X_X_0",
    ]
    for ion in ("F", "Cl", "Br", "I"):
        block = source.split(f'mon1 == "{ion.lower()}-"')[1]
        coeff = re.search(r"coefficients = std::vector<double>\s*\{([^}]+)\}", block)[
            1
        ].split(",")
        params = dict(
            re.findall(
                r"\b(m_\w+)\s*=\s*([-+.\deE]+);", block.split("};")[1].split("}")[0]
            )
        )
        assert len(coeff) == 3173
        path = DESTINATION / (ion + "H4O2m")
        path.mkdir(exist_ok=True)
        emit_fit(
            path,
            ion.lower() + "_dihydrate",
            coeff,
            dict(
                k=[params[n] for n in radial_names],
                switch_r=[params["m_ri"], params["m_ro"]],
            ),
        )


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("mbx", type=Path)
    path = parser.parse_args().mbx.resolve()
    if (
        subprocess.check_output(
            ["git", "-C", str(path), "rev-parse", "HEAD"], text=True
        ).strip()
        != REVISION
    ):
        parser.error("requires MBX " + REVISION)
    generate(path / "src/potential")
    generate_halides(path / "src/potential")
