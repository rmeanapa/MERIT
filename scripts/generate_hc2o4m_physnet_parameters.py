#!/usr/bin/env python3
"""Convert the pinned hydrogen-oxalate PhysNet checkpoint into Fortran source.

This is an offline maintainer tool. Builds and evaluators use only its generated
Fortran modules and never import TensorFlow or open checkpoint files.
"""

import argparse
import hashlib
from pathlib import Path


SOURCE_REVISION = "2f954881fee7d07226e509f22fee8d6bcfdf9bac"
ATOMIC_NUMBERS = (1, 6, 8)


class ParameterWriter:
    """Split large tensors into standard-conforming constant declarations."""

    def __init__(self):
        self.declarations = []

    def add(self, name, values, transpose=False):
        """Add a named immutable array with at most 192 values per constructor."""
        import numpy as np

        array = np.asarray(values, dtype=np.float64)
        if transpose:
            array = array.T
        flat = array.ravel(order="F")
        chunks = []
        for chunk_number, start in enumerate(range(0, len(flat), 192)):
            chunk = flat[start:start+192]
            chunk_name = "{}_piece_{}".format(name, chunk_number)
            rows = []
            for index in range(0, len(chunk), 3):
                rows.append("        " + ", ".join("{:.17e}_wp".format(value) for value in chunk[index:index+3]) +
                            (", &" if index+3 < len(chunk) else " &"))
            self.declarations.append("    real(wp), parameter :: {}({}) = [ &\n{}\n    ]".format(
                chunk_name, len(chunk), "\n".join(rows)))
            chunks.append(chunk_name)
        shape = ",".join(map(str, array.shape))
        references = ", &\n        ".join(chunks)
        self.declarations.append("    real(wp), parameter :: {}({}) = reshape([ &\n        {} &\n    ], [{}])".format(
            name, shape, references, shape))
        return name


def residual(reader, prefix, writer, name):
    """Construct one released preactivation residual layer."""
    parts = [writer.add(name+"_dw", reader.get_tensor(prefix+"/dense/W:0"), transpose=True),
             writer.add(name+"_db", reader.get_tensor(prefix+"/dense/b:0")),
             writer.add(name+"_rw", reader.get_tensor(prefix+"/residual/W:0"), transpose=True),
             writer.add(name+"_rb", reader.get_tensor(prefix+"/residual/b:0"))]
    return "physnet_residual_t( &\n        " + ", &\n        ".join(parts) + ")"


def block_source(reader, block_number, digest):
    """Render one immutable PhysNet interaction and output block."""
    base = "interaction_block{}/".format(block_number)
    inter = base+"interaction_layer/"
    output = "output_block{}/".format(block_number)
    writer = ParameterWriter()
    matrix = lambda name, path: writer.add(name, reader.get_tensor(path+":0"), transpose=True)
    vector = lambda name, path: writer.add(name, reader.get_tensor(path+":0"))
    components = [
        matrix("radial_weight", inter+"k2f/W"),
        matrix("central_weight", inter+"dense_i/W"), vector("central_bias", inter+"dense_i/b"),
        matrix("neighbor_weight", inter+"dense_j/W"), vector("neighbor_bias", inter+"dense_j/b"),
        "["+", &\n        ".join(residual(reader, inter+"residual_layer{}".format(i), writer,
                                   "interaction_{}".format(i))
                              for i in range(3))+"]",
        matrix("update_weight", inter+"dense/W"), vector("update_bias", inter+"dense/b"),
        vector("gate", inter+"u"),
        "["+", &\n        ".join(residual(reader, base+"residual_layer{}".format(i), writer,
                                   "atomic_{}".format(i))
                              for i in range(2))+"]",
        residual(reader, output+"residual_layer0", writer, "output_residual"),
        matrix("output_weight", output+"dense_layer/W"),
    ]
    name = "merit_hc2o4m_physnet_block_{}".format(block_number)
    return ("!> @brief Hold hydrogen-oxalate PhysNet block {} from checkpoint {}.\n".format(block_number, digest) +
            "module " + name + "\n" +
            "    use merit_kinds, only: wp\n" +
            "    use merit_physnet, only: physnet_block_t, physnet_residual_t\n" +
            "    implicit none\n    private\n    public :: block\n" +
            "\n".join(writer.declarations) + "\n" +
            "    type(physnet_block_t), parameter :: block = physnet_block_t( &\n        " +
            ", &\n        ".join(components) + ")\n" +
            "end module " + name + "\n")


def base_source(reader, digest):
    """Render released element embeddings, scales and radial basis constants."""
    import numpy as np

    selected = np.array(ATOMIC_NUMBERS)
    embedding = reader.get_tensor("embeddings:0")[selected]
    writer = ParameterWriter()
    writer.add("embeddings", embedding, transpose=True)
    writer.add("energy_scale", reader.get_tensor("Escale:0")[selected])
    writer.add("energy_shift", reader.get_tensor("Eshift:0")[selected])
    writer.add("charge_scale", reader.get_tensor("Qscale:0")[selected])
    writer.add("charge_shift", reader.get_tensor("Qshift:0")[selected])
    writer.add("radial_centers", np.logaddexp(0, reader.get_tensor("rbf_layer/centers:0")))
    writer.add("radial_widths", np.logaddexp(0, reader.get_tensor("rbf_layer/widths:0")))
    lines = ["!> @brief Hold hydrogen-oxalate PhysNet embeddings and radial basis.",
             "! Source checkpoint SHA-256: {}".format(digest),
             "module merit_hc2o4m_physnet_base", "    use merit_kinds, only: wp", "    implicit none",
             "    private", "    public :: embeddings, energy_scale, energy_shift, charge_scale, charge_shift",
             "    public :: radial_centers, radial_widths"]
    lines.extend(writer.declarations)
    lines.append("end module merit_hc2o4m_physnet_base")
    return "\n".join(lines)+"\n"


def dispersion_source(tables_dir, digest):
    """Keep only H, C and O rows of the original immutable D3 tables."""
    import numpy as np

    selected = np.array(ATOMIC_NUMBERS)
    c6ab = np.load(tables_dir / "c6ab.npy")[np.ix_(selected, selected)]
    rcov = np.load(tables_dir / "rcov.npy")[selected]
    r2r4 = np.load(tables_dir / "r2r4.npy")[selected]
    writer = ParameterWriter()
    writer.add("c6ab", c6ab)
    writer.add("rcov", rcov)
    writer.add("r2r4", r2r4)
    lines = ["!> @brief Hold the original H, C and O PhysNet D3 tables for {}.".format(digest),
             "module merit_hc2o4m_physnet_dispersion", "    use merit_kinds, only: wp",
             "    implicit none", "    private", "    public :: c6ab, rcov, r2r4"]
    lines.extend(writer.declarations)
    lines.append("end module merit_hc2o4m_physnet_dispersion")
    return "\n".join(lines)+"\n"


def main():
    """Read a supplied release checkout and write the immutable Fortran modules."""
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("checkpoint", type=Path)
    parser.add_argument("tables", type=Path)
    parser.add_argument("destination", type=Path)
    args = parser.parse_args()
    import tensorflow as tf

    checkpoint_data = Path(str(args.checkpoint)+".data-00000-of-00001")
    digest = hashlib.sha256(checkpoint_data.read_bytes()).hexdigest()
    if digest != "959c120c13829bf1e8419a08f47d49bf92f6f4c1582d569695571176428489c6":
        raise ValueError("hydrogen-oxalate checkpoint differs from the pinned release")
    reader = tf.train.load_checkpoint(str(args.checkpoint))
    args.destination.mkdir(parents=True, exist_ok=True)
    for number in range(5):
        (args.destination / "merit_hc2o4m_physnet_block_{}.f90".format(number)).write_text(
            block_source(reader, number, digest))
    (args.destination / "merit_hc2o4m_physnet_base.f90").write_text(base_source(reader, digest))
    (args.destination / "merit_hc2o4m_physnet_dispersion.f90").write_text(
        dispersion_source(args.tables, digest))
    print("embedded_physnet_blocks: 5")


if __name__ == "__main__":
    main()
