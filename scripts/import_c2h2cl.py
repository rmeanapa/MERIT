"""Embed the five Bai et al. network files from Supplementary Software 1."""

import zipfile

from scripts.format_fortran import format_source_text


def parameters(archive):
    """Validate each neuron's source and weight ranges before packing the layers."""
    lines = [
        "!> @brief Immutable scaling ranges and network weights for Cl + acetylene.",
        "module merit_c2h2cl_parameters",
        "    use merit_kinds, only: wp",
        "    implicit none",
        "    private",
        "    public :: ranges, weights",
    ]

    def vector(name, values):
        lines.append(f"    real(wp), parameter :: {name}({len(values)}) = [ &")
        for start in range(0, len(values), 3):
            group = ", ".join(value + "_wp" for value in values[start:start+3])
            ending = ", &" if start+3 < len(values) else " ]"
            lines.append("        & " + group + ending)

    with zipfile.ZipFile(archive) as release:
        for fit in range(1, 6):
            rows = iter(release.read(f"pes/c2h2cl-pes/c2h2clnet.{fit}").decode("ascii").splitlines())
            if [int(next(rows)) for _ in range(5)] != [2, 16, 50, 50, 3451]:
                raise ValueError("Unexpected Cl + acetylene network architecture")
            limits = [next(rows).split() for _ in range(17)]
            if any(len(pair) != 2 or float(pair[0]) >= float(pair[1]) for pair in limits):
                raise ValueError("Invalid network scaling range")
            vector(f"range_{fit}", [value for pair in limits for value in pair])
            offset = 1
            for first, width, count in [(1, 17, 50), (18, 51, 50), (69, 51, 1)]:
                for _ in range(count):
                    expected = [first, first+width-1, offset, offset+width-1]
                    if list(map(int, next(rows).split())) != expected:
                        raise ValueError("Unexpected network connectivity")
                    offset += width
            # The released evaluator stops after nw weights, before two training bookkeeping integers.
            values = [next(rows).strip() for _ in range(offset-1)]
            parts = []
            for start in range(0, len(values), 300):
                name = f"fit_{fit}_part_{len(parts)+1}"
                vector(name, values[start:start+300])
                parts.append(name)
            lines.append(f"    real(wp), parameter :: fit_{fit}(3451) = [ &")
            lines.append("        & " + ", &\n        & ".join(", ".join(parts[i:i+4]) for i in range(0,len(parts),4)) + " ]")
    for name, shape, prefix in [("ranges", "2,17,5", "range"), ("weights", "3451,5", "fit")]:
        parts = ", ".join(f"{prefix}_{n}" for n in range(1, 6))
        lines.append(f"    real(wp), parameter :: {name}({shape}) = reshape([ {parts} ], [{shape}])")
    return format_source_text("\n".join(lines + ["end module merit_c2h2cl_parameters", ""]))
