#!/usr/bin/env python3
"""Embed the released CO2 ground-state fast RKHS sums as immutable Fortran."""

from __future__ import annotations

import argparse
import hashlib
from pathlib import Path
import struct

from generate_candidate_batch_parameters import read_fast_rkhs


def render_block(index: int, start: int, columns: tuple[float, ...], digest: str) -> str:
    """Render up to 756 lookup columns as exact binary64 hexadecimal literals."""
    module = "merit_co2_ground_lookup_block_{:02d}".format(index)
    lines = [
        "! Generated from the released CO2 ground-state RKHS fast cache.",
        "! Source SHA256: {}".format(digest),
        "!> @brief Store exact binary64 RKHS sums for CO2 ground-state lookup columns.",
        "module {}".format(module),
        "    implicit none",
        "    private",
        "    public :: block_column_{:02d}".format(index),
        "",
        "    contains",
        "",
        "    !> @brief Return one encoded column of 96 immutable binary64 sums.",
        "    pure subroutine block_column_{:02d}( column, encoded )".format(index),
        "        integer, intent(in) :: column",
        "        character(1536), intent(out) :: encoded",
        "        select case( column )",
    ]
    count = len(columns)//96
    for local in range(count):
        values = columns[96*local:96*(local+1)]
        encoded = "".join(struct.pack(">d", value).hex().upper() for value in values)
        lines.append("        case( {} )".format(start+local))
        for part in range(0, len(encoded), 96):
            suffix = " // &" if part+96 < len(encoded) else ""
            prefix = "            encoded = " if part == 0 else "                & "
            lines.append(prefix+"'"+encoded[part:part+96]+"'"+suffix)
    lines.extend([
        "        case default",
        "            encoded = repeat('0', 1536)",
        "        end select",
        "    end subroutine block_column_{:02d}".format(index),
        "end module {}".format(module),
        "",
    ])
    return "\n".join(lines)


def render_lookup(block_count: int, columns_per_block: int) -> str:
    """Dispatch and decode one fast-cache column without external file reads."""
    lines = [
        "!> @brief Decode immutable CO2 ground-state RKHS fast-cache columns.",
        "module merit_co2_ground_lookup",
        "    use, intrinsic :: iso_fortran_env, only: int64",
        "    use merit_kinds, only: wp",
    ]
    for index in range(1, block_count+1):
        lines.append("    use merit_co2_ground_lookup_block_{:02d}, only: block_column_{:02d}".format(index, index))
    lines.extend([
        "    implicit none",
        "    private",
        "    public :: lookup_column",
        "",
        "    contains",
        "",
        "    !> @brief Decode all 96 binary64 sums for one fast RKHS lookup column.",
        "    pure subroutine lookup_column( column, sums )",
        "        integer, intent(in) :: column",
        "        real(wp), intent(out) :: sums(96)",
        "        character(1536) :: encoded",
        "        character(*), parameter :: hexadecimal = '0123456789ABCDEF'",
        "        integer :: digit, position, value_index",
        "        integer(int64) :: bits",
        "        select case( column )",
    ])
    for index in range(1, block_count+1):
        stop = index*columns_per_block
        lines.extend([
            "        case( {}:{} )".format((index-1)*columns_per_block+1, stop),
            "            call block_column_{:02d}(column, encoded)".format(index),
        ])
    lines.extend([
        "        case default",
        "            sums = 0.0_wp",
        "            return",
        "        end select",
        "        do value_index=1, 96",
        "            bits = 0_int64",
        "            do digit=1, 16",
        "                position = 16*(value_index-1)+digit",
        "                bits = ior(shiftl(bits, 4), int(index(hexadecimal, encoded(position:position))-1, int64))",
        "            enddo",
        "            sums(value_index) = transfer(bits, 0.0_wp)",
        "        enddo",
        "    end subroutine lookup_column",
        "end module merit_co2_ground_lookup",
        "",
    ])
    return "\n".join(lines)


def main() -> None:
    """Generate block modules and an accessor from one pinned release cache."""
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("kernel", type=Path)
    parser.add_argument("destination", type=Path)
    args = parser.parse_args()
    grids, sums = read_fast_rkhs(args.kernel)
    if tuple(map(len, grids)) != (15, 26, 20):
        raise ValueError("unexpected CO2 ground-state RKHS grid")
    digest = hashlib.sha256(args.kernel.read_bytes()).hexdigest()
    columns_per_block = 756
    block_size = columns_per_block*96
    count = (len(sums)+block_size-1)//block_size
    for index in range(count):
        content = render_block(index+1, index*columns_per_block+1,
                               sums[index*block_size:(index+1)*block_size], digest)
        (args.destination/"merit_co2_ground_lookup_block_{:02d}.f90".format(index+1)).write_text(content)
    (args.destination/"merit_co2_ground_lookup.f90").write_text(render_lookup(count, columns_per_block))
    print("embedded_lookup_columns: {}".format(len(sums)//96))


if __name__ == "__main__":
    main()
