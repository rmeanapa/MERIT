"""Compare five dihydrates with MBX total energies, explicit three-body energies and analytic gradients."""

from tests import test_mbx_neutral_dimers


class AlkaliDihydrateTests(test_mbx_neutral_dimers.NeutralDimerTests):
    fixture_name = "mbx_alkali_dihydrates.json"
    component = "three_body_kcal_mol"
    total_atol = 5e-9
    component_atol = 5e-12
    gradient_atol = 4e-8
