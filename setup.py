from setuptools import setup, find_packages
from pathlib import Path

# see https://packaging.python.org/guides/single-sourcing-package-version/
version_dict = {}
with open(Path(__file__).parents[0] / "src/_version.py") as fp:
    exec(fp.read(), version_dict)
version = version_dict["__version__"]
del version_dict

setup(
    name="merit",
    version=version,
    author=(
        "Yinan Shu, Zoltan Varga, Dayou Zhang, Donald G. Truhlar, "
        "Ruben Meana-Paneda"
    ),
    description=(
        "MERIT: a self-contained Python and modern Fortran library of "
        "potential energy surfaces and diabatic potential energy matrices"
    ),
    long_description=(Path(__file__).parent / "README.md").read_text(),
    long_description_content_type="text/markdown",
    url="https://github.com/rmeanapa/merit",
    project_urls={
        "Documentation": "https://github.com/rmeanapa/merit#readme",
        "Source": "https://github.com/rmeanapa/merit",
        "Submit a PES": (
            "https://github.com/rmeanapa/merit/issues/new"
            "?template=new-pes.yml"
        ),
        "Issues": "https://github.com/rmeanapa/merit/issues",
    },
    license=(
        "GPL-3.0-or-later for original project contributions covered by the "
        "GPL grant. Inherited code, surfaces and data retain their applicable "
        "terms. See NOTICE and the accompanying license files."
    ),
    python_requires=">=3.8",
    package_dir={"merit": "src"},
    packages=["merit"] + ["merit." + name for name in find_packages(where="src")],
    package_data={
        "merit": ["*/*.f90", "*/*.license", "core/*.json"],
    },
    exclude_package_data={
        "merit": [
            "C3H7NO/merit_c3h7no_nma_deltapip_2021_fit.f90",
            "C2H6O/merit_c2h6o_ethanol_deltapip_2022_fit.f90",
            "H2O2/merit_h2o2_apty_2016_fit.f90",
            "LiH2p/merit_lih2p_1_1ap_2023_fit.f90",
            "LiH2p/merit_lih2p_2_1ap_2023_fit.f90",
            "LiH2p/merit_lih2p_1_1app_2023_fit.f90",
            "LiH2p/merit_lih2p_1_3ap_2023_fit.f90",
            "LiH2p/merit_lih2p_2_3ap_2023_fit.f90",
            "LiH2p/merit_lih2p_1_3app_2023_fit.f90",
            "AsH3/merit_ash3_avqz_dk_2019_fit.f90",
            "AsH3/merit_ash3_vqz_pp_f12_2019_fit.f90",
            "AsH3/merit_ash3_cyt18_2019_fit.f90",
            "PH3/merit_ph3_salty_2015_fit.f90",
            "core/merit_xy3_morbid_basis.f90",
            "NH3/merit_nh3_byte_2011_fit.f90",
            "NH3/merit_nh3_coyute_2019_fit.f90",
            "H3Op/merit_h3op_exel_2020_fit.f90",
            "HC2O4m/merit_hc2o4m_pip_2026_fit.f90",
            "CH5p/merit_ch5p_qu_pip_2024_fit.f90",
            "N2Op/merit_n2op_quartet_fit.f90",
            "CNH/merit_cnh_makhnev_parameters.f90",
            "LiFH/merit_lifh_ap_parameters.f90",
            "FHFm/merit_fhfm_cm_fit.f90",
            "Na2Rb2/merit_na2rb2_liu_fit.f90",
            "HeH2p/merit_heh2p_adt_grid.f90",
            "ClH2/merit_clh2_abc_parameters.f90",
            "FH2/merit_fh2_abc_parameters.f90",
            "FNH3/merit_fnh3_finn_parameters.f90",
        ],
    },
    install_requires=[
        'numpy',
    ],
    entry_points={
        "console_scripts": [
            "merit-provider=merit.core.python.provider_cli:main",
            "merit-socket-client=merit.core.python.socket_client_cli:main",
        ],
    },
    zip_safe=False,
)
