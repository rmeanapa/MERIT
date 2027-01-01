"""Compare halide dihydrate total energies, explicit three-body terms and Cartesian gradients with MBX."""

from tests import test_mbx_neutral_dimers


class HalideDihydrateTests(test_mbx_neutral_dimers.NeutralDimerTests):
    fixture_name = "mbx_halide_dihydrates.json"
    component = "three_body_kcal_mol"
    total_atol = 4e-9
    component_atol = 1e-12
    gradient_atol = 3e-8
