"""Extract the active networks from Yuan's checksum-pinned fixed-form listings."""
import re
import struct
from math import prod

from scripts.format_fortran import format_source_text


def literal(value):
    """Preserve the authors' default-real DATA rounding before conversion to wp."""
    return repr(struct.unpack("f", struct.pack("f", float(value)))[0]) + "_wp"


def generate(system, source):
    """Translate row-major network tables to MERIT input-by-node arrays."""
    text = source.read_text().lower()
    blocks = re.split(r"(?m)^\s*subroutine\s+", text)[1:]
    selected = (["v3_qz", "v3_extr", "v2_hh", "v2_lih"] if system == "LiH2" else
                [f"sh2pes_i_{i}" for i in (1, 2, 4, 5, 6, 7, 9)] +
                [f"ab2pes_o_{i}" for i in range(1, 5)] + ["h2_nn", "sh_part1", "sh_part2"])
    module = f"merit_{system.lower()}_yuan_fit"
    lines = [f"module {module}", "    use merit_kinds, only: wp",
             "    use merit_neural_network, only: predict => evaluate_minmax_two_hidden_tanh_network",
             "    implicit none", "    private"]
    lines.extend(f"    public :: {name}" for name in selected)
    lines.extend(["", "    contains", ""])
    for name in selected:
        block, = [part for part in blocks if part.startswith(name+"(")]
        m, n = map(int, re.search(r"m= *(\d+),n= *(\d+)", block).groups())
        blocks_by_name = dict(re.findall(r"data[ (]*([a-z0-9]+)[^/]*/([^/]+)/", block.split("ymini=")[0]))
        tables = [blocks_by_name[key] for key in ("wi", "bbi", "wl1", "b1", "wl2", "b2", "xmin", "xmax")]
        arrays = [[literal(v) for v in re.findall(r"[-+]?\d*\.\d+e[+-]\d+", table)] for table in tables]
        low, high = [literal(v) for v in re.findall(r"y(?:min|max)i= *([-+.0-9e]+)", block)]
        size = len(arrays[-1])
        lines.extend([f"    !> @brief Evaluate the released {name} network.",
                      f"    function {name}( features ) result(value)",
                      f"        real(wp), intent(in) :: features({size})", "        real(wp) :: value"])
        shapes = [(size, m), (m,), (m, n), (n,), (n,), (1,), (size,), (size,)]
        for key, shape, values in zip(("wi","bi","wh","bh","wo","bo","xmin","xmax"), shapes, arrays):
            if len(values) != prod(shape):
                raise ValueError(f"Unexpected {name} {key} dimensions")
            dims = ",".join(map(str, shape))
            prefix = "reshape(" if len(shape) == 2 else ""
            suffix = f", [{dims}])" if prefix else ""
            lines.append(f"        real(wp), parameter :: {key}({dims}) = {prefix}[ &")
            for i in range(0, len(values), 3):
                lines.append("            " + ", ".join(values[i:i+3]) +
                             (", &" if i+3 < len(values) else "]"+suffix))
        lines.extend(["        call predict(features, xmin, xmax, wi, bi, wh, bh, wo, bo(1), &",
                      f"            {low}, {high}, value)", f"    end function {name}", ""])
    return format_source_text("\n".join(lines+[f"end module {module}", ""]))
