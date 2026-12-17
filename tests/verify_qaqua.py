"""Compare the prepared q-AQUA adapter with the released Fortran example.

Run with the extracted qAQUA_v1 directory (containing a native src/getpot.x)
and an executable compiled from qaqua.f90 plus tests/qaqua_driver.f90.
"""
import argparse
from pathlib import Path
import subprocess

import math


def verify(release, adapter):
    inputs = []
    expected = []
    energy_positions = set()
    for filename in ("dimer.xyz", "trimer.xyz", "t01_prism.xyz", "trimer.xyz"):
        cwd = release / "src"
        text = subprocess.check_output(["./getpot.x", filename], cwd=cwd, text=True)
        lines = (cwd / filename).read_text().splitlines()
        n = int(lines[0])
        rows = [row.split()[1:4] for row in lines[2:2+n]]
        waters = n//3
        order = [index for i in range(waters)
                 for index in (2*waters+i, 2*i, 2*i+1)]
        inputs.append(str(n))
        inputs.extend(" ".join(rows[index]) for index in order)
        output = text.split("Potential energy in a.u., kcal/mol")[1].splitlines()
        energy = float(output[1].split()[0])
        grad = [row.split()[1:4] for row in output[3:3+n]]
        energy_positions.add(len(expected))
        expected.append(energy)
        expected.extend(float(v)/0.5291772083 for index in order for v in grad[index])
    actual = subprocess.check_output([str(adapter.resolve())],
                                     input="\n".join(inputs)+"\n", text=True)
    values = [float(v) for v in actual.split()]
    if len(values) != len(expected):
        raise AssertionError(f"Expected {len(expected)} outputs, received {len(values)}")
    errors = [abs(v-ref) for v, ref in zip(values, expected)]
    if any(not math.isfinite(err) or err > 1.1e-8 for err in errors):
        raise AssertionError(f"q-AQUA comparison failed: maximum error {max(errors)}")
    max_energy = max(errors[i] for i in energy_positions)
    max_gradient = max(err for i, err in enumerate(errors) if i not in energy_positions)
    print(f"{len(energy_positions)} energies: {max_energy:.4g} Eh; "
          f"{len(values)-len(energy_positions)} gradients: {max_gradient:.4g} Eh/angstrom")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("release", type=Path)
    parser.add_argument("adapter", type=Path)
    args = parser.parse_args()
    verify(args.release, args.adapter)
