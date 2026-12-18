# MERIT 

## Molecular Energy-surface Repository, Interface and Toolkit — Molecular energy surfaces, ready for simulations

[![All PES numerical regression](https://github.com/rmeanapa/merit/actions/workflows/all-pes-numerical-regression.yml/badge.svg?branch=main)](https://github.com/rmeanapa/merit/actions/workflows/all-pes-numerical-regression.yml?query=branch%3Amain)
[![Latest release](https://img.shields.io/github/v/release/rmeanapa/merit?display_name=tag)](https://github.com/rmeanapa/merit/releases/latest)
[![Library license: GPLv3 or later](https://img.shields.io/badge/library%20license-GPLv3%2B-blue)](NOTICE)
[![Submit a PES](https://img.shields.io/badge/Submit-a%20new%20PES-00a6a6)](https://github.com/rmeanapa/merit/issues/new?template=new-pes.yml)

MERIT is A self-contained Python and modern Fortran library of validated potential-energy surfaces and diabatic potential-energy matrices

MERIT provides callable analytic potential energy surfaces (PESs),
multistate surface sets, diabatic potential energy matrices, gradients, and
couplings for molecular simulations. Python calls use Cartesian coordinates
in angstrom, energies in electronvolt, gradients in eV/angstrom, and
nonadiabatic couplings in 1/angstrom.

MERIT is the independently maintained successor to ChemPotPy, which was
created by Yinan Shu, Zoltan Varga, Dayou Zhang, and Donald G. Truhlar at the
University of Minnesota. MERIT is led by Ruben Meana-Paneda and preserves
the scientific provenance and citations of the original project and every
included surface.

MERIT uses its own `merit` Python package, command names, Fortran
module namespace, and versioned wire identity. It does not install aliases for
the former project namespace. The clean-break naming contract is documented in
[the MERIT project identity](docs/PROJECT_IDENTITY.md); modernization
history and developer-facing design remain in
[docs/MODERNIZATION.md](docs/MODERNIZATION.md).

## Licensing

MERIT’s original contributions are available under the **GNU GPL version 3
or later**. The inherited library code retains its Apache 2.0 notices.
Individual surfaces, fitted parameters and reference data retain their own
terms. For example, the `CS2_Ames1_2024` fit parameters carry a
noncommercial restriction. Standalone Fortran exports carry the recorded
notices for the selected sources. See the [CS₂ parameter deposit](https://doi.org/10.5281/zenodo.14957138),
[licensing and attribution notice](NOTICE), and [full project license](LICENSE).

## Supported systems

This compact index shows the chemical systems available in the library. The complete surface-level catalog appears at the end of this README.

<!-- BEGIN GENERATED SYSTEM CATALOG -->

**191 supported systems · 579 callable surfaces.** Each row shows a system composition and its surface count; exact Python keys and surface names are listed in the detailed catalog below.

<details>
<summary><strong>A–B</strong> — 14 systems</summary>

<table>
<thead>
<tr><th>System composition</th><th>Surfaces</th></tr>
</thead>
<tbody>
<tr><td>AgAuH<sup>−</sup></td><td align="center">1</td></tr>
<tr><td>ALC</td><td align="center">12</td></tr>
<tr><td>Al<sub>m</sub>H<sub>n</sub></td><td align="center">2</td></tr>
<tr><td>Al<sub>n</sub></td><td align="center">59</td></tr>
<tr><td>Ar<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>Ar<sub>2</sub>H<sup>+</sup></td><td align="center">1</td></tr>
<tr><td>ArH<sub>2</sub><sup>+</sup></td><td align="center">1</td></tr>
<tr><td>ArN<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>ArNO</td><td align="center">2</td></tr>
<tr><td>AsH<sub>3</sub></td><td align="center">3</td></tr>
<tr><td>BeH<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>BrH<sub>2</sub></td><td align="center">7</td></tr>
<tr><td>BrHCl</td><td align="center">4</td></tr>
<tr><td>BrNH<sub>3</sub></td><td align="center">1</td></tr>
</tbody>
</table>

</details>

<details>
<summary><strong>C</strong> — 60 systems</summary>

<table>
<thead>
<tr><th>System composition</th><th>Surfaces</th></tr>
</thead>
<tbody>
<tr><td>C<sub>2</sub>H<sub>2</sub>N<sub>2</sub>O</td><td align="center">1</td></tr>
<tr><td>C<sub>2</sub>H<sub>2</sub>O</td><td align="center">3</td></tr>
<tr><td>C<sub>2</sub>H<sub>4</sub>O<sub>4</sub></td><td align="center">1</td></tr>
<tr><td>C<sub>2</sub>H<sub>6</sub>Cl</td><td align="center">1</td></tr>
<tr><td>C<sub>2</sub>H<sub>6</sub>F</td><td align="center">1</td></tr>
<tr><td>C<sub>2</sub>H<sub>6</sub>H</td><td align="center">1</td></tr>
<tr><td>C<sub>2</sub>H<sub>6</sub>O</td><td align="center">2</td></tr>
<tr><td>C<sub>2</sub>H<sub>6</sub>OH</td><td align="center">1</td></tr>
<tr><td>C<sub>2</sub>H<sub>7</sub></td><td align="center">1</td></tr>
<tr><td>C<sub>2</sub>N</td><td align="center">2</td></tr>
<tr><td>C<sub>2</sub>O<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>C<sub>2</sub>OHe</td><td align="center">1</td></tr>
<tr><td>C<sub>3</sub></td><td align="center">5</td></tr>
<tr><td>C<sub>3</sub>H</td><td align="center">1</td></tr>
<tr><td>C<sub>3</sub>H<sub>4</sub>O<sub>2</sub> (malonaldehyde)</td><td align="center">1</td></tr>
<tr><td>C<sub>3</sub>H<sub>7</sub>NO</td><td align="center">2</td></tr>
<tr><td>C<sub>4</sub></td><td align="center">1</td></tr>
<tr><td>C<sub>4</sub>H<sub>4</sub>N<sub>2</sub>O<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>C<sub>5</sub>H<sub>8</sub>N<sup>+</sup> (PSB3)</td><td align="center">1</td></tr>
<tr><td>C<sub>6</sub>H<sub>5</sub>SH</td><td align="center">2</td></tr>
<tr><td>C<sub>6</sub>H<sub>6</sub>O</td><td align="center">4</td></tr>
<tr><td>C<sub>7</sub>H<sub>8</sub>S</td><td align="center">16</td></tr>
<tr><td>CH<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>CH<sub>2</sub><sup>+</sup></td><td align="center">1</td></tr>
<tr><td>CH<sub>2</sub>BrCl</td><td align="center">2</td></tr>
<tr><td>CH<sub>2</sub>O</td><td align="center">2</td></tr>
<tr><td>CH<sub>2</sub>O<sub>2</sub></td><td align="center">3</td></tr>
<tr><td>CH<sub>2</sub>OH</td><td align="center">4</td></tr>
<tr><td>CH<sub>3</sub></td><td align="center">1</td></tr>
<tr><td>CH<sub>3</sub>Cl<sub>2</sub><sup>−</sup></td><td align="center">1</td></tr>
<tr><td>CH<sub>3</sub>CN</td><td align="center">1</td></tr>
<tr><td>CH<sub>3</sub>NH<sub>2</sub></td><td align="center">2</td></tr>
<tr><td>CH<sub>3</sub>OH</td><td align="center">1</td></tr>
<tr><td>CH<sub>4</sub></td><td align="center">2</td></tr>
<tr><td>CH<sub>4</sub>Br</td><td align="center">1</td></tr>
<tr><td>CH<sub>4</sub>Cl</td><td align="center">2</td></tr>
<tr><td>CH<sub>4</sub>CN</td><td align="center">1</td></tr>
<tr><td>CH<sub>4</sub>F</td><td align="center">3</td></tr>
<tr><td>CH<sub>4</sub>Ni</td><td align="center">1</td></tr>
<tr><td>CH<sub>4</sub>O</td><td align="center">4</td></tr>
<tr><td>CH<sub>4</sub>OCl</td><td align="center">2</td></tr>
<tr><td>CH<sub>4</sub>OF</td><td align="center">1</td></tr>
<tr><td>CH<sub>4</sub>OH</td><td align="center">2</td></tr>
<tr><td>CH<sub>4</sub>·(H<sub>2</sub>O)<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>CH<sub>5</sub></td><td align="center">5</td></tr>
<tr><td>CH<sub>5</sub><sup>+</sup></td><td align="center">2</td></tr>
<tr><td>CH<sub>5</sub>O</td><td align="center">1</td></tr>
<tr><td>CH<sub>5</sub>O<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>Cl<sub>2</sub>H</td><td align="center">4</td></tr>
<tr><td>ClH<sub>2</sub></td><td align="center">16</td></tr>
<tr><td>ClH<sub>2</sub><sup>+</sup></td><td align="center">3</td></tr>
<tr><td>ClH<sub>2</sub>O</td><td align="center">1</td></tr>
<tr><td>ClH<sub>4</sub>N</td><td align="center">1</td></tr>
<tr><td>ClH<sub>6</sub>NO</td><td align="center">1</td></tr>
<tr><td>ClNH<sub>3</sub></td><td align="center">1</td></tr>
<tr><td>CNH</td><td align="center">3</td></tr>
<tr><td>CNO</td><td align="center">3</td></tr>
<tr><td>CO<sub>2</sub></td><td align="center">5</td></tr>
<tr><td>CO<sub>2</sub>CO</td><td align="center">1</td></tr>
<tr><td>CS<sub>2</sub></td><td align="center">1</td></tr>
</tbody>
</table>

</details>

<details>
<summary><strong>D–G</strong> — 9 systems</summary>

<table>
<thead>
<tr><th>System composition</th><th>Surfaces</th></tr>
</thead>
<tbody>
<tr><td>D<sub>2</sub>CO–H<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>F<sub>2</sub>H</td><td align="center">2</td></tr>
<tr><td>F<sub>2</sub>H<sub>2</sub></td><td align="center">3</td></tr>
<tr><td>FH<sub>2</sub></td><td align="center">26</td></tr>
<tr><td>FH<sub>2</sub>O</td><td align="center">2</td></tr>
<tr><td>FHF<sup>−</sup></td><td align="center">1</td></tr>
<tr><td>FNH<sub>3</sub></td><td align="center">1</td></tr>
<tr><td>GeH<sub>4</sub>OH</td><td align="center">1</td></tr>
<tr><td>GeH<sub>5</sub></td><td align="center">1</td></tr>
</tbody>
</table>

</details>

<details>
<summary><strong>H</strong> — 55 systems</summary>

<table>
<thead>
<tr><th>System composition</th><th>Surfaces</th></tr>
</thead>
<tbody>
<tr><td>H<sub>2</sub>BN</td><td align="center">1</td></tr>
<tr><td>H<sub>2</sub>CO</td><td align="center">1</td></tr>
<tr><td>H<sub>2</sub>Ni</td><td align="center">1</td></tr>
<tr><td>H<sub>2</sub>NSi</td><td align="center">1</td></tr>
<tr><td>H<sub>2</sub>O</td><td align="center">6</td></tr>
<tr><td>(H<sub>2</sub>O)<sub>n</sub></td><td align="center">2</td></tr>
<tr><td>H<sub>2</sub>O<sub>2</sub></td><td align="center">2</td></tr>
<tr><td>H<sub>2</sub>OBr</td><td align="center">1</td></tr>
<tr><td>H<sub>2</sub>S</td><td align="center">2</td></tr>
<tr><td>H<sub>2</sub>S<sup>+</sup></td><td align="center">1</td></tr>
<tr><td>H<sub>2</sub>SiN</td><td align="center">1</td></tr>
<tr><td>H<sub>2</sub>·(H<sub>2</sub>O)<sub>20</sub></td><td align="center">1</td></tr>
<tr><td>H<sub>3</sub></td><td align="center">11</td></tr>
<tr><td>H<sub>3</sub><sup>+</sup></td><td align="center">4</td></tr>
<tr><td>H<sub>3</sub>Cl</td><td align="center">1</td></tr>
<tr><td>H<sub>3</sub>ClO</td><td align="center">2</td></tr>
<tr><td>H<sub>3</sub>CO<sup>+</sup></td><td align="center">1</td></tr>
<tr><td>H<sub>3</sub>FO</td><td align="center">1</td></tr>
<tr><td>H<sub>3</sub>O<sup>+</sup></td><td align="center">1</td></tr>
<tr><td>H<sub>3</sub>O<sub>2</sub><sup>−</sup></td><td align="center">1</td></tr>
<tr><td>H<sub>3</sub>S</td><td align="center">1</td></tr>
<tr><td>H<sub>3</sub><sup>−</sup></td><td align="center">1</td></tr>
<tr><td>H<sub>4</sub></td><td align="center">2</td></tr>
<tr><td>H<sub>4</sub>O</td><td align="center">1</td></tr>
<tr><td>H<sub>4</sub>O<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>H<sub>4</sub>S<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>H<sub>4</sub>SiCl</td><td align="center">1</td></tr>
<tr><td>H<sub>5</sub>O<sub>2</sub><sup>+</sup></td><td align="center">3</td></tr>
<tr><td>H<sub>6</sub></td><td align="center">1</td></tr>
<tr><td>H<sub>7</sub><sup>+</sup></td><td align="center">1</td></tr>
<tr><td>H<sub>8</sub></td><td align="center">1</td></tr>
<tr><td>HBr</td><td align="center">1</td></tr>
<tr><td>HC<sub>2</sub>O<sub>4</sub><sup>−</sup></td><td align="center">1</td></tr>
<tr><td>HClOH</td><td align="center">1</td></tr>
<tr><td>HCO</td><td align="center">1</td></tr>
<tr><td>HDCO–H<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>He<sub>4</sub></td><td align="center">1</td></tr>
<tr><td>HeBeO</td><td align="center">1</td></tr>
<tr><td>HeCH</td><td align="center">1</td></tr>
<tr><td>HeCO</td><td align="center">1</td></tr>
<tr><td>HeCO<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>HeCrH</td><td align="center">2</td></tr>
<tr><td>HeH<sub>2</sub><sup>+</sup></td><td align="center">7</td></tr>
<tr><td>HeH<sub>2</sub>O</td><td align="center">1</td></tr>
<tr><td>HeNO</td><td align="center">1</td></tr>
<tr><td>HN<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>HNi</td><td align="center">3</td></tr>
<tr><td>HNNH<sup>+</sup></td><td align="center">1</td></tr>
<tr><td>HNO<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>HO<sub>3</sub></td><td align="center">1</td></tr>
<tr><td>HOBr</td><td align="center">1</td></tr>
<tr><td>HOCO·Ar</td><td align="center">1</td></tr>
<tr><td>HOO</td><td align="center">3</td></tr>
<tr><td>HOPO</td><td align="center">1</td></tr>
<tr><td>HX<sub>2</sub></td><td align="center">6</td></tr>
</tbody>
</table>

</details>

<details>
<summary><strong>I–M</strong> — 11 systems</summary>

<table>
<thead>
<tr><th>System composition</th><th>Surfaces</th></tr>
</thead>
<tbody>
<tr><td>I<sub>2</sub>H</td><td align="center">3</td></tr>
<tr><td>IH<sub>2</sub></td><td align="center">5</td></tr>
<tr><td>K<sub>2</sub>Rb<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>KrNO</td><td align="center">1</td></tr>
<tr><td>Li<sub>2</sub>H</td><td align="center">1</td></tr>
<tr><td>LiFH</td><td align="center">7</td></tr>
<tr><td>LiH<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>LiH<sub>2</sub><sup>+</sup></td><td align="center">8</td></tr>
<tr><td>LiOH</td><td align="center">1</td></tr>
<tr><td>MCH</td><td align="center">10</td></tr>
<tr><td>MXH</td><td align="center">6</td></tr>
</tbody>
</table>

</details>

<details>
<summary><strong>N</strong> — 22 systems</summary>

<table>
<thead>
<tr><th>System composition</th><th>Surfaces</th></tr>
</thead>
<tbody>
<tr><td>N<sub>2</sub>HOC<sup>+</sup></td><td align="center">1</td></tr>
<tr><td>N<sub>2</sub>O</td><td align="center">17</td></tr>
<tr><td>N<sub>2</sub>O<sup>+</sup></td><td align="center">1</td></tr>
<tr><td>N<sub>2</sub>O<sub>2</sub></td><td align="center">2</td></tr>
<tr><td>N<sub>3</sub></td><td align="center">3</td></tr>
<tr><td>N<sub>3</sub><sup>+</sup></td><td align="center">4</td></tr>
<tr><td>N<sub>4</sub></td><td align="center">6</td></tr>
<tr><td>Na<sub>2</sub>Rb<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>NaFH</td><td align="center">6</td></tr>
<tr><td>NaH<sub>2</sub></td><td align="center">15</td></tr>
<tr><td>NaH<sub>2</sub><sup>+</sup></td><td align="center">1</td></tr>
<tr><td>nAlkane</td><td align="center">1</td></tr>
<tr><td>NeH<sub>2</sub><sup>+</sup></td><td align="center">1</td></tr>
<tr><td>NeNO</td><td align="center">2</td></tr>
<tr><td>NH<sub>3</sub></td><td align="center">11</td></tr>
<tr><td>NH<sub>3</sub>CN</td><td align="center">1</td></tr>
<tr><td>NH<sub>3</sub>OH</td><td align="center">1</td></tr>
<tr><td>NH<sub>4</sub></td><td align="center">2</td></tr>
<tr><td>NH<sub>4</sub><sup>−</sup></td><td align="center">1</td></tr>
<tr><td>NO<sub>2</sub></td><td align="center">9</td></tr>
<tr><td>NO<sub>3</sub></td><td align="center">1</td></tr>
<tr><td>NOH<sub>2</sub><sup>+</sup></td><td align="center">1</td></tr>
</tbody>
</table>

</details>

<details>
<summary><strong>O–Z</strong> — 20 systems</summary>

<table>
<thead>
<tr><th>System composition</th><th>Surfaces</th></tr>
</thead>
<tbody>
<tr><td>O<sub>2</sub>H</td><td align="center">1</td></tr>
<tr><td>O<sub>2</sub>H<sub>3</sub></td><td align="center">1</td></tr>
<tr><td>O<sub>3</sub></td><td align="center">36</td></tr>
<tr><td>O<sub>4</sub></td><td align="center">7</td></tr>
<tr><td>OCS</td><td align="center">1</td></tr>
<tr><td>OH<sub>2</sub></td><td align="center">9</td></tr>
<tr><td>OH<sub>3</sub></td><td align="center">6</td></tr>
<tr><td>OHCl</td><td align="center">1</td></tr>
<tr><td>PH<sub>3</sub></td><td align="center">1</td></tr>
<tr><td>PO<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>Rb<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>Rb<sub>3</sub></td><td align="center">1</td></tr>
<tr><td>SiC<sub>2</sub></td><td align="center">1</td></tr>
<tr><td>SiH<sub>2</sub><sup>+</sup></td><td align="center">1</td></tr>
<tr><td>SiH<sub>4</sub></td><td align="center">1</td></tr>
<tr><td>SiH<sub>4</sub>Cl</td><td align="center">1</td></tr>
<tr><td>SiH<sub>5</sub></td><td align="center">2</td></tr>
<tr><td>SiOH</td><td align="center">2</td></tr>
<tr><td>SO<sub>2</sub></td><td align="center">3</td></tr>
<tr><td>YRH</td><td align="center">2</td></tr>
</tbody>
</table>

</details>

<!-- END GENERATED SYSTEM CATALOG -->

## Installation

The recommended installation builds the modern Fortran extensions in a
dedicated conda environment:

```bash
git clone https://github.com/rmeanapa/merit.git merit
cd merit
conda env create --file environment.yml
conda activate merit
python -m pip install -e .
python scripts/prepare_reactive_pes.py --download
make build
```

The preparation step downloads the authors’ releases for models with separately distributed parameters, checks their SHA-256 digests, and generates Fortran parameters that the build embeds in the evaluators. All models run offline after compilation. A shared download cache can be reused with `--download-directory DIR`. See the [import record](docs/PES_IMPORTS.md) for sources, derivative conventions, and regression tests.

The package includes its numerical support code and does not require external
MKL, LAPACK, or BLAS libraries. A Fortran compiler is required when building
the extensions from source. Builds and test modules use the available logical
CPUs by default. Set `JOBS=4` or another explicit limit when sharing a machine:

```bash
make build JOBS=4
make test TEST_JOBS=4 COMPILER_TEST_JOBS=1
```

`make check-conda` launches the extension build and the parallel test suite at
the same time, dividing the detected worker budget between them, then checks
the resulting binaries and imports concurrently.
The test runner reserves one worker for modules that invoke GNU Fortran. This
keeps source-only tests parallel without stacking several internally parallel
PES compilations on the same machine. Increase `COMPILER_TEST_JOBS` only when
the available memory can support the additional compiler processes.
The GitHub workflow follows the same model on independent Linux and macOS
runners: unit-test modules execute in parallel while the catalog-wide PES
compilation and numerical regression jobs run alongside them.

To explore the installed catalog:

```python
import merit

merit.system()          # list chemical systems
merit.list("H3")       # list surfaces for one system
merit.detail("H3")     # show references and capabilities
```

### First calculation

```python
import merit

geometry = [
    ["H", 0.00, 0.00, 0.00],
    ["H", 0.74, 0.00, 0.00],
    ["H", 1.45, 0.20, 0.00],
]

energy = merit.p("H3", "H3_GEN_A2_2002", geometry)
energy, numerical_gradient = merit.pn(
    "H3", "H3_GEN_A2_2002", geometry
)
```

Use `pg` for a PES with an analytic gradient, `pgd` for energies, gradients,
and nonadiabatic couplings, and `u`/`ug`/`un` for diabatic matrices. The
`detail` function reports which quantities each surface provides.

### Connect molecular-simulation programs

Every catalog entry is available through one transport-neutral provider layer.
It accepts Cartesian coordinates and returns energies, gradients, and matrices
in atomic units. Surfaces without analytic gradients use the library's central
finite-difference implementation; a selected adiabatic state is obtained from
a DPEM by symmetric diagonalization and the Hellmann-Feynman gradient.

List the exact `SYSTEM/SURFACE` keys:

```bash
merit-provider list
```

Run the persistent MERIT socket service. The native wire contract uses
the `merit-pes` identity and protocol version 2:

```bash
merit-provider socket H3 H3_GEN_A2_2002 --host 127.0.0.1 --port 8021
```

The repository includes a standalone client that demonstrates the complete
socket-to-socket exchange. Start a two-state provider in the first terminal:

```bash
merit-provider socket YRH YRH_LEPS_ModelSurface \
    --host 127.0.0.1 --port 8021
```

Then send an XYZ geometry from a second terminal:

```bash
merit-socket-client YRH YRH_LEPS_ModelSurface examples/YRH.xyz \
    --host 127.0.0.1 --port 8021 --units angstrom \
    --output YRH_result.json
```

The client verifies the system, surface, and atom order advertised during the
protocol handshake. Its JSON result contains energies, gradients, a Cartesian
Hessian, and nonadiabatic couplings when the surface provides them. Energies
and derivatives are reported in atomic units. The Hessian is obtained by
central differences of gradients over the same persistent socket connection.
The equivalent source-checkout command is:

```bash
python examples/socket_pes_client.py \
    YRH YRH_LEPS_ModelSurface examples/YRH.xyz \
    --host 127.0.0.1 --port 8021 --units angstrom
```

A dependency-free Fortran client is also provided. Its reusable POSIX framing
and binary-array implementation lives in the Fortran core; the example support
file owns only command-line parsing, Hessian sampling, and reporting. It
implements the same versioned protocol directly with
`ISO_C_BINDING` and the operating system's POSIX socket interface; it does not
invoke Python on the client side. Compile it on Linux or macOS with:

```bash
mkdir -p build/socket-client
gfortran -std=f2018 -O2 -ffree-form \
    -J build/socket-client \
    src/core/merit_status.f90 \
    src/core/merit_socket_wire.f90 \
    examples/merit_socket_client_support.f90 \
    examples/merit_socket_client.f90 \
    -o build/socket-client/merit_socket_client
```

With the YRH provider still running in the other terminal, request the same
complete evaluation with:

```bash
./build/socket-client/merit_socket_client \
    YRH YRH_LEPS_ModelSurface examples/YRH.xyz \
    127.0.0.1 8021 adiabatic angstrom 1e-3
```

The positional arguments after the XYZ file are `HOST`, `PORT`,
`REPRESENTATION`, `XYZ_UNITS`, and `HESSIAN_STEP_BOHR`; they are optional and
default to `127.0.0.1`, `8021`, `auto`, `angstrom`, and `1e-3`. The standalone
Fortran client accepts a numeric IPv4 address, verifies the handshake metadata
and XYZ atom order, and prints every result with explicit indices and units.

To request the diabatic matrix, its off-diagonal couplings, gradient, and
Hessian instead, serve `YRH_LEPS_ModelSurface_DPEM` and add
`--representation diabatic` to the Python client command, or pass `diabatic`
as the sixth positional argument to the Fortran client.

Connect the same surface as an [i-PI](https://ipi-code.org/) force driver:

```bash
merit-provider ipi H3 H3_GEN_A2_2002 \
    --host 127.0.0.1 --port 31415 --state 0
```

Run it as a [MolSSI Driver Interface](https://molssi-mdi.github.io/MDI_Library/)
engine after installing the optional `pymdi` package:

```bash
merit-provider mdi H3 H3_GEN_A2_2002 --state 0 \
    --mdi-options='-name MERIT -role ENGINE -method TCP -port 8021'
```

`Aln`, `AlmHn`, and `SiOH` have variable compositions and therefore also
require `--atoms`, for example `--atoms Al,Al,Al,Al`. See the
[PES interface contract](docs/PES_CONTRACT.md#provider-transports) for the
native protocol and supported i-PI/MDI quantities.

## Generate standalone Fortran PES programs

The exporter supports two distinct standalone workflows. The first evaluates a
PES directly inside one process and contains no communication code. The second
adds the native MERIT socket protocol so a separate program can request PES
evaluations. In both cases, the generated Fortran contains the selected PES,
all fit parameters, PES-specific support, and every required core module. The
compiled program does not need an installed `merit` package or Python.

Use the unambiguous `SYSTEM/SURFACE` selector whenever a surface name is shared
by more than one system. Variable-composition systems such as `Aln`, `AlmHn`,
and `SiOH` additionally require `--atoms`, for example
`--atoms Al,Al,Al,Al`.

### Option 1: standalone PES without communication

Use this option when the PES and the calling program will be linked into the
same executable. `--with-driver` also generates a complete Fortran example
that evaluates geometries directly and reports energies, numerical gradients,
and numerical Hessians:

```bash
python scripts/export_standalone.py \
    --surface H3/H3_GEN_A2_2002 \
    --output standalone/H3_GEN_A2_2002 \
    --with-driver \
    --geometries 2
```

This produces two complete Fortran source files:

```text
standalone/H3_GEN_A2_2002/
├── H3_GEN_A2_2002_standalone.f90  # PES, parameters, and required core
└── H3_GEN_A2_2002_example.f90     # complete direct-call example program
```

Compile and run the complete example:

```bash
mkdir -p build/H3_GEN_A2_2002
gfortran -std=f2018 -O2 -ffree-form \
    -J build/H3_GEN_A2_2002 \
    standalone/H3_GEN_A2_2002/H3_GEN_A2_2002_standalone.f90 \
    standalone/H3_GEN_A2_2002/H3_GEN_A2_2002_example.f90 \
    -o build/H3_GEN_A2_2002/H3_GEN_A2_2002_example

./build/H3_GEN_A2_2002/H3_GEN_A2_2002_example
```

There is no socket, server, client, or interprocess communication in this
executable. A different Fortran application can replace the generated example
and call the exported `pes(...)` or `dpem(...)` entry point directly:

```bash
gfortran -std=f2018 -O2 -ffree-form \
    standalone/H3_GEN_A2_2002/H3_GEN_A2_2002_standalone.f90 \
    my_program.f90 \
    -o my_program
```

### Option 2: standalone PES with native socket communication

Use this option when the PES must run as an independent service. The generated
`.f90` file contains the complete PES plus its generated provider registry,
atomic-unit adapter, POSIX wire implementation, and native Fortran listener:

```bash
python scripts/export_standalone.py \
    --surface OH2/OH2_LEPS_JW1977 \
    --output standalone/OH2_LEPS_JW1977 \
    --with-socket-server
```

This produces one complete server source:

```text
standalone/OH2_LEPS_JW1977/
└── OH2_LEPS_JW1977_standalone.f90  # PES and native Fortran server
```

Compile the standalone server:

```bash
mkdir -p build/OH2-server
gfortran -std=f2018 -O2 -ffree-form \
    -J build/OH2-server \
    standalone/OH2_LEPS_JW1977/OH2_LEPS_JW1977_standalone.f90 \
    -o build/OH2-server/OH2_LEPS_JW1977_server
```

Compile the complete standalone Fortran client. It uses the same core wire
implementation as the server and does not invoke Python:

```bash
mkdir -p build/socket-client
gfortran -std=f2018 -O2 -ffree-form \
    -J build/socket-client \
    src/core/merit_status.f90 \
    src/core/merit_socket_wire.f90 \
    examples/merit_socket_client_support.f90 \
    examples/merit_socket_client.f90 \
    -o build/socket-client/merit_socket_client
```

Start the server in terminal 1:

```bash
./build/OH2-server/OH2_LEPS_JW1977_server 127.0.0.1 8021
```

Create an ordered OH2 geometry and request energies, gradients, a numerical
Hessian, and available electronic couplings from terminal 2:

```bash
mkdir -p build/OH2-client
printf '%s\n' \
    '3' \
    'OH2 example geometry in angstrom' \
    'O 0.00 0.00 0.13' \
    'H 0.93 0.11 0.39' \
    'H 1.86 0.22 0.00' \
    > build/OH2-client/OH2.xyz

./build/socket-client/merit_socket_client \
    OH2 OH2_LEPS_JW1977 build/OH2-client/OH2.xyz \
    127.0.0.1 8021 adiabatic angstrom 1e-3
```

The generated adapter converts the historical angstrom/eV interface once at
the provider boundary and publishes coordinates, energies, gradients, and
couplings in atomic units. The listener is serial because legacy PES kernels
are not assumed to be thread-safe. Python providers and clients remain
available and use the same protocol, so Python and Fortran endpoints can also
be mixed in either direction.

## Contributing a PES

You do not need to know Git, Python, or modern Fortran to contribute a surface.
The easiest route is the
[new PES submission form](https://github.com/rmeanapa/merit/issues/new?template=new-pes.yml).
Provide the original source and parameter files, the scientific reference,
the atom order and units, and any example geometries with known results. The
maintainers will review the scientific provenance, modernize the source, add
the tests, and prepare the integration pull request with you.

See [Submit a PES](docs/SUBMIT_A_PES.md) for the short submission checklist.
Contributors who prefer to implement a surface directly can follow the
developer procedure in [CONTRIBUTING.md](CONTRIBUTING.md). The helper below
creates a modern, non-overwriting PES scaffold:

```bash
python scripts/add_pes.py SYSTEM SURFACE_NAME \
    --natoms NATOMS \
    --nstates NSTATES \
    --entry-point pes \
    --functional-form "MODEL FAMILY" \
    --common-name "COMMON NAME" \
    --reference "AUTHORS, JOURNAL, YEAR"
```

Ordinary [GitHub issues](https://github.com/rmeanapa/merit/issues) remain
available for bug reports and questions.

## Citation

When using MERIT, cite the original ChemPotPy library paper and the
original publication for each selected potential energy surface:

> Y. Shu, Z. Varga, D. Zhang, and D. G. Truhlar, “ChemPotPy: A Python Library
> for Analytic Representations of Potential Energy Surfaces and Diabatic
> Potential Energy Matrices,” *J. Phys. Chem. A* **127**, 9635–9640 (2023),
> [doi:10.1021/acs.jpca.3c05899](https://doi.org/10.1021/acs.jpca.3c05899).

## Documentation

- [Project identity and namespace migration](docs/PROJECT_IDENTITY.md)
- [Modernization and validation](docs/MODERNIZATION.md)
- [PES interface contract](docs/PES_CONTRACT.md)
- [Fortran style](docs/FORTRAN_STYLE.md)
- [PES import evidence](docs/PES_IMPORTS.md)
- [Submit a PES](docs/SUBMIT_A_PES.md)
- [Contribution guide](CONTRIBUTING.md)
- [Version 3.0 release notes](docs/releases/3.0.0.md)
- [Archived version 2.0 release notes](docs/releases/2.0.0.md)
- [License](LICENSE)

## Detailed potential energy surface catalog

This table groups every callable PES and DPEM entry by chemical composition. Each row gives the exact surface name used by the Python and standalone-export interfaces.

<!-- BEGIN GENERATED PES CATALOG -->

The catalog exposes **579 callable surfaces**. Within each system, surface names containing a four-digit year are listed newest to oldest, followed by undated entries. Select a surface name to open its Fortran evaluator. The outputs column lists the capabilities advertised by the provider. Select a description with a disclosure arrow to see its citation. NAC denotes nonadiabatic coupling.

<table>
<thead>
<tr><th>System</th><th>Surface name</th><th>Description and application</th><th>States</th><th>Outputs</th></tr>
</thead>
<tbody>
<tr><td rowspan="1" valign="top"><strong>AgAuH<sup>−</sup></strong></td><td><a href="src/AgAuHm/AgAuHm_NN_2024.f90"><code>AgAuHm_NN_2024</code></a></td><td><details><summary>Neural-network potential</summary>J. Chen, AgAuH anion model release (2024)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="12" valign="top"><strong>ALC</strong></td><td><a href="src/ALC/ALC5m0_LEPS_ModelSurface.f90"><code>ALC5m0_LEPS_<br>ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>M. M. Kreevoy, D. Ostovic, D. G. Truhlar, and B. C. Garrett, &quot;Phenomenological Manifestations of Large-Curvature Tunneling In Hydride-Transfer Reactions&quot;, J. Phys. Chem. 90, 3766-3774 (1986).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ALC/ALC6m0_LEPS_ModelSurface.f90"><code>ALC6m0_LEPS_<br>ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>M. M. Kreevoy, D. Ostovic, D. G. Truhlar, and B. C. Garrett, &quot;Phenomenological Manifestations of Large-Curvature Tunneling In Hydride-Transfer Reactions&quot;, J. Phys. Chem. 90, 3766-3774 (1986).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ALC/ALC7m0_LEPS_ModelSurface.f90"><code>ALC7m0_LEPS_<br>ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>M. M. Kreevoy, D. Ostovic, D. G. Truhlar, and B. C. Garrett, &quot;Phenomenological Manifestations of Large-Curvature Tunneling In Hydride-Transfer Reactions&quot;, J. Phys. Chem. 90, 3766-3774 (1986).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ALC/ALC7m10_LEPS_ModelSurface.f90"><code>ALC7m10_LEPS_<br>ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>M. M. Kreevoy, D. Ostovic, D. G. Truhlar, and B. C. Garrett, &quot;Phenomenological Manifestations of Large-Curvature Tunneling In Hydride-Transfer Reactions&quot;, J. Phys. Chem. 90, 3766-3774 (1986).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ALC/ALC7m1_LEPS_ModelSurface.f90"><code>ALC7m1_LEPS_<br>ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>M. M. Kreevoy, D. Ostovic, D. G. Truhlar, and B. C. Garrett, &quot;Phenomenological Manifestations of Large-Curvature Tunneling In Hydride-Transfer Reactions&quot;, J. Phys. Chem. 90, 3766-3774 (1986).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ALC/ALC7m4_LEPS_ModelSurface.f90"><code>ALC7m4_LEPS_<br>ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>M. M. Kreevoy, D. Ostovic, D. G. Truhlar, and B. C. Garrett, &quot;Phenomenological Manifestations of Large-Curvature Tunneling In Hydride-Transfer Reactions&quot;, J. Phys. Chem. 90, 3766-3774 (1986).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ALC/ALC7m5_LEPS_ModelSurface.f90"><code>ALC7m5_LEPS_<br>ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>M. M. Kreevoy, D. Ostovic, D. G. Truhlar, and B. C. Garrett, &quot;Phenomenological Manifestations of Large-Curvature Tunneling In Hydride-Transfer Reactions&quot;, J. Phys. Chem. 90, 3766-3774 (1986).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ALC/ALC7m7_LEPS_ModelSurface.f90"><code>ALC7m7_LEPS_<br>ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>M. M. Kreevoy, D. Ostovic, D. G. Truhlar, and B. C. Garrett, &quot;Phenomenological Manifestations of Large-Curvature Tunneling In Hydride-Transfer Reactions&quot;, J. Phys. Chem. 90, 3766-3774 (1986).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ALC/ALC7p2_LEPS_ModelSurface.f90"><code>ALC7p2_LEPS_<br>ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>M. M. Kreevoy, D. Ostovic, D. G. Truhlar, and B. C. Garrett, &quot;Phenomenological Manifestations of Large-Curvature Tunneling In Hydride-Transfer Reactions&quot;, J. Phys. Chem. 90, 3766-3774 (1986).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ALC/ALC7p3_LEPS_ModelSurface.f90"><code>ALC7p3_LEPS_<br>ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>M. M. Kreevoy, D. Ostovic, D. G. Truhlar, and B. C. Garrett, &quot;Phenomenological Manifestations of Large-Curvature Tunneling In Hydride-Transfer Reactions&quot;, J. Phys. Chem. 90, 3766-3774 (1986).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ALC/ALC7p5_LEPS_ModelSurface.f90"><code>ALC7p5_LEPS_<br>ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>M. M. Kreevoy, D. Ostovic, D. G. Truhlar, and B. C. Garrett, &quot;Phenomenological Manifestations of Large-Curvature Tunneling In Hydride-Transfer Reactions&quot;, J. Phys. Chem. 90, 3766-3774 (1986).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ALC/ALC_LEPS_ModelSurface.f90"><code>ALC_LEPS_ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>M. M. Kreevoy, D. Ostovic, D. G. Truhlar, and B. C. Garrett, &quot;Phenomenological Manifestations of Large-Curvature Tunneling In Hydride-Transfer Reactions&quot;, J. Phys. Chem. 90, 3766-3774 (1986).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="2" valign="top"><strong>Al<sub>m</sub>H<sub>n</sub></strong></td><td><a href="src/AlmHn/AlmHn_VBO1.f90"><code>AlmHn_VBO1</code></a></td><td><details><summary>Valence-bond-order potential</summary>M. Zhao, M. A. Iron, R. Staszewski, N. E. Schultz, R. Valero, and D. G. Truhlar, &quot;Valence–Bond Order (VBO): A New Approach to Modeling Reactive Potential Energy Surfaces for Complex Systems, Materials, and Nanoparticles&quot;, J. Chem. Theory Comput. 5, 594-604 (2009).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/AlmHn/AlmHn_VBO2.f90"><code>AlmHn_VBO2</code></a></td><td><details><summary>Valence-bond-order potential</summary>M. Zhao, M. A. Iron, R. Staszewski, N. E. Schultz, R. Valero, and D. G. Truhlar, &quot;Valence–Bond Order (VBO): A New Approach to Modeling Reactive Potential Energy Surfaces for Complex Systems, Materials, and Nanoparticles&quot;, J. Chem. Theory Comput. 5, 594-604 (2009).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="59" valign="top"><strong>Al<sub>n</sub></strong></td><td><a href="src/Aln/Aln_BetH.f90"><code>Aln_BetH</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>B. Betz, and W. Husinsky, &quot;Cluster bombardment of solids: A molecular dynamics study&quot;, Nucl. Instrum. Methods B 122, 311-317 (1997).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_CleR.f90"><code>Aln_CleR</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>F. Cleri, and V. Rosato, &quot;Tight-binding potentials for transition metals and alloys&quot; Phys. Rev. B 48, 22-33 (1993).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_CoxJM.f90"><code>Aln_CoxJM</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>H. Cox, R. L. Johnston, and J. N. Murrell, &quot;Modelling of surface relaxation and melting of aluminium&quot;, Surf. Sci., 373, 67-84 (1997).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_deSPH_LJAT.f90"><code>Aln_deSPH_LJAT</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>P. de Sainte Claire, G. H. Peslherbe, and W. L. Hase, &quot;Energy Transfer Dynamics in the Collision-Induced Dissociation of Al6 and Al13 Clusters&quot;, J. Phys. Chem., 99, 8147-8161 (1995).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_deSPH_M.f90"><code>Aln_deSPH_M</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>P. de Sainte Claire, G. H. Peslherbe, and W. L. Hase, &quot;Energy Transfer Dynamics in the Collision-Induced Dissociation of Al6 and Al13 Clusters&quot;, J. Phys. Chem., 99, 8147-8161 (1995).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ER.f90"><code>Aln_ER</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ER2.f90"><code>Aln_ER2</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ER2AT.f90"><code>Aln_ER2AT</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ER2BA.f90"><code>Aln_ER2BA</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ER2CN.f90"><code>Aln_ER2CN</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ER2CoxJM.f90"><code>Aln_ER2CoxJM</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ER2EACN.f90"><code>Aln_ER2EACN</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ER2EAT.f90"><code>Aln_ER2EAT</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ER2EBA.f90"><code>Aln_ER2EBA</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ER2ECN.f90"><code>Aln_ER2ECN</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ER2ES.f90"><code>Aln_ER2ES</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ER2ESCNa.f90"><code>Aln_ER2ESCNa</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ER2ESCNm.f90"><code>Aln_ER2ESCNm</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ER2GEA.f90"><code>Aln_ER2GEA</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ER2MeiD.f90"><code>Aln_ER2MeiD</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ER2MisFMP.f90"><code>Aln_ER2MisFMP</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ER2S.f90"><code>Aln_ER2S</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ER2SCNa.f90"><code>Aln_ER2SCNa</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ER2SCNm.f90"><code>Aln_ER2SCNm</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ErkIV.f90"><code>Aln_ErkIV</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>Y. Tahtamoni, S. Erkoc, &quot;Structural Stability and Energetics of Xn (X = V, Cr, Nb; n = 3 to 7) Microclusters: Empirical Many-Body Potential Energy Funtion Calculation&quot;, Phys. Stat. Sol. (b) 161, K5-K8 (1990).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ErkV.f90"><code>Aln_ErkV</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>S. Erkoc, &quot;Empirical Potential Energy Functions Used in the Simulations of Materials Properties&quot;, Annual Reviews of Computational Physics IX, D. Stauffer, ed., World Scientific, Singapore 2001, pp. 1-103.</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_ErkVIII.f90"><code>Aln_ErkVIII</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>S. Erkoc, &quot;Empirical Potential Energy Functions Used in the Simulations of Materials Properties&quot;, Annual Reviews of Computational Physics IX, D. Stauffer, ed., World Scientific, Singapore 2001, pp. 1-103.</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_Gol.f90"><code>Aln_Gol</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>H. Gollisch, &quot;Effective binding potentials for the description of metal-metal interaction&quot;, Surface Science 166, 87-100 (1986).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_HalP.f90"><code>Aln_HalP</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>T. Halicioglu, and G.M. Pound, &quot;Calculation of Potential Energy Parameters from Crystalline State Properties&quot;, Phys. Stat. Sol. (b) 30, 619-623 (1975).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_Jac.f90"><code>Aln_Jac</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>K. W. Jacobsen, Comments Cond. Mat. Phys. 14, 129 (1988).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_MeiD.f90"><code>Aln_MeiD</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>J. Mei, and J. W. Davenport, &quot;Free-energy calculations and the melting point of Al&quot;, Phys. Rev. B 46, 21-25 (1992).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_MisFMP.f90"><code>Aln_MisFMP</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>Y. Mishin, D. Farkas, M. J. Mehl, and D. A. Papaconstantopoulos, &quot;Interatomic Potentials for Al and Ni From Experimental Data and AB Initio Calculations&quot;, Mat. Res. Soc. Symp. Proc. 583, 535, (1999).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_NP_A.f90"><code>Aln_NP_A</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_NP_Ad.f90"><code>Aln_NP_Ad</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/Aln/Aln_NP_B.f90"><code>Aln_NP_B</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_NP_Bd.f90"><code>Aln_NP_Bd</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>(1) J. Mei and J. W. Davenport, Phys. Rev. B, 46, 21, (1992).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/Aln/Aln_NP_C.f90"><code>Aln_NP_C</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_NP_D.f90"><code>Aln_NP_D</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_NP_E.f90"><code>Aln_NP_E</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_PapCEP.f90"><code>Aln_PapCEP</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>N. I. Papanicolaou, H. Chamati, G. A. Evangelakis, D. A. Papaconstantopoulos, &quot;Second-moment interatomic potential for Al, Ni and Ni–Al alloys, and molecular dynamics application&quot;, Comput. Mater. Sci. 27, 191-198 (2003).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_PapKEP.f90"><code>Aln_PapKEP</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>N. I. Papanicolaou, G. C. Kallinteris, G. A. Evangelakis, and D. A. Papaconstantopoulos, &quot;Second-moment interatomic potential for aluminum derived from total-energy calculations and molecular dynamics application&quot;, Comput. Mater. Sci. 17, 224-229 (2000).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_PeaTHT.f90"><code>Aln_PeaTHT</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>E. Pearson, T. Takai, T. Halicioglu, and W. A. Tiller, &quot;Computer modeling of Si and SiC surfaces and surface processes relevant to crystal growth from the vapor&quot;, J. Cryst. Growth 70, 33-40 (1984).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_PetW.f90"><code>Aln_PetW</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>D. G. Pettifor, and M. A. Ward, &quot;An analytic pair potential for simple metals&quot;, Solid State Commun. 49, 291-294 (1984).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_reCoxJM.f90"><code>Aln_reCoxJM</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_redeSPH_M.f90"><code>Aln_redeSPH_M</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_reErkIV.f90"><code>Aln_reErkIV</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_reErkVIII.f90"><code>Aln_reErkVIII</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_reGEA.f90"><code>Aln_reGEA</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_reGol.f90"><code>Aln_reGol</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_reHalP.f90"><code>Aln_reHalP</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_reJac.f90"><code>Aln_reJac</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_reLJAT.f90"><code>Aln_reLJAT</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_reMeiD.f90"><code>Aln_reMeiD</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_reMisFMP.f90"><code>Aln_reMisFMP</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_rePetW.f90"><code>Aln_rePetW</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_reStrM.f90"><code>Aln_reStrM</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_reSutC.f90"><code>Aln_reSutC</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. W. Jasper, P. Staszewski, G. Staszewska, N. E. Schultz, and D. G. Truhlar, &quot;Analytic Potential Energy Functions for Aluminum Clusters&quot;, J. Phys. Chem. B 108, 8996-9010 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_StrM.f90"><code>Aln_StrM</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>F. H. Streitz, and J. W. Mintmire, &quot;Electrostatic potentials for metal-oxide surfaces and interfaces&quot;, Phys. Rev. B, 50, 11996-12003 (1994).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Aln/Aln_SutC.f90"><code>Aln_SutC</code></a></td><td><details><summary>Analytic potential<br>Binding and structural energetics of aluminum clusters</summary>A. P. Sutton, and J. Chen, &quot;Long-range Finnis–Sinclair potentials&quot;, Philos. Mag. Lett. 61, 139-146 (1990).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>Ar<sub>2</sub></strong></td><td><a href="src/Ar2/Ar2_Buckingham_1938.f90"><code>Ar2_Buckingham_1938</code></a></td><td><details><summary>Analytic potential</summary>R. A. Buckingham, Proc. R. Soc. A 168, 264--283 (1938)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>Ar<sub>2</sub>H<sup>+</sup></strong></td><td><a href="src/Ar2Hp/Ar2Hp_Koner_PIP.f90"><code>Ar2Hp_Koner_PIP</code></a></td><td><details><summary>Permutationally invariant polynomial potential</summary>Debasish Koner, Ar2HplusPES</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>ArH<sub>2</sub><sup>+</sup></strong></td><td><a href="src/ArH2p/ArH2p_Konings_GPR.f90"><code>ArH2p_Konings_GPR</code></a></td><td><details><summary>Hydrogen exchange and ArH⁺ formation on the Konings Gaussian process fit</summary>M. Konings et al., doi:10.1021/acs.jpca.3c0<br>4015</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>ArN<sub>2</sub></strong></td><td><a href="src/ArN2/ArN2_Klos_2019.f90"><code>ArN2_Klos_2019</code></a></td><td><details><summary>Rare-gas--diatom analytic potential</summary>D. J. Soper et al., J. Mol. Liq. 290, 111168 (2019); DOI 10.1016/j.molliq.2019.11<br>1168</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="2" valign="top"><strong>ArNO</strong></td><td><a href="src/ArNO/ArNO_Ap_PIPNN.f90"><code>ArNO_Ap_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>H. Li, C. A. Perera, M. Besemer, J. Zuo, C. Xie, A. van der Avoird, G. C. Groenenboom, H. Guo, J. Kłos, and A. G. Suits, &quot;State-to-state scattering of highly vibrationally excited NO at broadly tunable energies&quot;, Nat. Chem. 12, 528-534 (2020).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/ArNO/ArNO_App_PIPNN.f90"><code>ArNO_App_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>H. Li, C. A. Perera, M. Besemer, J. Zuo, C. Xie, A. van der Avoird, G. C. Groenenboom, H. Guo, J. Kłos, and A. G. Suits, &quot;State-to-state scattering of highly vibrationally excited NO at broadly tunable energies&quot;, Nat. Chem. 12, 528-534 (2020).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="3" valign="top"><strong>AsH<sub>3</sub></strong></td><td><a href="src/AsH3/AsH3_AVQZ_DK_2019.f90"><code>AsH3_AVQZ_DK_2019</code></a></td><td><details><summary>Arsine umbrella inversion (AVQZ-DK ab initio fit) potential<br>Arsine umbrella inversion (AVQZ-DK)</summary>Coles et al., doi:10.1039/C8CP07110A</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/AsH3/AsH3_CYT18_2019.f90"><code>AsH3_CYT18_2019</code></a></td><td><details><summary>Arsine umbrella inversion (CYT18 spectroscopic fit) potential<br>Arsine umbrella inversion (CYT18)</summary>Coles et al., doi:10.1039/C8CP07110A</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/AsH3/AsH3_VQZ_PP_F12_2019.f90"><code>AsH3_VQZ_PP_F12_2019</code></a></td><td><details><summary>Arsine umbrella inversion (VQZ-PP-F12 ab initio fit) potential<br>Arsine umbrella inversion (VQZ-PP-F12)</summary>Coles et al., doi:10.1039/C8CP07110A</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>BeH<sub>2</sub></strong></td><td><a href="src/BeH2/BeH2_2state_NN_2025_DPEM.f90"><code>BeH2_2state_NN_2025_<br>DPEM</code></a></td><td><details><summary>Neural-network diabatic representation</summary>C. Zhao, R. Liu, W. Li, and D. He</details></td><td align="center">2</td><td>Diabatic matrix</td></tr>
<tr><td rowspan="7" valign="top"><strong>BrH<sub>2</sub></strong></td><td><a href="src/BrH2/BrH2_LEPS_LTBZ1_1995.f90"><code>BrH2_LEPS_LTBZ1_1995</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, Br + H₂ ⇌ HBr + H</summary>G. C. Lynch, D. G. Truhlar, F. B. Brown, and J.-g. Zhao, &quot;A New Potential Energy Surface for H2Br and Its Use To Calculate Branching Ratios and Kinetic Isotope Effects for the H + HBr Reaction&quot;, J. Phys. Chem. 99, 207-225 (1995).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/BrH2/BrH2_LEPS_LTBZ2_1995.f90"><code>BrH2_LEPS_LTBZ2_1995</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, Br + H₂ ⇌ HBr + H</summary>G. C. Lynch, D. G. Truhlar, F. B. Brown, and J.-g. Zhao, &quot;A New Potential Energy Surface for H2Br and Its Use To Calculate Branching Ratios and Kinetic Isotope Effects for the H + HBr Reaction&quot;, J. Phys. Chem. 99, 207-225 (1995).</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/BrH2/BrH2_LEPS_LTBZ2_1995_DPEM.f90"><code>BrH2_LEPS_LTBZ2_1995_<br>DPEM</code></a></td><td><details><summary>LEPS reactive diabatic representation<br>Hydrogen abstraction, Br + H₂ ⇌ HBr + H</summary>G. C. Lynch, D. G. Truhlar, F. B. Brown, et. al.</details></td><td align="center">2</td><td>Diabatic matrix</td></tr>
<tr><td><a href="src/BrH2/BrH2_LEPS_LTBZSO_1995.f90"><code>BrH2_LEPS_LTBZSO_1995</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, Br + H₂ ⇌ HBr + H</summary>G. C. Lynch, D. G. Truhlar, F. B. Brown, and J.-g. Zhao, &quot;A New Potential Energy Surface for H2Br and Its Use To Calculate Branching Ratios and Kinetic Isotope Effects for the H + HBr Reaction&quot;, J. Phys. Chem. 99, 207-225 (1995).</details></td><td align="center">2</td><td>Energy</td></tr>
<tr><td><a href="src/BrH2/BrH2_LEPS_LTBZSO_1995_DPEM.f90"><code>BrH2_LEPS_LTBZSO_1995_<br>DPEM</code></a></td><td><details><summary>LEPS reactive diabatic representation<br>Hydrogen abstraction, Br + H₂ ⇌ HBr + H</summary>G. C. Lynch, D. G. Truhlar, F. B. Brown, and J.-g.</details></td><td align="center">2</td><td>Diabatic matrix</td></tr>
<tr><td><a href="src/BrH2/BrH2_LEPS_C_1982.f90"><code>BrH2_LEPS_C_1982</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, Br + H₂ ⇌ HBr + H</summary>D. C. Clary, &quot;Exchange reactions of hydrogen halides with hydrogenic atoms&quot;, Chem. Phys. 71, 117-125 (1982).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/BrH2/BrH2_LEPS_W_1959.f90"><code>BrH2_LEPS_W_1959</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, Br + H₂ ⇌ HBr + H</summary>R. Weston, &quot;H3 Activated Complex and the Rate of Reaction of Hydrogen Atoms with Hydrogen Molecules&quot;, J. Chem. Phys. 31, 892-898 (1959).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="4" valign="top"><strong>BrHCl</strong></td><td><a href="src/BrHCl/BrHCl_LEPS_BLM_1983.f90"><code>BrHCl_LEPS_BLM_1983</code></a></td><td><details><summary>LEPS reactive potential</summary>V. K. Babamov, V. Lopez, and R. A. Marcus, J. Chem. Phys. 78, 5621 (1983)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/BrHCl/BrHCl_LEPS1.f90"><code>BrHCl_LEPS1</code></a></td><td><details><summary>LEPS reactive potential</summary>D. J. Douglas, J. C. Polanyi, and J. J. Sloan, &quot;Effect of reagent vibrational excitation on the rate of a substantially endothermic reaction; HCl(ν′ = 1–4) + Br → Cl + HBr&quot;, J. Chem. Phys. 59, 6679-6680 (1973). J. A. Kaye, and A. Kuppermann, &quot;Collinear quantum mechanical probabilities and rate constants for the Br + HCl(ν = 2, 3, 4) reaction using hyperspherical coordinates&quot;, Chem. Phys. Lett. 92, 574-580 (1982).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/BrHCl/BrHCl_LEPS2.f90"><code>BrHCl_LEPS2</code></a></td><td><details><summary>LEPS reactive potential</summary>D. J. Douglas, J. C. Polanyi, and J. J. Sloan, &quot;Effect of reagent vibrational excitation on the rate of a substantially endothermic reaction; HCl(ν′ = 1–4) + Br → Cl + HBr&quot;, J. Chem. Phys. 59, 6679-6680 (1973). V. K. Babamov, V. Lopez, and R. A. Marcus, &quot;Dynamics of hydrogen atom and proton transfer reactions. Nearly degenerate asymmetric case&quot; J. Chem. Phys. 78, 5621-5628 (1983).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/BrHCl/BrHCl_LEPS3.f90"><code>BrHCl_LEPS3</code></a></td><td><details><summary>LEPS reactive potential</summary>D. J. Douglas, J. C. Polanyi, and J. J. Sloan, &quot;Effect of reagent vibrational excitation on the rate of a substantially endothermic reaction; HCl(ν′ = 1–4) + Br → Cl + HBr&quot;, J. Chem. Phys. 59, 6679-6680 (1973). V. K. Babamov, V. Lopez, and R. A. Marcus, &quot;Dynamics of hydrogen atom and proton transfer reactions. Nearly degenerate asymmetric case&quot; J. Chem. Phys. 78, 5621-5628 (1983).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>BrNH<sub>3</sub></strong></td><td><a href="src/BrNH3/BrNH3_VBMM_2026.f90"><code>BrNH3_VBMM_2026</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential<br>NH3 + Br -&gt; NH2 + HBr hydrogen abstraction</summary>C. Rangel, &quot;An Analytical Potential Energy Surface and Variational Transition-State Theory Kinetics of the NH3 + Br → NH2 + HBr Hydrogen-Abstraction Reaction&quot; (2026) data DOI: 10.5281/zenodo.23302402</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>C<sub>2</sub>H<sub>2</sub>N<sub>2</sub>O</strong></td><td><a href="src/C2H2N2O/C2H2N2O_PIPNN.f90"><code>C2H2N2O_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>Y. Liu, J. Li, &quot;Quantitative Dynamics of the N2O + C2H2 → Oxadiazole Reaction: A Model for 1,3-Dipolar Cycloadditions&quot;, ACS Omega 5, 23343-23350 (2020).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="3" valign="top"><strong>C<sub>2</sub>H<sub>2</sub>O</strong></td><td><a href="src/C2H2O/C2H2O_GRB_Singlet_2013.f90"><code>C2H2O_GRB_Singlet_2013</code></a></td><td><details><summary>Singlet oxygen–acetylene reactive potential</summary>S. Garashchuk, V. A. Rassolov and B. J. Braams, doi:10.1016/j.cplett.201<br>3.09.060</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/C2H2O/C2H2O_GRB_Triplet_2013.f90"><code>C2H2O_GRB_Triplet_2013</code></a></td><td><details><summary>Triplet oxygen–acetylene reactive potential</summary>S. Garashchuk, V. A. Rassolov and B. J. Braams, doi:10.1016/j.cplett.201<br>3.09.060</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/C2H2O/C2H2O_PIPNN.f90"><code>C2H2O_PIPNN</code></a></td><td><details><summary>PIP neural-network potential<br>Ground triplet surface for the O(3P) + C2H2 reaction.</summary>J. Zuo, Q. Chen, X. Hu, H. Guo, and D. Xie &quot;Dissection of the multichannel reaction of acetylene with atomic oxygen: from the global potential energy surface to rate coefficients and branching dynamics&quot; Phys. Chem. Chem. Phys. 21, 1408-1416 (2019).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>C<sub>2</sub>H<sub>4</sub>O<sub>4</sub></strong></td><td><a href="src/C2H4O4/C2H4O4_FAD_PIP.f90"><code>C2H4O4_FAD_PIP</code></a></td><td><details><summary>Permutationally invariant polynomial potential</summary>C. Qu and J. M. Bowman, PCCP 18, 24835 (2016)</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>C<sub>2</sub>H<sub>6</sub>Cl</strong></td><td><a href="src/C2H6Cl/C2H6Cl_VBMM.f90"><code>C2H6Cl_VBMM</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>J. Espinosa-Garcia, M. Garcia-Chamorro, J. C. Corchado, S. Bhowmick, and Y. V. Suleimanov, &quot;VTST and RPMD kinetics study of the nine-body X + C2H6 (X ≡ H, Cl, F) reactions based on analytical potential energy surfaces&quot; Phys. Chem. Chem. Phys. 22, 13790-13801 (2020).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>C<sub>2</sub>H<sub>6</sub>F</strong></td><td><a href="src/C2H6F/C2H6F_VBMM.f90"><code>C2H6F_VBMM</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>J. Espinosa-Garcia, M. Garcia-Chamorro, J. C. Corchado, S. Bhowmick, and Y. V. Suleimanov, &quot;VTST and RPMD kinetics study of the nine-body X + C2H6 (X ≡ H, Cl, F) reactions based on analytical potential energy surfaces&quot; Phys. Chem. Chem. Phys. 22, 13790-13801 (2020).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>C<sub>2</sub>H<sub>6</sub>H</strong></td><td><a href="src/C2H6H/C2H6H_VBMM.f90"><code>C2H6H_VBMM</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>J. Espinosa-Garcia, M. Garcia-Chamorro, J. C. Corchado, S. Bhowmick, and Y. V. Suleimanov, &quot;VTST and RPMD kinetics study of the nine-body X + C2H6 (X ≡ H, Cl, F) reactions based on analytical potential energy surfaces&quot; Phys. Chem. Chem. Phys. 22, 13790-13801 (2020).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="2" valign="top"><strong>C<sub>2</sub>H<sub>6</sub>O</strong></td><td><a href="src/C2H6O/C2H6O_Ethanol_DeltaPIP_2022.f90"><code>C2H6O_Ethanol_<br>DeltaPIP_2022</code></a></td><td><details><summary>Ethanol trans–gauche torsional isomerization CCSD(T) delta-PIP potential<br>Ethanol trans–gauche torsional isomerization</summary>Nandi et al., doi:10.1021/acs.jctc.2c0<br>0760</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/C2H6O/C2H6O_VBMM.f90"><code>C2H6O_VBMM</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>J. Espinosa-Garcia, C. Rangel, J. C. Corchado, and M. Garcia-Chamorro, &quot;Theoretical study of the O(3P) + C2H6 reaction based on a new ab initio-based global potential energy surface&quot;, Phys. Chem. Chem. Phys. 22, 22591-22601 (2020).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>C<sub>2</sub>H<sub>6</sub>OH</strong></td><td><a href="src/C2H6OH/C2H6OH_VBMM.f90"><code>C2H6OH_VBMM</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>C. Rangel, M. Garcia-Chamorro, J. C. Corchado, J. Espinosa-Garcia, &quot;Kinetics and dynamics study of the OH + C2H6 → H2O + C2H5 reaction based on an analytical global potential energy surface&quot;, Phys. Chem. Chem. Phys. 22, 14796-14810 (2020).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>C<sub>2</sub>H<sub>7</sub></strong></td><td><a href="src/C2H7/C2H7_VBMM.f90"><code>C2H7_VBMM</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>A. Chakraborty, Y. Zhao, H. Lin, and D. G. Truhlar, &quot;Combined valence bond-molecular mechanics potential -energy surface and direct dynamics study of rate constants and kinetic isotope effects for the H + C2H6 reaction&quot;, J. Chem. Phys. 124, 044315 (2006).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="2" valign="top"><strong>C<sub>2</sub>N</strong></td><td><a href="src/C2N/C2N_PIPNN_Ap.f90"><code>C2N_PIPNN_Ap</code></a></td><td><details><summary>PIP neural-network potential</summary>J. Zuo, D. Zhang, D. G. Truhlar, H. Guo, &quot;Global Potential Energy Surfaces by Compressed-State Multistate Pair-Density Functional Theory: The Lowest Doublet States Responsible for the N(4Su) + C2(a 3Πu) → CN(X 2Σ+) + C(3Pg) Reaction&quot; J. Chem. Theory Comput. 18, 7121-7131 (2022).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/C2N/C2N_PIPNN_App.f90"><code>C2N_PIPNN_App</code></a></td><td><details><summary>PIP neural-network potential</summary>J. Zuo, D. Zhang, D. G. Truhlar, H. Guo, &quot;Global Potential Energy Surfaces by Compressed-State Multistate Pair-Density Functional Theory: The Lowest Doublet States Responsible for the N(4Su) + C2(a 3Πu) → CN(X 2Σ+) + C(3Pg) Reaction&quot; J. Chem. Theory Comput. 18, 7121-7131 (2022).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>C<sub>2</sub>OHe</strong></td><td><a href="src/C2OHe/C2OHe_RANGE_2025.f90"><code>C2OHe_RANGE_2025</code></a></td><td><details><summary>Analytic potential</summary>A. Veselinova and C. Bop, Zenodo 15505121 (2025)</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="5" valign="top"><strong>C<sub>3</sub></strong></td><td><a href="src/C3/C3_3Ap_CHIPR_2019.f90"><code>C3_3Ap_CHIPR_2019</code></a></td><td><details><summary>Analytic potential</summary>C. M. R. Rocha and A. J. C. Varandas,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/C3/C3_3Ap_CHIPR_2BD_EXP_2019.f90"><code>C3_3Ap_CHIPR_2BD_EXP_<br>2019</code></a></td><td><details><summary>Analytic potential</summary>C. M. R. Rocha and A. J. C. Varandas,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/C3/C3_1Ap_DMBE_ES_SS_BETA10_2018.f90"><code>C3_1Ap_DMBE_ES_SS_<br>BETA10_2018</code></a></td><td><details><summary>Energy-switched DMBE/spectroscopic potential</summary>C. M. R. Rocha and A. J. C. Varandas,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/C3/C3_1Ap_DMBE_ES_SS_BETA50_2018.f90"><code>C3_1Ap_DMBE_ES_SS_<br>BETA50_2018</code></a></td><td><details><summary>Energy-switched DMBE/spectroscopic potential</summary>C. M. R. Rocha and A. J. C. Varandas,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/C3/C3_1Ap_DMBEII_2018.f90"><code>C3_1Ap_DMBEII_2018</code></a></td><td><details><summary>Double many-body expansion potential</summary>C. M. R. Rocha and A. J. C. Varandas,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>C<sub>3</sub>H</strong></td><td><a href="src/C3H/C3H_2Ap_CHIPR_2019.f90"><code>C3H_2Ap_CHIPR_2019</code></a></td><td><details><summary>Analytic potential</summary>C. M. R. Rocha and A. J. C. Varandas,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="2" valign="top"><strong>C<sub>3</sub>H<sub>7</sub>NO</strong></td><td><a href="src/C3H7NO/C3H7NO_NMA_DeltaPIP_2021.f90"><code>C3H7NO_NMA_DeltaPIP_<br>2021</code></a></td><td><details><summary>N-methylacetamide cis–trans amide isomerization CCSD(T) delta-PIP potential<br>N-methylacetamide cis–trans amide isomerization</summary>Nandi et al., doi:10.1063/5.0038301</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/C3H7NO/C3H7NO_PIP.f90"><code>C3H7NO_PIP</code></a></td><td><details><summary>Permutationally invariant polynomial potential</summary>A. Nandi, C. Qu, and J. M. Bowman, &quot;Full and fragmented permutationally invariant polynomial potential energy surfaces for trans and cis N-methyl acetamide and isomerization saddle points&quot;, J. Chem. Phys. 151, 084306 (2019).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>C<sub>4</sub></strong></td><td><a href="src/C4/C4_3Ag_DMBE_2018.f90"><code>C4_3Ag_DMBE_2018</code></a></td><td><details><summary>Double many-body expansion potential</summary>A. J. C. Varandas and C. M. R. Rocha,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>C<sub>4</sub>H<sub>4</sub>N<sub>2</sub>O<sub>2</sub></strong></td><td><a href="src/C4H4N2O2/C4H4N2O2_Uracil_VCM_2015_DPEM.f90"><code>C4H4N2O2_Uracil_VCM_<br>2015_DPEM</code></a></td><td><details><summary>Analytic diabatic representation</summary>M. Assmann, H. Koppel, and S. Matsika,</details></td><td align="center">4</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td rowspan="2" valign="top"><strong>C<sub>6</sub>H<sub>5</sub>SH</strong></td><td><a href="src/C6H5SH/C6H5SH_APRP.f90"><code>C6H5SH_APRP</code></a></td><td><details><summary>Anchor-points reactive potential</summary>L. Zhang, D. G. Truhlar, and S. Sun, &quot;Full-dimensional three-state potential energy surfaces and state couplings for photodissociation of thiophenol&quot;, J. Chem. Phys. 151, 154306 (2019).</details></td><td align="center">3</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/C6H5SH/C6H5SH_APRP_DPEM.f90"><code>C6H5SH_APRP_DPEM</code></a></td><td>Anchor-points reactive diabatic representation</td><td align="center">3</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td rowspan="4" valign="top"><strong>C<sub>6</sub>H<sub>6</sub>O</strong></td><td><a href="src/C6H6O/C6H6O_Phenol_Lan_2005.f90"><code>C6H6O_Phenol_Lan_2005</code></a></td><td><details><summary>Analytic potential</summary>Z. Lan et al., J. Chem. Phys. 122, 224315 (2005)</details></td><td align="center">3</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/C6H6O/C6H6O_Phenol_Lan_2005_DPEM.f90"><code>C6H6O_Phenol_Lan_2005_<br>DPEM</code></a></td><td><details><summary>Analytic diabatic representation</summary>Z. Lan et al., J. Chem. Phys. 122, 224315 (2005)</details></td><td align="center">3</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/C6H6O/PHOH_APRP.f90"><code>PHOH_APRP</code></a></td><td><details><summary>Anchor-points reactive potential</summary>K. R. Yang, X. Xu, J. Zheng, and D. G. Truhlar, &quot;Full-dimensional potentials and state couplings and multidimensional tunneling calculations for the photodissociation of phenol&quot;, Chem. Sci. 5, 4661-4680 (2014).</details></td><td align="center">3</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/C6H6O/PHOH_APRP_DPEM.f90"><code>PHOH_APRP_DPEM</code></a></td><td><details><summary>Anchor-points reactive diabatic representation</summary>Ke R. Yang, Xuefei Xu, Jingjing Zheng,</details></td><td align="center">3</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td rowspan="16" valign="top"><strong>C<sub>7</sub>H<sub>8</sub>S</strong></td><td><a href="src/C7H8S/C7H8S_APRP.f90"><code>C7H8S_APRP</code></a></td><td><details><summary>Anchor-points reactive potential</summary>L. Li, and D. G. Truhlar, &quot;Full-dimensional ground- and excited-state potential energy surfaces and state couplings for photodissociation of thioanisole&quot;, J. Chem. Phys. 146, 064301 (2017).</details></td><td align="center">3</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/C7H8S/C7H8S_APRP_DPEM.f90"><code>C7H8S_APRP_DPEM</code></a></td><td>Anchor-points reactive diabatic representation</td><td align="center">3</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/C7H8S/C7H8S_IA_APRP.f90"><code>C7H8S_IA_APRP</code></a></td><td><details><summary>Anchor-points reactive potential</summary>&quot;Full-dimensional ground- and excited-state potential energy surfaces and</details></td><td align="center">3</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/C7H8S/C7H8S_IA_APRP_DPEM.f90"><code>C7H8S_IA_APRP_DPEM</code></a></td><td><details><summary>Anchor-points reactive diabatic representation</summary>&quot;Full-dimensional ground- and excited-state potential energy surfaces and</details></td><td align="center">3</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/C7H8S/C7H8S_II_APRP.f90"><code>C7H8S_II_APRP</code></a></td><td><details><summary>Anchor-points reactive potential</summary>&quot;Full-dimensional ground- and excited-state potential energy surfaces and</details></td><td align="center">3</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/C7H8S/C7H8S_II_APRP_DPEM.f90"><code>C7H8S_II_APRP_DPEM</code></a></td><td><details><summary>Anchor-points reactive diabatic representation</summary>&quot;Full-dimensional ground- and excited-state potential energy surfaces and</details></td><td align="center">3</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/C7H8S/C7H8S_III_APRP.f90"><code>C7H8S_III_APRP</code></a></td><td><details><summary>Anchor-points reactive potential</summary>Y. Shu, and D. G. Truhlar, &quot;Improved potential energy surfaces of thioanisole and the effect of upper surface variantions on the production distribution upon photodissociation&quot;, Chem. Phys. 515, 737-743 (2018).</details></td><td align="center">3</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/C7H8S/C7H8S_III_APRP_DPEM.f90"><code>C7H8S_III_APRP_DPEM</code></a></td><td><details><summary>Anchor-points reactive diabatic representation</summary>&quot;Full-dimensional ground- and excited-state potential energy surfaces and</details></td><td align="center">3</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/C7H8S/C7H8S_S18_APRP.f90"><code>C7H8S_S18_APRP</code></a></td><td><details><summary>Anchor-points reactive potential</summary>&quot;Full-dimensional ground- and excited-state potential energy surfaces and</details></td><td align="center">3</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/C7H8S/C7H8S_S18_APRP_DPEM.f90"><code>C7H8S_S18_APRP_DPEM</code></a></td><td><details><summary>Anchor-points reactive diabatic representation</summary>&quot;Full-dimensional ground- and excited-state potential energy surfaces and</details></td><td align="center">3</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/C7H8S/C7H8S_S20_APRP.f90"><code>C7H8S_S20_APRP</code></a></td><td><details><summary>Anchor-points reactive potential</summary>&quot;Full-dimensional ground- and excited-state potential energy surfaces and</details></td><td align="center">3</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/C7H8S/C7H8S_S20_APRP_DPEM.f90"><code>C7H8S_S20_APRP_DPEM</code></a></td><td><details><summary>Anchor-points reactive diabatic representation</summary>&quot;Full-dimensional ground- and excited-state potential energy surfaces and</details></td><td align="center">3</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/C7H8S/C7H8S_S22_APRP.f90"><code>C7H8S_S22_APRP</code></a></td><td><details><summary>Anchor-points reactive potential</summary>Y. Shu, and D. G. Truhlar, &quot;Improved potential energy surfaces of thioanisole and the effect of upper surface variantions on the production distribution upon photodissociation&quot;, Chem. Phys. 515, 737-743 (2018).</details></td><td align="center">3</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/C7H8S/C7H8S_S22_APRP_DPEM.f90"><code>C7H8S_S22_APRP_DPEM</code></a></td><td><details><summary>Anchor-points reactive diabatic representation</summary>&quot;Full-dimensional ground- and excited-state potential energy surfaces and</details></td><td align="center">3</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/C7H8S/C7H8S_S25_APRP.f90"><code>C7H8S_S25_APRP</code></a></td><td><details><summary>Anchor-points reactive potential</summary>&quot;Full-dimensional ground- and excited-state potential energy surfaces and</details></td><td align="center">3</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/C7H8S/C7H8S_S25_APRP_DPEM.f90"><code>C7H8S_S25_APRP_DPEM</code></a></td><td><details><summary>Anchor-points reactive diabatic representation</summary>&quot;Full-dimensional ground- and excited-state potential energy surfaces and</details></td><td align="center">3</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>CH<sub>2</sub></strong></td><td><a href="src/CH2/CH2_3App_NN_2026_DPEM.f90"><code>CH2_3App_NN_2026_DPEM</code></a></td><td><details><summary>C(³P) + H₂ ⇌ CH + H, coupled first and second triplet A″ states diabatic representation</summary>J. Chem. Phys. 164, 064304 (2026), doi:10.1063/5.0314304</details></td><td align="center">2</td><td>Diabatic matrix</td></tr>
<tr><td rowspan="2" valign="top"><strong>CH<sub>2</sub>BrCl</strong></td><td><a href="src/CH2BrCl/CH2BrCl_VT_2012.f90"><code>CH2BrCl_VT_2012</code></a></td><td><details><summary>Spin-coupled Valero–Truhlar bromochloromethane photodissociation potential<br>Photodissociation through C–Br and C–Cl bond cleavage</summary>J. Chem. Phys. 137, 22A539 (2012), doi:10.1063/1.4747704</details></td><td align="center">24</td><td>Energy, NAC</td></tr>
<tr><td><a href="src/CH2BrCl/CH2BrCl_VT_2012_DPEM.f90"><code>CH2BrCl_VT_2012_DPEM</code></a></td><td><details><summary>Spin-coupled Valero–Truhlar bromochloromethane photodissociation diabatic representation<br>Photodissociation through C–Br and C–Cl bond cleavage</summary>J. Chem. Phys. 137, 22A539 (2012), doi:10.1063/1.4747704</details></td><td align="center">24</td><td>Diabatic matrix</td></tr>
<tr><td rowspan="2" valign="top"><strong>CH<sub>2</sub>O</strong></td><td><a href="src/CH2O/CH2O_PIPNN.f90"><code>CH2O_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>J. Li, C. Xie, and H. Guo, &quot;Kinetics and dynamics of the C(3P) + H2O reaction on a full-dimensional accurate triplet state potential energy surface&quot;, Phys. Chem. Chem. Phys. 19, 23280-23288 (2017).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/CH2O/CH2O_RKHS.f90"><code>CH2O_RKHS</code></a></td><td><details><summary>RKHS-fitted potential</summary>D. Koner and M. Meuwly, MMunibas RKHS_CH2O release</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="3" valign="top"><strong>CH<sub>2</sub>O<sub>2</sub></strong></td><td><a href="src/CH2O2/CH2O2_Tew_2016.f90"><code>CH2O2_Tew_2016</code></a></td><td><details><summary>Analytic potential</summary>D. P. Tew and W. Mizukami, J. Phys. Chem. A 120 (2016).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/CH2O2/CH2O2_LOCAL_PIPNN.f90"><code>CH2O2_LOCAL_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>J. Li et al., J. Phys. Chem. Lett. 5, 2364-2369 (2014).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/CH2O2/CH2O2_PIPNN.f90"><code>CH2O2_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>Y. Liu, and J. Li, &quot;An accurate full-dimensional permutationally invariant potential energy surface for the interaction between H O and CO&quot;, Phys. Chem. Chem. Phys. 21, 24101-24111 (2019).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="4" valign="top"><strong>CH<sub>2</sub>OH</strong></td><td><a href="src/CH2OH/CH2OH_Surfgen_2state_2018.f90"><code>CH2OH_Surfgen_2state_<br>2018</code></a></td><td><details><summary>Surfgen multistate potential</summary>C. Xie, C. L. Malbon, D. R. Yarkony, D. Xie, and H. Guo,</details></td><td align="center">2</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/CH2OH/CH2OH_Surfgen_2state_2018_DPEM.f90"><code>CH2OH_Surfgen_2state_<br>2018_DPEM</code></a></td><td><details><summary>Surfgen multistate diabatic representation</summary>C. Xie, C. L. Malbon, D. R. Yarkony, D. Xie, and H. Guo,</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/CH2OH/CH2OH_Surfgen_3state_2017.f90"><code>CH2OH_Surfgen_3state_<br>2017</code></a></td><td><details><summary>Surfgen multistate potential</summary>C. L. Malbon and D. R. Yarkony, Journal of Chemical Physics</details></td><td align="center">3</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/CH2OH/CH2OH_Surfgen_3state_2017_DPEM.f90"><code>CH2OH_Surfgen_3state_<br>2017_DPEM</code></a></td><td><details><summary>Surfgen multistate diabatic representation</summary>C. L. Malbon and D. R. Yarkony, Journal of Chemical Physics</details></td><td align="center">3</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>CH<sub>2</sub><sup>+</sup></strong></td><td><a href="src/CH2p/CH2p_3x3_DPEM_2025.f90"><code>CH2p_3x3_DPEM_2025</code></a></td><td><details><summary>Neural-network coupled diabatic representation</summary>O. Roncero and P. del Mazo-Sevillano, Phys. Chem. Chem. Phys. 27,</details></td><td align="center">3</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>CH<sub>3</sub></strong></td><td><a href="src/CH3/CH3_MHG_2006.f90"><code>CH3_MHG_2006</code></a></td><td><details><summary>CH + H₂ ⇌ CH₂ + H via the ground-state methyl radical potential</summary>D. M. Medvedev, L. B. Harding and S. K. Gray, Mol. Phys. 104, 73 (2006).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>CH<sub>3</sub>Cl<sub>2</sub><sup>−</sup></strong></td><td><a href="src/CH3Cl2m/CH3Cl2m_Tucker_Truhlar_1990.f90"><code>CH3Cl2m_Tucker_<br>Truhlar_1990</code></a></td><td><details><summary>Chloride–methyl chloride identity substitution potential<br>Tucker–Truhlar surface S for chloride exchange</summary>S. C. Tucker and D. G. Truhlar, JACS 112, 3338–3347 (1990), doi:10.1021/ja00165a013</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>CH<sub>3</sub>CN</strong></td><td><a href="src/CH3CN/CH3CN_CC_PIPNN_2025.f90"><code>CH3CN_CC_PIPNN_2025</code></a></td><td><details><summary>PIP neural-network potential<br>Full-dimensional CH3NC to CH3CN isomerization surface; atom order H H H C C N.</summary>J. Li, J. Li, and J. Li, J. Chem. Phys. 162 (2025)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="2" valign="top"><strong>CH<sub>3</sub>NH<sub>2</sub></strong></td><td><a href="src/CH3NH2/CH3NH2_APRP.f90"><code>CH3NH2_APRP</code></a></td><td><details><summary>Anchor-points reactive potential</summary>K. A. Parker, and D. G. Truhlar, &quot;Semiglobal diabatic potential energy matrix for the N–H photodissociation of methylamine&quot;, J. Chem. Phys. 152, 244309 (2020).</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/CH3NH2/CH3NH2_APRP_DPEM.f90"><code>CH3NH2_APRP_DPEM</code></a></td><td><details><summary>Anchor-points reactive diabatic representation</summary>Kelsey A. Parker,and Donald G. Truhlar</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>CH<sub>3</sub>OH</strong></td><td><a href="src/CH3OH/CH3OH_PIP.f90"><code>CH3OH_PIP</code></a></td><td><details><summary>Permutationally invariant polynomial potential</summary>C. Qu, and J. M. Bowman, &quot;Full-dimensional, ab initio potential energy surface for CH3OH → CH3 + OH&quot;, Mol. Phys. 111, 1964-1971 (2013).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="2" valign="top"><strong>CH<sub>4</sub></strong></td><td><a href="src/CH4/CH4_MRCI_PIPNN_2015.f90"><code>CH4_MRCI_PIPNN_2015</code></a></td><td><details><summary>PIP neural-network potential</summary>M. Majumder et al., Mol. Phys. 113, 1823-1833 (2015)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/CH4/CH4_GEN_SP_2001.f90"><code>CH4_GEN_SP_2001</code></a></td><td>General analytic potential</td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>CH<sub>4</sub>·(H<sub>2</sub>O)<sub>2</sub></strong></td><td><a href="src/CH4_H2O_H2O/CH4_H2O_H2O_PIP.f90"><code>CH4_H2O_H2O_PIP</code></a></td><td><details><summary>Permutationally invariant polynomial potential</summary>R. Conte, C. Qu, and J. M. Bowman, &quot;Permutationally Invariant Fitting of Many-Body, Non-covalent Interactions with Application to Three-Body Methane−Water−Water&quot;, J. Chem. Theory Comput. 11, 1631-1638 (2015).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>CH<sub>4</sub>Br</strong></td><td><a href="src/CH4Br/CH4Br_VBMM_2002.f90"><code>CH4Br_VBMM_2002</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>J. Espinosa-Garcia, &quot;Potential energy surface for the CH3 + HBr → CH4 + Br hydrogen abstraction reaction: Thermal and state-selected rate constants, and kinetic isotope effects&quot;, J. Chem. Phys. 117, 2076-2086 (2006).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="2" valign="top"><strong>CH<sub>4</sub>Cl</strong></td><td><a href="src/CH4Cl/CH4Cl_VBMM_2005.f90"><code>CH4Cl_VBMM_2005</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>C. Range, M. Navarrete, J. C. Corchado, and J. Espinosa-Garcia, &quot;Potential energy surface, kinetics, and dynamics study of the Cl + CH4 → HCl + CH3 reaction&quot;, J. Chem. Phys. 124, 124306 (2006).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/CH4Cl/CH4Cl_VBMM_2000.f90"><code>CH4Cl_VBMM_2000</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>J. C. Corchado, D. G. Truhlar, and J. Espinosa-Garcia, &quot;Potential energy surface, thermal, and state-selected rate coefficients, and kinetic isotope effects for Cl + CH4 → HCl + CH3&quot;, J. Chem. Phys. 112, 9375-9389 (2000).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>CH<sub>4</sub>CN</strong></td><td><a href="src/CH4CN/CH4CN_VBMM.f90"><code>CH4CN_VBMM</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>J. Espinosa-Garcia, C. Range, Y. V. Suleimanov, &quot;Kinetics study of the CN + CH4 hydrogen abstraction reaction based on a new ab initio analytical full- dimensional potential energy surface&quot;, Phys. Chem. Chem. Phys. 19, 19341-19351 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="3" valign="top"><strong>CH<sub>4</sub>F</strong></td><td><a href="src/CH4F/CH4F_LEPS_RNCG_2006.f90"><code>CH4F_LEPS_RNCG_2006</code></a></td><td><details><summary>LEPS reactive potential</summary>C. Rangel, M. Navarrete, J. C. Corchado, J. Garcia, &quot;Potential energy surface, kinetics, and dynamics study of the Cl + CH4 → HCl + CH3 reaction&quot;, J. Chem. Phys. 124, 124306 (2006).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/CH4F/CH4F_GEN_GC_1996.f90"><code>CH4F_GEN_GC_1996</code></a></td><td><details><summary>General analytic potential</summary>J. Garcia, J. C. Corchado, &quot;Recalibration of Two Earlier Potential Energy Surfaces for the CH4 + H → CH3 + H2 Reaction. Application of Variational Transition-State Theory and Analysis of the Kinetic Isotope Effects Using Rectilinear and Curvilinear Coordinates&quot;, J. Phys. Chem. 100, 16561-16567 (1996).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/CH4F/CH4F_GEN_GCSO_1996.f90"><code>CH4F_GEN_GCSO_1996</code></a></td><td><details><summary>General analytic potential</summary>J. Garcia, J. C. Corchado, &quot;Recalibration of Two Earlier Potential Energy Surfaces for the CH4 + H → CH3 + H2 Reaction. Application of Variational Transition-State Theory and Analysis of the Kinetic Isotope Effects Using Rectilinear and Curvilinear Coordinates&quot;, J. Phys. Chem. 100, 16561-16567 (1996).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>CH<sub>4</sub>Ni</strong></td><td><a href="src/CH4Ni/CH4Ni_EAM6_J1_1996.f90"><code>CH4Ni_EAM6_J1_1996</code></a></td><td><details><summary>Embedded-atom potential</summary>S. E. Wonchoba and D. G. Truhlar, POTLIB nich4 release (1996)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="4" valign="top"><strong>CH<sub>4</sub>O</strong></td><td><a href="src/CH4O/CH4O_LEP_2014.f90"><code>CH4O_LEP_2014</code></a></td><td><details><summary>LEPS reactive potential</summary>E. Gonzalez-Lavado, J.C. Corchado, Y. V. Suleimanov, W. H. Green, and J. Espinosa-Garcia, &quot;Theoretical Kinetics Study of the O(3P) + CH4/CD4 Hydrogen Abstraction Reaction: The Role of Anharmonicity, Recrossing Effects, and Quantum Mechanical Tunneling&quot;, J. Phys. Chem. A 118, 3243-3252 (2014).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/CH4O/CH4O_LEP_2000.f90"><code>CH4O_LEP_2000</code></a></td><td><details><summary>LEPS reactive potential</summary>J. Espinosa-Garcia, J. C. Garcia-Bernandez, &quot;Analytical potential energy surface for the CH4 + O(3P) → CH3 + OH reaction. Thermal rate constants and kinetic isotope e†ects&quot;, Phys. Chem. Chem. Phys. 2, 2345-2351 (2000).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/CH4O/CH4O_LEP_1998.f90"><code>CH4O_LEP_1998</code></a></td><td><details><summary>LEPS reactive potential</summary>J. C. Corchado, J. Espinosa-Garcia, O. Roberto-Neto, Y.-Y. Chuang, and D. G. Truhlar, &quot;Dual-Level Direct Dynamics Calculations of the Reaction Rates for a Jahn−Teller Reaction: Hydrogen Abstraction from CH4 or CD4 by O(3P)&quot;, J. Phys. Chem. A 102, 4899-4910 (1998).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/CH4O/CH4O_LEP_1995.f90"><code>CH4O_LEP_1995</code></a></td><td><details><summary>LEPS reactive potential</summary>J. C. Corchado, J. Espinosa-Garcia, O. Roberto-Neto, Y.-Y. Chuang, and D. G. Truhlar, &quot;Dual-Level Direct Dynamics Calculations of the Reaction Rates for a Jahn−Teller Reaction: Hydrogen Abstraction from CH4 or CD4 by O(3P)&quot;, J. Phys. Chem. A 102, 4899-4910 (1998).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="2" valign="top"><strong>CH<sub>4</sub>OCl</strong></td><td><a href="src/CH4OCl/CH4OCl_VBMM_2023.f90"><code>CH4OCl_VBMM_2023</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>C. Rangel, and J. Joaquin Espinosa-Garcia, &quot;Kinetics and dynamics study of the Cl(2P) + CH3OH reaction based on an analytical potential energy surface&quot;, Phys. Chem. Chem. Phys. 25, 10678-10688 (2023).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/CH4OCl/CH4OCl_PIPNN.f90"><code>CH4OCl_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>D. Lu, J. Li, and H. Guo, &quot;Comprehensive Investigations of the Cl + CH3OH → HCl + CH3O/CH2OH Reaction: Validation of Experiment and Dynamic Insights&quot;, CCS Chem. 2, 882-894 (2020).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>CH<sub>4</sub>OF</strong></td><td><a href="src/CH4OF/CH4OF_PIPNN.f90"><code>CH4OF_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>M. L. Weichman, J. A. DeVine, M. C. Babin, J. Li, L. Gup, J. Ma, H. Guo, D. M. Neumark, &quot;Feshbach resonances in the exit channel of the F + CH3OH → HF + CH3O reaction via transition state spectroscopy&quot;, Nat. Chem. 9, 950-955 (2017). D. Lu, C. Xie, J. Li, and H. Guo, &quot;Rate Coefficients and Branching Ratio for Multi- Channel HydrogenAbstractions from CH3OH by F&quot;, Chinese J. Chem. Phys. 32, 84-88 (2019). D. Lu , J. Li, and H. Guo, &quot;Stereodynamical Control of Product Branching in Multi-Channel Barrierless Hydrogen Abstraction of CH3OH by F&quot; Chem. Sci. 10, 7994-8001 (2019).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="2" valign="top"><strong>CH<sub>4</sub>OH</strong></td><td><a href="src/CH4OH/CH4OH_VBMM_2015.f90"><code>CH4OH_VBMM_2015</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>J. Espinosa-Garcia, and J. C. Corchado, &quot;QCT dynamics study of the reaction of hydroxyl radical and methane using a new ab initio fitted full-dimensional analytical potential energy surface&quot;, Theor. Chem. Acc, 134, 6 (2015).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/CH4OH/CH4OH_VBMM_2000.f90"><code>CH4OH_VBMM_2000</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>J. Espinosa-Garcia, and J. C. Corchado, &quot;Potential energy surface for a seven-atom reaction. Thermal rate constants and kinetic isotope effects for CH4 + OH&quot;, J. Chem. Phys. 112, 5731-5739 (2000).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="5" valign="top"><strong>CH<sub>5</sub></strong></td><td><a href="src/CH5/CH5_VBMM_CBG_2009.f90"><code>CH5_VBMM_CBG_2009</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential<br>Hydrogen abstraction, H + CH₄ ⇌ H₂ + CH₃</summary>J. C. Corchado, J. L. Bravo and J. Espinosa-Garcia, &quot;The hydrogen abstraction reaction H + CH4⁠. I. New analytical potential energy surface based on fitting to ab initio calculations&quot;, J. Chem. Phys. 130, 184314 (2009).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/CH5/CH5_LEPS_JJ_2002.f90"><code>CH5_LEPS_JJ_2002</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, H + CH₄ ⇌ H₂ + CH₃</summary>J. Espinosa-Garcia, &quot;New analytical potential energy surface for the CH4 + H hydrogen abstraction reaction: Thermal rate constants and kinetic isotope effects&quot;, J. Chem. Phys. 116, 10664-10673 (2002).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/CH5/CH5_LEPS_JG_1995.f90"><code>CH5_LEPS_JG_1995</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, H + CH₄ ⇌ H₂ + CH₃</summary>M. J. T. Jordan, R. G. Gilbert, &quot;Classical trajectory studies of the reaction CH4 + H → CH3 + H2&quot;, J. Chem. Phys. 102, 5669-5682 (1995).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/CH5/CH5_GEN_J1_1987.f90"><code>CH5_GEN_J1_1987</code></a></td><td><details><summary>General analytic potential<br>Hydrogen abstraction, H + CH₄ ⇌ H₂ + CH₃</summary>T. Joseph, R. Steckler, and D. G. Truhlar, &quot;A new potential energy surface for the CH3 + H2 ↔ CH4 + H reaction: Calibration and calculations of rate constants and kinetic isotope effects by variational transition state theory and semiclassical tunneling calculations&quot;, J. Chem. Phys. 87, 7036-7049 (1987).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/CH5/CH5_GEN_J2_1987.f90"><code>CH5_GEN_J2_1987</code></a></td><td><details><summary>General analytic potential<br>Hydrogen abstraction, H + CH₄ ⇌ H₂ + CH₃</summary>T. Joseph, R. Steckler, and D. G. Truhlar, &quot;A new potential energy surface for the CH3 + H2 ↔ CH4 + H reaction: Calibration and calculations of rate constants and kinetic isotope effects by variational transition state theory and semiclassical tunneling calculations&quot;, J. Chem. Phys. 87, 7036-7049 (1987).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>CH<sub>5</sub>O</strong></td><td><a href="src/CH5O/CH5O_CC_PIPNN_2020.f90"><code>CH5O_CC_PIPNN_2020</code></a></td><td><details><summary>PIP neural-network potential<br>Global H + CH3OH abstraction surface; atom order H H H H H C O.</summary>D. Lu, J. Behler, and J. Li, J. Phys. Chem. A 124, 5737-5745 (2020)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>CH<sub>5</sub>O<sub>2</sub></strong></td><td><a href="src/CH5O2/CH5O2_VBMM_2023.f90"><code>CH5O2_VBMM_2023</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>J. Espinosa-Garcia, and C. Rangel, &quot;Global potential energy surface and dynamics for the OH + CH3OH reaction&quot;, ChemRxiv, doi: 10.26434/chemrxiv-2022-z<br>j8hx</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="2" valign="top"><strong>CH<sub>5</sub><sup>+</sup></strong></td><td><a href="src/CH5p/CH5p_Qu_PIP_2024.f90"><code>CH5p_Qu_PIP_2024</code></a></td><td><details><summary>Fluxional methanium CCSD(T) PIP refit potential</summary>10.1080/00268976.2023.22<br>62058</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/CH5p/CH5p_PIP.f90"><code>CH5p_PIP</code></a></td><td><details><summary>Permutationally invariant polynomial potential</summary>A. B. McCoy, B. J. Braams, A. Brown, X. Huang, Z. Jin, and J. M. Bowman, &quot;Ab initio Diffusion Monte Carlo calculations of the quantum behavior of CH5+ in full dimensionality&quot; J. Phys. Chem. A 108, 4991-4994 (2004).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="4" valign="top"><strong>Cl<sub>2</sub>H</strong></td><td><a href="src/Cl2H/Cl2H_LEPS_PK2_1987.f90"><code>Cl2H_LEPS_PK2_1987</code></a></td><td><details><summary>LEPS reactive potential</summary>A. Persky, and H. Kornweitz, &quot;Oscillating Reactivity of the Light Atom Transfer Reaction Cl + HCI —* CIH + Cl: Dependence on the Nature of the Potential Energy Surface&quot;, J. Phys. Chem. 91, 5496-5503 (1987).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Cl2H/Cl2H_LEPS_PK3_1987.f90"><code>Cl2H_LEPS_PK3_1987</code></a></td><td><details><summary>LEPS reactive potential</summary>A. Persky, and H. Kornweitz, &quot;Oscillating Reactivity of the Light Atom Transfer Reaction Cl + HCI —* CIH + Cl: Dependence on the Nature of the Potential Energy Surface&quot;, J. Phys. Chem. 91, 5496-5503 (1987).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Cl2H/Cl2H_LEPS_BCMR_1983.f90"><code>Cl2H_LEPS_BCMR_1983</code></a></td><td><details><summary>LEPS reactive potential</summary>D. K. Bondi, J. N. L. Connor, J. Manz, and J. Romelt, &quot;Exact quantum and vibrationally adiabatic quantum, semiclassical and quasiclassical study of the collinear reactions Cl + MuCl, Cl + HCl, Cl + DCl&quot;, Mol. Phys. 50, 467-488 (1983).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/Cl2H/Cl2H_LEPS_KNPRY_1966.f90"><code>Cl2H_LEPS_KNPRY_1966</code></a></td><td>LEPS reactive potential</td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="16" valign="top"><strong>ClH<sub>2</sub></strong></td><td><a href="src/ClH2/ClH2_BW4_ABC_2000.f90"><code>ClH2_BW4_ABC_2000</code></a></td><td><details><summary>Spin-free Bian–Werner chlorine–hydrogen abstraction potential<br>Hydrogen abstraction, Cl + H₂ ⇌ HCl + H</summary>W. Bian and H.-J. Werner, J. Chem. Phys. 112, 220 (2000).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/ClH2/ClH2_LEPS_ALTG1_1996.f90"><code>ClH2_LEPS_ALTG1_1996</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, Cl + H₂ ⇌ HCl + H</summary>T. C. Allison, G. C. Lynch, D. G. Truhlar, and M. S. Gordon, &quot;An Improved Potential Energy Surface for the H2Cl System and Its Use for Calculations of Rate Coefficients and Kinetic Isotope Effects&quot;, J. Phys. Chem. 100, 13575-13587 (1996).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ClH2/ClH2_LEPS_ALTG2_1996.f90"><code>ClH2_LEPS_ALTG2_1996</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, Cl + H₂ ⇌ HCl + H</summary>T. C. Allison, G. C. Lynch, D. G. Truhlar, and M. S. Gordon, &quot;An Improved Potential Energy Surface for the H2Cl System and Its Use for Calculations of Rate Coefficients and Kinetic Isotope Effects&quot;, J. Phys. Chem. 100, 13575-13587 (1996).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/ClH2/ClH2_LEPS_STSBLTG1_1989.f90"><code>ClH2_LEPS_STSBLTG1_<br>1989</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, Cl + H₂ ⇌ HCl + H</summary>D. W. Schwenke, S. C. Tucker, R. Steckler, F. B. Brown, G. C. Lynch, D. G. Truhlar, and B. C. Garrett, &quot;Global potential‐energy surfaces for H2Cl&quot;, J. Chem. Phys. 90, 3110-3120 (1989).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ClH2/ClH2_LEPS_STSBLTG2_1989.f90"><code>ClH2_LEPS_STSBLTG2_<br>1989</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, Cl + H₂ ⇌ HCl + H</summary>D. W. Schwenke, S. C. Tucker, R. Steckler, F. B. Brown, G. C. Lynch, D. G. Truhlar, and B. C. Garrett, &quot;Global potential‐energy surfaces for H2Cl&quot;, J. Chem. Phys. 90, 3110-3120 (1989).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ClH2/ClH2_LEPS_TTGI1_1985.f90"><code>ClH2_LEPS_TTGI1_1985</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, Cl + H₂ ⇌ HCl + H</summary>S. C. Tucker, D. G. Truhlar, G. C. Garrett, and A. D. Isaacson, &quot;Variational transition state theory with least‐action tunneling calculations for the kinetic isotope effects in the Cl+H2 reaction: Tests of extended‐LEPS, information‐theoretic, and diatomics‐in ‐molecules potential energy surfaces&quot;, J. Chem. Phys. 82, 4102-4119 (1985).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ClH2/ClH2_LEPS_TTGI2_1985.f90"><code>ClH2_LEPS_TTGI2_1985</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, Cl + H₂ ⇌ HCl + H</summary>S. C. Tucker, D. G. Truhlar, G. C. Garrett, and A. D. Isaacson, &quot;Variational transition state theory with least‐action tunneling calculations for the kinetic isotope effects in the Cl+H2 reaction: Tests of extended‐LEPS, information‐theoretic, and diatomics‐in ‐molecules potential energy surfaces&quot;, J. Chem. Phys. 82, 4102-4119 (1985).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ClH2/ClH2_LEPS_GTM4_1982.f90"><code>ClH2_LEPS_GTM4_1982</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, Cl + H₂ ⇌ HCl + H</summary>B. C. Garrett, D. G. Truhlar, and A. W. Magnuson, &quot;New semiempirical method of modeling potential energy surfaces for generalized TST and application to the kinetic isotope effects in the Cl–H–H system&quot;, J. Chem. Phys. 76, 2321-2331 (1982).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ClH2/ClH2_LEPS_GTM1_1981.f90"><code>ClH2_LEPS_GTM1_1981</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, Cl + H₂ ⇌ HCl + H</summary>B. C. Garrett, D. G. Truhlar, and A. W. Magnuson, &quot;Variational transition state theory and vibrationally adiabatic transmission coefficients for kinetic isotope effects in the Cl–H–H reaction system&quot;, J. Chem. Phys. 74, 1029-1043 (1981).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ClH2/ClH2_LEPS_GTM2_1981.f90"><code>ClH2_LEPS_GTM2_1981</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, Cl + H₂ ⇌ HCl + H</summary>B. C. Garrett, D. G. Truhlar, and A. W. Magnuson, &quot;Variational transition state theory and vibrationally adiabatic transmission coefficients for kinetic isotope effects in the Cl–H–H reaction system&quot;, J. Chem. Phys. 74, 1029-1043 (1981).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ClH2/ClH2_LEPS_GTM3_1981.f90"><code>ClH2_LEPS_GTM3_1981</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, Cl + H₂ ⇌ HCl + H</summary>B. C. Garrett, D. G. Truhlar, and A. W. Magnuson, &quot;Variational transition state theory and vibrationally adiabatic transmission coefficients for kinetic isotope effects in the Cl–H–H reaction system&quot;, J. Chem. Phys. 74, 1029-1043 (1981).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ClH2/ClH2_LEPS_LB_1980.f90"><code>ClH2_LEPS_LB_1980</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, Cl + H₂ ⇌ HCl + H</summary>I. Last, and M. Baer, &quot;Semi-empirical potential energy surfaces for the reactions H + HCl → H2 + Cl and H&#x27; + HCl → H&#x27; Cl + H&quot;, Chem. Phys. Lett. 73, 514-518 (1980).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ClH2/ClH2_LEPS_SPK_1973.f90"><code>ClH2_LEPS_SPK_1973</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, Cl + H₂ ⇌ HCl + H</summary>M. J. Stern, A. Persky, and F. S. Klein, &quot;Force field and tunneling effects in the H–H–Cl reaction system. Determination from kinetic‐isotope‐effect&quot;, J. Phys. Chem. 58, 5697-5706 (1973).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ClH2/ClH2_LEPS_KNPRY_1966.f90"><code>ClH2_LEPS_KNPRY_1966</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, Cl + H₂ ⇌ HCl + H</summary>P. J. Kuntz, E. M. Nemth, J. C. Polanyi, S. D. Rosner, and C. E. Young, &quot;Energy Distribution Among Products of Exothermic Reactions. II. Repulsive, Mixed, and Attractive Energy Release&quot;, J. Chem. Phys. 44, 1168-1184 (1966).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ClH2/ClH2_LEPS_PK1_1966.f90"><code>ClH2_LEPS_PK1_1966</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, Cl + H₂ ⇌ HCl + H</summary>A. Persky, and F. S. Klein, &quot;Kinetic Isotope Effects in the Reaction between Atomic Chlorine and Molecular Hydrogen. Tunnel Coefficients of the Hydrogen Atom through an Asymmetric Potential Barrier&quot;, J. Chem. Phys. 44, 3617-3626 (1966).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ClH2/ClH2_LEPS_PK2_1966.f90"><code>ClH2_LEPS_PK2_1966</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, Cl + H₂ ⇌ HCl + H</summary>A. Persky, and F. S. Klein, &quot;Kinetic Isotope Effects in the Reaction between Atomic Chlorine and Molecular Hydrogen. Tunnel Coefficients of the Hydrogen Atom through an Asymmetric Potential Barrier&quot;, J. Chem. Phys. 44, 3617-3626 (1966).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>ClH<sub>2</sub>O</strong></td><td><a href="src/ClH2O/ClH2O_PIPNN.f90"><code>ClH2O_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>J. Li, R. Dawes, and H. Guo, &quot;Kinetic and dynamic studies of the Cl(2Pu) + H2O(X1A1) → HCl (X1S+) + OH(X2P) reaction on an ab initio based full-dimensional global potential energy surface of the groundelectronic state of ClH2O&quot;, J. Chem. Phys., 139, 074302 (2013). J. Li, H. Song, H. Guo, &quot;Insights into the bond-selective reaction of Cl + HOD (nOH) → HCl + OD”, Phys. Chem. Chem. Phys., 17, 4259-4267 (2015).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="3" valign="top"><strong>ClH<sub>2</sub><sup>+</sup></strong></td><td><a href="src/ClH2p/ClH2p_CCSDT_F12_2023.f90"><code>ClH2p_CCSDT_F12_2023</code></a></td><td><details><summary>Coupled-cluster polynomial potential</summary>K. M. R. Afansounoudji, R. Issa, K. Sodoga, and D. Lauvergnat,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ClH2p/ClH2p_Botschwina_CEPA1_1988.f90"><code>ClH2p_Botschwina_<br>CEPA1_1988</code></a></td><td><details><summary>Spectroscopic polynomial potential</summary>P. Botschwina, J. Chem. Soc., Faraday Trans. 2 84, 1263-1276 (1988)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/ClH2p/ClH2p_Botschwina_CEPA1_Corrected_1988.f90"><code>ClH2p_Botschwina_<br>CEPA1_Corrected_1988</code></a></td><td><details><summary>Spectroscopic polynomial potential</summary>P. Botschwina, J. Chem. Soc., Faraday Trans. 2 84, 1263-1276 (1988)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>ClH<sub>4</sub>N</strong></td><td><a href="src/ClH4N/NH3_HCl_FI_NN_2026.f90"><code>NH3_HCl_FI_NN_2026</code></a></td><td><details><summary>Fundamental-invariant neural-network potential</summary>wsmrt33/NH3-HCl_hydrate_<br>PES release,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>ClH<sub>6</sub>NO</strong></td><td><a href="src/ClH6NO/NH3_HCl_H2O_FI_NN_2026.f90"><code>NH3_HCl_H2O_FI_NN_2026</code></a></td><td><details><summary>Fundamental-invariant neural-network potential</summary>wsmrt33/NH3-HCl_hydrate_<br>PES release,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>ClNH<sub>3</sub></strong></td><td><a href="src/ClNH3/ClNH3_VBMM.f90"><code>ClNH3_VBMM</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>M. Monge-Palacios, C. Rangel, J. C. Corchado, and J. Espinosa-Garcia, &quot;Analytical potential energy surface for the reaction with intermediate complexes NH3 + Cl → NH2 + HCl: Application to the kinetics study&quot;, Int. J. Quantum Chem. 112, 1887-1903 (2012).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="3" valign="top"><strong>CNH</strong></td><td><a href="src/CNH/CNH_Makhnev_2018.f90"><code>CNH_Makhnev_2018</code></a></td><td><details><summary>HCN ⇌ HNC isomerization on the corrected global MRCI potential</summary>Makhnev et al., J. Phys. Chem. A 122, 1326 (2018), doi:10.1021/acs.jpca.7b1<br>0483</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/CNH/CNH_VQZANOplus_2001.f90"><code>CNH_VQZANOplus_2001</code></a></td><td><details><summary>HCN–HNC isomerization potential</summary>T. van Mourik et al., J. Chem. Phys. 115, 3706 (2001), doi:10.1063/1.1383586</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/CNH/CNH_Murrell_1982.f90"><code>CNH_Murrell_1982</code></a></td><td><details><summary>Extended-Rydberg many-body potential<br>HCN to HNC isomerization with analytic Cartesian gradients</summary>J. N. Murrell, S. Carter, and L. O. Halonen,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="3" valign="top"><strong>CNO</strong></td><td><a href="src/CNO/CNO_2Ap_RKHS_2018.f90"><code>CNO_2Ap_RKHS_2018</code></a></td><td><details><summary>RKHS-fitted potential</summary>D. Koner, R. J. Bemish, and M. Meuwly,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/CNO/CNO_2App_RKHS_2018.f90"><code>CNO_2App_RKHS_2018</code></a></td><td><details><summary>RKHS-fitted potential</summary>D. Koner, R. J. Bemish, and M. Meuwly,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/CNO/CNO_4App_RKHS_2018.f90"><code>CNO_4App_RKHS_2018</code></a></td><td><details><summary>RKHS-fitted potential</summary>D. Koner, R. J. Bemish, and M. Meuwly,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="5" valign="top"><strong>CO<sub>2</sub></strong></td><td><a href="src/CO2/CO2_1Ap_RKHS.f90"><code>CO2_1Ap_RKHS</code></a></td><td><details><summary>RKHS-fitted potential</summary>J. C. San Vicente Veliz et al., PCCP 23, 11251 (2021)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/CO2/CO2_1App_RKHS.f90"><code>CO2_1App_RKHS</code></a></td><td><details><summary>RKHS-fitted potential</summary>J. C. San Vicente Veliz et al., PCCP 23, 11251 (2021)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/CO2/CO2_21Ap_RKHS.f90"><code>CO2_21Ap_RKHS</code></a></td><td><details><summary>RKHS-fitted potential</summary>J. C. San Vicente Veliz et al., PCCP 23, 11251 (2021)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/CO2/CO2_3Ap_RKHS.f90"><code>CO2_3Ap_RKHS</code></a></td><td><details><summary>RKHS-fitted potential</summary>J. C. San Vicente Veliz et al., PCCP 23, 11251 (2021)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/CO2/CO2_3App_RKHS.f90"><code>CO2_3App_RKHS</code></a></td><td><details><summary>RKHS-fitted potential</summary>J. C. San Vicente Veliz et al., PCCP 23, 11251 (2021)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>CO<sub>2</sub>CO</strong></td><td><a href="src/CO2CO/CO2CO_FINN_2025.f90"><code>CO2CO_FINN_2025</code></a></td><td><details><summary>Fundamental-invariant neural-network potential</summary>Y. Feng et al., Chin. J. Chem. Phys. 38, 875--883 (2025)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>C<sub>2</sub>O<sub>2</sub></strong></td><td><a href="src/COCO/COCO_PIPNN.f90"><code>COCO_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>J. Chen, J. Li, J. M. Bowman, and H. Guo, &quot;Energy transfer between vibrationally excited carbon monoxide based on a highly accurate six-dimensional potential energy surface&quot;, J. Chem. Phys. 153, 054310 (2020).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>CS<sub>2</sub></strong></td><td><a href="src/CS2/CS2_Ames1_2024.f90"><code>CS2_Ames1_2024</code></a></td><td><details><summary>Analytic potential<br>Ground-state spectroscopic surface in C-S-S atom order.</summary>X. Huang et al., Astrophys. J. Suppl. Ser. 272, 17 (2024)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>D<sub>2</sub>CO–H<sub>2</sub></strong></td><td><a href="src/D2CO_H2/D2CO_H2_VLM_2026.f90"><code>D2CO_H2_VLM_2026</code></a></td><td><details><summary>Analytic potential</summary>P. Pirlot Jankowiak et al., A&amp;A (2026), doi:10.1051/0004-6361/20<br>2660504</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="2" valign="top"><strong>F<sub>2</sub>H</strong></td><td><a href="src/F2H/F2H_LEPS_JOT_1972.f90"><code>F2H_LEPS_JOT_1972</code></a></td><td><details><summary>LEPS reactive potential</summary>N. Jonathon, S. Okuda, and D. Timlin, &quot;Initial vibrational energy distributions determined by infra-red chemiluminescence&quot;, Mol. Phys. 24, 1143-1164 (1972).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/F2H/F2H_LEPS_KNPRY_1966.f90"><code>F2H_LEPS_KNPRY_1966</code></a></td><td><details><summary>LEPS reactive potential</summary>P. J. Kuntz, E. M. Nemth, J. C. Polanyi, S. D. Rosner, and C. E. Young, &quot;Energy Distribution Among Products of Exothermic Reactions. II. Repulsive, Mixed, and Attractive Energy Release&quot;, J. Chem. Phys. 44, 1168-1184 (1966).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="3" valign="top"><strong>F<sub>2</sub>H<sub>2</sub></strong></td><td><a href="src/F2H2/F2H2_GEN_S2_1996.f90"><code>F2H2_GEN_S2_1996</code></a></td><td><details><summary>General analytic potential</summary>W. C. Necoechea, D. G. Truhlar, &quot;An improved potential energy surface for the degenerate rearrangement of (HF)2&quot;, Chem. Phys. Lett. 248, 182-188 (1996). M. Quack, and M. A. Suhm, &quot;Potential energy surface and energy levels of (HF)2 and its D isotopomers&quot;, Mol. Phys. 69, 791-801 (1990).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/F2H2/F2H2_GEN_SQSBDE_1995.f90"><code>F2H2_GEN_SQSBDE_1995</code></a></td><td><details><summary>General analytic potential</summary>M. Quack, and M. A. Suhm, &quot;Potential energy surface and energy levels of (HF)2 and its D isotopomers&quot;, Mol. Phys. 69, 791-801 (1990). M. Kofranek, H. Lischka, and A. Karpfen, &quot;Coupled pair functional study on the hydrogen fluoride dimer. I. Energy surface and characterization of stationary points&quot;, Chem. Phys. Lett. 121, 137-153 (1988). W. Rijks, P. E. S. Wormer, &quot;Correlated van der Waals coefficients. II. Dimers consisting of CO, HF, H2O, and NH3&quot;, J. Chem. Phys. 90, 6507-6519 (1989).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/F2H2/F2H2_GEN_JBKKL_1990.f90"><code>F2H2_GEN_JBKKL_1990</code></a></td><td><details><summary>General analytic potential</summary>R. Jensen, P. R. Bunker, A. Karpfen, M. Kofranek, and H. Lischka, &quot;An ab initio calculation of the intramolecular stretching spectra for the HF dimer and its D‐substituted isotopic species&quot;, J. Chem. Phys. 93, 6266-6280 (1990).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="26" valign="top"><strong>FH<sub>2</sub></strong></td><td><a href="src/FH2/FH2_SW_1996.f90"><code>FH2_SW_1996</code></a></td><td><details><summary>Stark–Werner fluorine–hydrogen abstraction potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>K. Stark and H.-J. Werner, J. Chem. Phys. 104, 6515 (1996).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/FH2/FH2_GEN_5SECCOG1_1993.f90"><code>FH2_GEN_5SECCOG1_1993</code></a></td><td><details><summary>General analytic potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>S. L. Mielke, G. C. Lynch, D. G. Truhlar, and D. W. Schwenke, &quot;A more accurate potential energy surface and quantum mechanical cross section calculations for the F+ H2 reaction&quot;, Chem. Phys. Lett. 213, 10-16 (1993).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_GEN_5SECCOG2_1993.f90"><code>FH2_GEN_5SECCOG2_1993</code></a></td><td><details><summary>General analytic potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>S. L. Mielke, G. C. Lynch, D. G. Truhlar, and D. W. Schwenke, &quot;A more accurate potential energy surface and quantum mechanical cross section calculations for the F+ H2 reaction&quot;, Chem. Phys. Lett. 213, 10-16 (1993).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_GEN_5SECCOG3_1993.f90"><code>FH2_GEN_5SECCOG3_1993</code></a></td><td><details><summary>General analytic potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>S. L. Mielke, G. C. Lynch, D. G. Truhlar, and D. W. Schwenke, &quot;A more accurate potential energy surface and quantum mechanical cross section calculations for the F+ H2 reaction&quot;, Chem. Phys. Lett. 213, 10-16 (1993).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_GEN_5SECG1_1993.f90"><code>FH2_GEN_5SECG1_1993</code></a></td><td><details><summary>General analytic potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>S. L. Mielke, G. C. Lynch, D. G. Truhlar, and D. W. Schwenke, &quot;A more accurate potential energy surface and quantum mechanical cross section calculations for the F+ H2 reaction&quot;, Chem. Phys. Lett. 213, 10-16 (1993).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_GEN_5SECG2_1993.f90"><code>FH2_GEN_5SECG2_1993</code></a></td><td><details><summary>General analytic potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>S. L. Mielke, G. C. Lynch, D. G. Truhlar, and D. W. Schwenke, &quot;A more accurate potential energy surface and quantum mechanical cross section calculations for the F+ H2 reaction&quot;, Chem. Phys. Lett. 213, 10-16 (1993).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_GEN_5SECG3_1993.f90"><code>FH2_GEN_5SECG3_1993</code></a></td><td><details><summary>General analytic potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>S. L. Mielke, G. C. Lynch, D. G. Truhlar, and D. W. Schwenke, &quot;A more accurate potential energy surface and quantum mechanical cross section calculations for the F+ H2 reaction&quot;, Chem. Phys. Lett. 213, 10-16 (1993).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_GEN_5SECGM4_1993.f90"><code>FH2_GEN_5SECGM4_1993</code></a></td><td><details><summary>General analytic potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>S. L. Mielke et al., Chem. Phys. Lett. 213, 10 (1993)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_GEN_5SECS1_1993.f90"><code>FH2_GEN_5SECS1_1993</code></a></td><td><details><summary>General analytic potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>S. L. Mielke, G. C. Lynch, D. G. Truhlar, and D. W. Schwenke, &quot;A more accurate potential energy surface and quantum mechanical cross section calculations for the F+ H2 reaction&quot;, Chem. Phys. Lett. 213, 10-16 (1993).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_GEN_5SECS2_1993.f90"><code>FH2_GEN_5SECS2_1993</code></a></td><td><details><summary>General analytic potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>S. L. Mielke, G. C. Lynch, D. G. Truhlar, and D. W. Schwenke, &quot;A more accurate potential energy surface and quantum mechanical cross section calculations for the F+ H2 reaction&quot;, Chem. Phys. Lett. 213, 10-16 (1993).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_GEN_5SECS3_1993.f90"><code>FH2_GEN_5SECS3_1993</code></a></td><td><details><summary>General analytic potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>S. L. Mielke, G. C. Lynch, D. G. Truhlar, and D. W. Schwenke, &quot;A more accurate potential energy surface and quantum mechanical cross section calculations for the F+ H2 reaction&quot;, Chem. Phys. Lett. 213, 10-16 (1993).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_GEN_6SEC_1993.f90"><code>FH2_GEN_6SEC_1993</code></a></td><td><details><summary>General analytic potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>S. L. Mielke, G. C. Lynch, D. G. Truhlar, and D. W. Schwenke, &quot;A more accurate potential energy surface and quantum mechanical cross section calculations for the F+ H2 reaction&quot;, Chem. Phys. Lett. 213, 10-16 (1993).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_GEN_5SEC_1991.f90"><code>FH2_GEN_5SEC_1991</code></a></td><td><details><summary>General analytic potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>G. C. Lynch, R. Steckler, D. W. Schwenke, A. J. C. Varandas, D. G. Truhlar, and B. C. Garrett, &quot;Use of scaled external correlation, a double many‐ body expansion, and variational transition state theory to calibrate a potential energy surface for FH2&quot;, J. Chem. Phys. 94, 7136-7419 (1991).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_GEN_5SECW_1991.f90"><code>FH2_GEN_5SECW_1991</code></a></td><td><details><summary>General analytic potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>G. C. Lynch, P. Halvick, M. Zhao, D. G. Truhlar, C.-h. Yu, D. J. Kouri, and D. W. Schwenke, &quot;Converged three‐dimensional quantum mechanical reaction probabilities for the F+H2 reaction on a potential energy surface with realistic entrance and exit channels and comparisons to results for three other surfaces&quot;, J. Chem. Phys. 94, 7150-7158 (1991).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_LEPS_M5_1991.f90"><code>FH2_LEPS_M5_1991</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>J. T. Muckerman, Theor. Chem. Advan. Perspectives 6A, 1 (1981)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_LEPS_NO5_1985.f90"><code>FH2_LEPS_NO5_1985</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>F. B. Brown, R. Steckler, D. W. Schwenke, D. G. Truhlar, and B. C. Garrett, &quot;An improved potential energy surface for F + H2 → HF + H and H + H′F → HF + H′&quot;, J. Chem. Phys. 82, 188-201 (1985).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_LEPS_NO5a_1985.f90"><code>FH2_LEPS_NO5a_1985</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>F. B. Brown, R. Steckler, D. W. Schwenke, D. G. Truhlar, and B. C. Garrett, &quot;An improved potential energy surface for F + H2 → HF + H and H + H′F → HF + H′&quot;, J. Chem. Phys. 82, 188-201 (1985).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_LEPS_NO5b_1985.f90"><code>FH2_LEPS_NO5b_1985</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>F. B. Brown, R. Steckler, D. W. Schwenke, D. G. Truhlar, and B. C. Garrett, &quot;An improved potential energy surface for F + H2 → HF + H and H + H′F → HF + H′&quot;, J. Chem. Phys. 82, 188-201 (1985).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_LEPS_NO5z_1985.f90"><code>FH2_LEPS_NO5z_1985</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>F. B. Brown, R. Steckler, D. W. Schwenke, D. G. Truhlar, and B. C. Garrett, &quot;An improved potential energy surface for F + H2 → HF + H and H + H′F → HF + H′&quot;, J. Chem. Phys. 82, 188-201 (1985).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_LEPS_NO1_1984.f90"><code>FH2_LEPS_NO1_1984</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>D. G. Truhlar, B. C. Garrett, and N. C. Blais, &quot;Two new potential energy surfaces for the F+H2 reaction&quot;, J. Chem. Phys. 80, 232-240 (1984).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_LEPS_NO2_1984.f90"><code>FH2_LEPS_NO2_1984</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>D. G. Truhlar, B. C. Garrett, and N. C. Blais, &quot;Two new potential energy surfaces for the F+H2 reaction&quot;, J. Chem. Phys. 80, 232-240 (1984).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_LEPS_NO2a_1984.f90"><code>FH2_LEPS_NO2a_1984</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>D. G. Truhlar, B. C. Garrett, and N. C. Blais, &quot;Two new potential energy surfaces for the F+H2 reaction&quot;, J. Chem. Phys. 80, 232-240 (1984).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_LEPS_NO3_1984.f90"><code>FH2_LEPS_NO3_1984</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>D. G. Truhlar, B. C. Garrett, and N. C. Blais, &quot;Two new potential energy surfaces for the F+H2 reaction&quot;, J. Chem. Phys. 80, 232-240 (1984).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_LEPS_NO4_1984.f90"><code>FH2_LEPS_NO4_1984</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>D. G. Truhlar, B. C. Garrett, and N. C. Blais, &quot;Two new potential energy surfaces for the F+H2 reaction&quot;, J. Chem. Phys. 80, 232-240 (1984).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_LEPS_SK_1980.f90"><code>FH2_LEPS_SK_1980</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>G. C. Schatz, and A. Kuppermann, &quot;Vibrational deactivation on chemically reactive potential surfaces: An exact quantum study of a low barrier collinear model of H + FH, D + FD, H + FD and D + FH&quot;, J. Chem. Phys. 72, 2737-2743 (1980).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/FH2/FH2_LEPS_M5SK_1966.f90"><code>FH2_LEPS_M5SK_1966</code></a></td><td><details><summary>LEPS reactive potential<br>Hydrogen abstraction, F + H₂ → HF + H</summary>P. J. Kuntz, E. M. Nemth, J. C. Polanyi, S. D. Rosner, and C. E. Young, &quot;Energy Distribution Among Products of Exothermic Reactions. II. Repulsive, Mixed, and Attractive Energy Release&quot;, J. Chem. Phys. 44, 1168-1184 (1966).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="2" valign="top"><strong>FH<sub>2</sub>O</strong></td><td><a href="src/FH2O/FH2O_PIPNN.f90"><code>FH2O_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>J. Li, R. Dawes, and H. Guo, &quot;An ab initio based full-dimensional global potential energy surface for FH2O(X2A&#x27;) and dynamics for the F + H2O → HF + HO reaction&quot;, J. Chem. Phys. 137, 094304 (2012).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/FH2O/FH2O_SOC_PIPNN.f90"><code>FH2O_SOC_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>J. Li, B. Jiang, and H. Guo, &quot;Spin-orbit corrected full-dimensional potential energy surfaces for the two lowest-lying electronic states of FH2O and dynamics for the F + H2O → HF + OH reaction&quot;, J. Chem. Phys. 138, 074309 (2013).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>FHF<sup>−</sup></strong></td><td><a href="src/FHFm/FHFm_CM_2016.f90"><code>FHFm_CM_2016</code></a></td><td><details><summary>Bifluoride proton-transfer and dissociation potential<br>Bifluoride proton-transfer surface of Cornaton and Marquardt</summary>10.1021/acs.jpca.6b05325</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>FNH<sub>3</sub></strong></td><td><a href="src/FNH3/FNH3_FI_NN_2019.f90"><code>FNH3_FI_NN_2019</code></a></td><td><details><summary>Fluorine–ammonia hydrogen abstraction potential</summary>L. Tian, Y. Zhu, H. Song and M. Yang, PCCP 21, 11385 (2019), doi:10.1039/C9CP02113B</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>GeH<sub>4</sub>OH</strong></td><td><a href="src/GeH4OH/GeH4OH_VBMM.f90"><code>GeH4OH_VBMM</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>J. Espinosa-Garcia, C. Rangel, J. C. Corchado, &quot;Rate constant calculations of the GeH4 + OH/OD → GeH3 + H2O/HOD reactions using an ab initio based full-dimensional potential energy surface&quot;, Phys. Chem. Chem. Phys. 18, 16941-16949 (2016).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>GeH<sub>5</sub></strong></td><td><a href="src/GeH5/GeH5_LEPS.f90"><code>GeH5_LEPS</code></a></td><td><details><summary>LEPS reactive potential</summary>J. Espinosa-Garcia, &quot;Analytical potential energy surface for the GeH4 + H → GeH3 + H2 reaction: Thermal and vibrational-state selected rate constants and kinetic isotope effects&quot;, J. Chem. Phys. 111, 9330-9336 (1999).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>2</sub>·(H<sub>2</sub>O)<sub>20</sub></strong></td><td><a href="src/H2_H2O20/H2_H2O20_SPCE_2005.f90"><code>H2_H2O20_SPCE_2005</code></a></td><td><details><summary>Analytic potential</summary>S. Alavi, J. A. Ripmeester, and D. D. Klug,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>2</sub>BN</strong></td><td><a href="src/H2BN/H2BN_Ortho_PIPNN_2025.f90"><code>H2BN_Ortho_PIPNN_2025</code></a></td><td><details><summary>PIP neural-network potential</summary>Kuravax/pes_bnplush2_sit<br>especific release (2025)</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>2</sub>CO</strong></td><td><a href="src/H2CO/H2CO_PIP.f90"><code>H2CO_PIP</code></a></td><td><details><summary>Permutationally invariant polynomial potential</summary>X. Wang, P. L. Houston, and J. M. Bowman, &quot;A new (multi-reference configuration interaction) potential energy surface for H2CO and preliminary studies of roaming&quot;, Phil. Trans. Roy. Soc. A375, 20160194 (2016).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>2</sub>Ni</strong></td><td><a href="src/H2Ni/H2Ni_LD_LEPS_1986.f90"><code>H2Ni_LD_LEPS_1986</code></a></td><td><details><summary>H₂ dissociative adsorption on rigid Ni(100), Lee–DePristo potential</summary>doi:10.1063/1.450889</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>2</sub>NSi</strong></td><td><a href="src/H2NSi/H2NSi_RCCSDT_F12a_2011.f90"><code>H2NSi_RCCSDT_F12a_2011</code></a></td><td><details><summary>Coupled-cluster polynomial potential</summary>D. Lauvergnat, M. L. Senent, L. Jutier, and M. Hochlaf,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="6" valign="top"><strong>H<sub>2</sub>O</strong></td><td><a href="src/H2O/H2O_HOT_WAT_2020.f90"><code>H2O_HOT_WAT_2020</code></a></td><td><details><summary>Spectroscopic potential</summary>E. K. Conway et al., Atmos. Chem. Phys. 20, 10015-10027 (2020).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/H2O/H2O_PES15K_2018.f90"><code>H2O_PES15K_2018</code></a></td><td><details><summary>Spectroscopic potential</summary>I. I. Mizus et al., Phil. Trans. R. Soc. A 376, 20170149 (2018).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/H2O/H2O_POKAZATEL_2018.f90"><code>H2O_POKAZATEL_2018</code></a></td><td><details><summary>Spectroscopic water potential (original 2018 evaluator unavailable)</summary>O. L. Polyansky et al., doi:10.1093/mnras/sty187<br>7</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/H2O/H2O_PS_1997.f90"><code>H2O_PS_1997</code></a></td><td><details><summary>H₂O ⇌ OH + H, Partridge–Schwenke empirical monomer potential</summary>H. Partridge and D. W. Schwenke, J. Chem. Phys. 106, 4618 (1997), doi:10.1063/1.473987</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/H2O/H2O_PJT_1996.f90"><code>H2O_PJT_1996</code></a></td><td><details><summary>Analytic potential</summary>O. L. Polyansky, P. Jensen, and J. Tennyson,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/H2O/H2O_ESA_1988.f90"><code>H2O_ESA_1988</code></a></td><td><details><summary>First-band H₂O photodissociation to H + OH, Engel–Schinke–Staemmler A-state potential<br>Engel-Schinke-Staemmler A-state water photodissociation surface</summary>V. Engel, R. Schinke and V. Staemmler, J. Chem. Phys. 88, 129 (1988), doi:10.1063/1.454645</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="2" valign="top"><strong>H<sub>2</sub>O<sub>2</sub></strong></td><td><a href="src/H2O2/H2O2_APTY_2016.f90"><code>H2O2_APTY_2016</code></a></td><td><details><summary>Hydrogen peroxide torsional isomerization (APTY) potential<br>Hydrogen peroxide torsional isomerization</summary>Al-Refaie et al., doi:10.1093/mnras/stw129<br>5</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/H2O2/H2O2_GEN_1998.f90"><code>H2O2_GEN_1998</code></a></td><td><details><summary>General analytic potential</summary>J. Koput, S. Carter, N. C. Handy, &quot;Potential Energy Surface and Vibrational- Rotational Energy Levels of Hydrogen Peroxide&quot;, J. Phys. Chem. A 102, 6325-6330 (1998).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>2</sub>OBr</strong></td><td><a href="src/H2OBr/H2OBr_PIP.f90"><code>H2OBr_PIP</code></a></td><td><details><summary>OH + HBr → H₂O + Br hydrogen abstraction</summary>A. G. S. de Oliveira-Filho, F. R. Ornellas, and J. M. Bowman &quot;Quasiclassical Trajectory Calculations of the Rate Constant of the OH + HBr → Br + H2O Reaction Using a Full-Dimensional AbInitio Potential Energy Surface Over the Temperature Range 5 to 500 K&quot;, J. Phys. Chem. Lett. 5, 706-712 (2014).</details></td><td align="center">1</td><td>Energy, numerical gradient</td></tr>
<tr><td rowspan="2" valign="top"><strong>H<sub>2</sub>S</strong></td><td><a href="src/H2S/H2S_AYT2_2016.f90"><code>H2S_AYT2_2016</code></a></td><td><details><summary>Spectroscopic potential</summary>A. A. A. Azzam et al., MNRAS 460, 4063 (2016), doi:10.1093/mnras/stw113<br>3</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/H2S/H2S_Yuan_2015.f90"><code>H2S_Yuan_2015</code></a></td><td><details><summary>S(¹D) + H₂ → SH + H on the singlet surface</summary>J. Yuan et al., DOI 10.1038/srep14594</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>2</sub>SiN</strong></td><td><a href="src/H2SiN/H2SiN_RCCSDT_F12a_2011.f90"><code>H2SiN_RCCSDT_F12a_2011</code></a></td><td><details><summary>Coupled-cluster polynomial potential</summary>D. Lauvergnat, M. L. Senent, L. Jutier, and M. Hochlaf,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>2</sub>S<sup>+</sup></strong></td><td><a href="src/H2Sp/H2Sp_2QApp_NN_2025_DPEM.f90"><code>H2Sp_2QApp_NN_2025_<br>DPEM</code></a></td><td><details><summary>Neural-network diabatic representation<br>Two-state diabatic matrix for H2S+ photodissociation dynamics</summary>J. Phys. Chem. A (2025), doi:10.1021/acs.jpca.5c0<br>0013</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td rowspan="11" valign="top"><strong>H<sub>3</sub></strong></td><td><a href="src/H3/H3_GEN_BH_2009.f90"><code>H3_GEN_BH_2009</code></a></td><td><details><summary>General analytic potential<br>Hydrogen atom exchange, H + H₂ → H₂ + H</summary>S. L. Mielke, D. W. Schwenke, G. C. Schatz, B. C. Garrett, and K. A. Peterson, &quot;Functional Representation for the Born−Oppenheimer Diagonal Correction and Born−Huang Adiabatic Potential Energy Surfaces for Isotopomers of H3&quot;, J. Phys. Chem. A 113, 4479-4488 (2009).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/H3/H3_GEN_A2_2002.f90"><code>H3_GEN_A2_2002</code></a></td><td><details><summary>General analytic potential<br>Hydrogen atom exchange, H + H₂ → H₂ + H</summary>S. L. Mielke, B. C. Garrett, and K. A. Peterson, &quot;A hierarchical family of global analytic Born– Oppenheimer potential energy surfaces for the H + H2 reaction ranging in quality from double-zeta to the complete basis set limit&quot;, J. Chem. Phys. 116, 4142-4161 (2002).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/H3/H3_GEN_A3_2002.f90"><code>H3_GEN_A3_2002</code></a></td><td><details><summary>General analytic potential<br>Hydrogen atom exchange, H + H₂ → H₂ + H</summary>S. L. Mielke, B. C. Garrett, and K. A. Peterson, &quot;A hierarchical family of global analytic Born– Oppenheimer potential energy surfaces for the H + H2 reaction ranging in quality from double-zeta to the complete basis set limit&quot;, J. Chem. Phys. 116, 4142-4161 (2002).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/H3/H3_GEN_A4_2002.f90"><code>H3_GEN_A4_2002</code></a></td><td><details><summary>General analytic potential<br>Hydrogen atom exchange, H + H₂ → H₂ + H</summary>S. L. Mielke, B. C. Garrett, and K. A. Peterson, &quot;A hierarchical family of global analytic Born– Oppenheimer potential energy surfaces for the H + H2 reaction ranging in quality from double-zeta to the complete basis set limit&quot;, J. Chem. Phys. 116, 4142-4161 (2002).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/H3/H3_GEN_CCI_2002.f90"><code>H3_GEN_CCI_2002</code></a></td><td><details><summary>General analytic potential<br>Hydrogen atom exchange, H + H₂ → H₂ + H</summary>S. L. Mielke, B. C. Garrett, and K. A. Peterson, &quot;A hierarchical family of global analytic Born– Oppenheimer potential energy surfaces for the H + H2 reaction ranging in quality from double-zeta to the complete basis set limit&quot;, J. Chem. Phys. 116, 4142-4161 (2002).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/H3/H3_GEN_BKMP3_1996.f90"><code>H3_GEN_BKMP3_1996</code></a></td><td><details><summary>General analytic potential<br>Hydrogen atom exchange, H + H₂ → H₂ + H</summary>A. I. Boothroyd, W. J. Keogh, P. G. Martin, and M. R. Peterson, &quot;A refined H3 potential energy surface&quot;, J. Chem. Phys. 104, 7139-7152 (1996).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/H3/H3_GEN_BKMP_1991.f90"><code>H3_GEN_BKMP_1991</code></a></td><td><details><summary>General analytic potential<br>Hydrogen atom exchange, H + H₂ → H₂ + H</summary>A. I. Boothroyd, W. J. Keogh, P. G. Martin, and M. R. Peterson, &quot;An improved H3 potential energy surface&quot;, J. Chem. Phys. 95, 4343-4359 (1991).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/H3/H3_GEN_DMBE_1987.f90"><code>H3_GEN_DMBE_1987</code></a></td><td><details><summary>Double many-body expansion potential<br>Hydrogen atom exchange, H + H₂ → H₂ + H</summary>A. J. C. Varandas, F. B. Brown, C. A. Mead, D. G. Truhlar, and N. C. Blais, &quot;A double many‐body expansion of the two lowest‐energy potential surfaces and nonadiabatic coupling for H3&quot;, J. Chem. Phys. 86, 6258-6269 (1987).</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/H3/H3_GEN_TK_1984.f90"><code>H3_GEN_TK_1984</code></a></td><td><details><summary>General analytic potential<br>Hydrogen atom exchange, H + H₂ → H₂ + H</summary>D. G. Truhlar, and A. Kuppermann, &quot;Exact and Approximate Quantum Mechanical Reaction Probabilities and Rate Constants for the Collinear H + H2 Reaction&quot;, J. Chem. Phys. 56, 2232-2252 (1972).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/H3/H3_GEN_LSTH_1978.f90"><code>H3_GEN_LSTH_1978</code></a></td><td><details><summary>General analytic potential<br>Hydrogen atom exchange, H + H₂ → H₂ + H</summary>B. Liu, J. Chem. Phys. 58, 1925 (1973); B. Liu and P. Siegbahn,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/H3/H3_GEN_PK2_1964.f90"><code>H3_GEN_PK2_1964</code></a></td><td><details><summary>General analytic potential<br>Hydrogen atom exchange, H + H₂ → H₂ + H</summary>R. N. Porter, M. Karplus, &quot;Potential Energy Surface for H3&quot;, J. Chem. Phys. 40, 1105-1115 (1964).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>3</sub>Cl</strong></td><td><a href="src/H3Cl/H3Cl_PIPNN.f90"><code>H3Cl_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>Q. Yao, M. Morita, C. Xie, N. Balakrishnan, and H. Guo &quot;Globally Accurate Full-Dimensional Potential Energy Surface for H2 + HCl Inelastic Scattering&quot; J. Phys. Chem. A 123, 6578-6586 (2019).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="2" valign="top"><strong>H<sub>3</sub>ClO</strong></td><td><a href="src/H3ClO/H3ClO_PIP_2013.f90"><code>H3ClO_PIP_2013</code></a></td><td><details><summary>Permutationally invariant polynomial potential</summary>J. S. Mancini and J. M. Bowman, J. Chem. Phys. 138, 121102 (2013).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/H3ClO/H3ClO_PIPNN.f90"><code>H3ClO_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>Y. Liu, J. Li, P. M. Felker, Z. Bacic, &quot;HCl–H2O dimer: an accurate full-dimensional potential energy surface and fully coupled quantum calculations of intra- and intermolecular vibrational states and frequency shifts&quot;, Phys. Chem. Chem. Phys. 23, 7101-7114 (2021).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>3</sub>CO<sup>+</sup></strong></td><td><a href="src/H3COp/H3COp_LFC_2010.f90"><code>H3COp_LFC_2010</code></a></td><td><details><summary>H₃⁺ + CO proton-transfer potential</summary>H.-A. Le, T. J. Frankcombe, M. A. Collins, doi:10.1021/jp1060182 (2010).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>3</sub>FO</strong></td><td><a href="src/H3FO/H3FO_Tew_2022.f90"><code>H3FO_Tew_2022</code></a></td><td><details><summary>Analytic potential</summary>D. Viglaska, X.-G. Wang, T. Carrington Jr., and D. P. Tew, J. Mol. Spectrosc. 384, 111587 (2022), doi:10.1016/j.jms.2022.1<br>11587</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>3</sub><sup>−</sup></strong></td><td><a href="src/H3m/H3m_AS_2004.f90"><code>H3m_AS_2004</code></a></td><td><details><summary>Analytic potential</summary>A. N. Panda and N. Sathyamurthy, J. Chem. Phys. 121, 9343 (2004)</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>3</sub>O<sub>2</sub><sup>−</sup></strong></td><td><a href="src/H3O2m/H3O2m_sGDML_2024.f90"><code>H3O2m_sGDML_2024</code></a></td><td><details><summary>Symmetric gradient-domain machine-learning potential</summary>M. Arandhara and S. G. Ramesh, J. Phys. Chem. A 128, 1600-1610 (2024),</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>3</sub>O<sup>+</sup></strong></td><td><a href="src/H3Op/H3Op_eXeL_2020.f90"><code>H3Op_eXeL_2020</code></a></td><td><details><summary>Hydronium umbrella inversion (eXeL) potential<br>Hydronium umbrella inversion</summary>Yurchenko et al., doi:10.1093/mnras/staa20<br>34</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="4" valign="top"><strong>H<sub>3</sub><sup>+</sup></strong></td><td><a href="src/H3p/H3p_MiZATeP_2017.f90"><code>H3p_MiZATeP_2017</code></a></td><td><details><summary>Analytic potential</summary>Mizus et al., MNRAS 468, 1717 (2017)</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/H3p/H3p_KBNN_2002.f90"><code>H3p_KBNN_2002</code></a></td><td><details><summary>Analytic potential</summary>V. G. Ushakov, K. Nobusada, and V. I. Osherov,</details></td><td align="center">3</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/H3p/H3p_UNO_2001.f90"><code>H3p_UNO_2001</code></a></td><td><details><summary>Analytic potential</summary>V. G. Ushakov, K. Nobusada, and V. I. Osherov,</details></td><td align="center">3</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/H3p/H3p_PPKT_Fit2_2000.f90"><code>H3p_PPKT_Fit2_2000</code></a></td><td><details><summary>Global H₃⁺ ground-state potential<br>Switched spectroscopic, many-body and ion-diatom long-range energies.</summary>O. L. Polyansky et al., Mol. Phys. 98, 261 (2000), doi:10.1080/002689700094<br>83290.</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>3</sub>S</strong></td><td><a href="src/H3S/H3S_PIPNN.f90"><code>H3S_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>D. Lu, and J. Li, &quot;Full-dimensional global potential energy surfaces describing abstraction and exchange for the H+H2S reaction&quot; J. Chem. Phys. 145, 014303 (2016).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="2" valign="top"><strong>H<sub>4</sub></strong></td><td><a href="src/H4/H4_PIPNN_2024.f90"><code>H4_PIPNN_2024</code></a></td><td><details><summary>PIP neural-network potential</summary>J. Chem. Theory Comput. (2024), doi:10.1021/acs.jctc.3c0<br>1379</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/H4/H4_BMKP_2002.f90"><code>H4_BMKP_2002</code></a></td><td><details><summary>BMKP global analytic potential</summary>A. I. Boothroyd, P. G. Martin, W. J. Keogh,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>4</sub>O</strong></td><td><a href="src/H4O/H4O_CC_MRCI_PIPNN_2022.f90"><code>H4O_CC_MRCI_PIPNN_2022</code></a></td><td><details><summary>PIP neural-network potential<br>Full-dimensional H2 + H2O hydrogen-exchange surface; atom order H H H H O.</summary>J. Li, Y. Liu, H. Guo, and J. Li, Phys. Chem. Chem. Phys. 24, 27548-27557 (2022)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>4</sub>O<sub>2</sub></strong></td><td><a href="src/H4O2/H4O2_PIP.f90"><code>H4O2_PIP</code></a></td><td><details><summary>Permutationally invariant polynomial potential</summary>X. Huang, B. J. Braams, J. M. Bowman, &quot;Ab Initio Potential Energy and Dipole Moment Surfaces of (H2O)2&quot;, J. Phys. Chem. A 110, 445-451 (2006).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>4</sub>S<sub>2</sub></strong></td><td><a href="src/H4S2/H4S2_CC_PIPNN_2024.f90"><code>H4S2_CC_PIPNN_2024</code></a></td><td><details><summary>PIP neural-network potential<br>Full-dimensional H2S dimer hydrogen-exchange surface; atom order H H H H S S.</summary>F. Deng, Y. Liu, J. Li, and J. Li, Mol. Phys. (2024)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>4</sub>SiCl</strong></td><td><a href="src/H4SiCl/H4SiCl_CC_PIPNN_2022.f90"><code>H4SiCl_CC_PIPNN_2022</code></a></td><td><details><summary>PIP neural-network potential<br>Global Cl + SiH4 abstraction surface; atom order H H H H Si Cl.</summary>X. Xu and J. Li, J. Phys. Chem. A 126, 6456-6466 (2022)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="3" valign="top"><strong>H<sub>5</sub>O<sub>2</sub><sup>+</sup></strong></td><td><a href="src/H5O2p/H5O2p_PIP_2005.f90"><code>H5O2p_PIP_2005</code></a></td><td><details><summary>Permutationally invariant polynomial potential<br>Proton sharing in the protonated water dimer</summary>X. Huang, B. J. Braams, and J. M. Bowman, J. Chem. Phys. 122, 044308 (2005), doi:10.1063/1.1834500</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/H5O2p/H5O2p_PES110K.f90"><code>H5O2p_PES110K</code></a></td><td><details><summary>Zundel ion PES110K proton transfer and dissociation potential<br>Proton sharing in the protonated water dimer</summary>Kotaru et al., doi:10.1021/acs.jpca.5c0<br>7198</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/H5O2p/H5O2p_PES60K.f90"><code>H5O2p_PES60K</code></a></td><td><details><summary>Zundel ion PES60K proton transfer and dissociation potential<br>Proton sharing in the protonated water dimer</summary>Kotaru et al., doi:10.1021/acs.jpca.5c0<br>7198</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>6</sub></strong></td><td><a href="src/H6/H6_paraH2_3B_RKHS_2022.f90"><code>H6_paraH2_3B_RKHS_2022</code></a></td><td><details><summary>RKHS-fitted potential</summary>A. Ibrahim and P.-N. Roy, J. Chem. Phys. 156, 044301 (2022), doi:10.1063/5.0076494</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>7</sub><sup>+</sup></strong></td><td><a href="src/H7p/H7p_PIP.f90"><code>H7p_PIP</code></a></td><td><details><summary>Permutationally invariant polynomial potential</summary>C. Qu, R. Prosmiti, and J. M. Bowman, Theor. Chem. Acc. 132, 1413 (2013)</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>H<sub>8</sub></strong></td><td><a href="src/H8/H8_paraH2_4B_NN_2024.f90"><code>H8_paraH2_4B_NN_2024</code></a></td><td><details><summary>Neural-network potential</summary>A. Ibrahim et al., J. Chem. Phys. 160, 244308 (2024), doi:10.1063/5.0214495</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>HBr</strong></td><td><a href="src/HBr/HBr_VTJ_2008.f90"><code>HBr_VTJ_2008</code></a></td><td><details><summary>HBr photodissociation on the spin-coupled Valero–Truhlar–Jasper potential</summary>J. Phys. Chem. A 112, 5756 (2008), doi:10.1021/jp800738b</details></td><td align="center">12</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>HC<sub>2</sub>O<sub>4</sub><sup>−</sup></strong></td><td><a href="src/HC2O4m/HC2O4m_PIP_2026.f90"><code>HC2O4m_PIP_2026</code></a></td><td><details><summary>Hydrogen oxalate intramolecular proton transfer potential<br>Hydrogen oxalate proton-transfer PIP</summary>10.1063/5.0315917</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>HClOH</strong></td><td><a href="src/HClOH/HClOH_PIPNN.f90"><code>HClOH_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>J. Zuo, B. Zhao, H. Guo, and D. Xie, &quot;A global coupled cluster potential energy surface for HCl + OH ↔ Cl + H2O&quot;, Phys. Chem. Chem. Phys. 19, 9770-9777 (2017).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>HCO</strong></td><td><a href="src/HCO/HCO_Song_2013.f90"><code>HCO_Song_2013</code></a></td><td><details><summary>H + CO association and dissociation potential</summary>L. Song, A. van der Avoird, G. C. Groenenboom, J. Phys. Chem. A 117, 7571 (2013).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>HDCO–H<sub>2</sub></strong></td><td><a href="src/HDCO_H2/HDCO_H2_VLM_2026.f90"><code>HDCO_H2_VLM_2026</code></a></td><td><details><summary>Analytic potential</summary>P. Pirlot Jankowiak et al., A&amp;A (2026), doi:10.1051/0004-6361/20<br>2660504</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>He<sub>4</sub></strong></td><td><a href="src/He4/He4_4B_NA_GP_2023.f90"><code>He4_4B_NA_GP_2023</code></a></td><td><details><summary>Analytic potential</summary>J. Chem. Eng. Data 68 (2023), doi:10.1021/acs.jced.3c0<br>0578</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>HeBeO</strong></td><td><a href="src/HeBeO/HeBeO_Klos_2013.f90"><code>HeBeO_Klos_2013</code></a></td><td><details><summary>Rare-gas--diatom analytic potential</summary>M. Hapka et al., J. Phys. Chem. A 117, 6657--6663 (2013); DOI 10.1021/jp403642j</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>HeCH</strong></td><td><a href="src/HeCH/HeCH_Klos_2015.f90"><code>HeCH_Klos_2015</code></a></td><td><details><summary>Rare-gas--diatom analytic potential</summary>S. Marinakis et al., Phys. Chem. Chem. Phys. 17, 21583--21589 (2015); DOI 10.1039/C5CP02789H</details></td><td align="center">2</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>HeCO</strong></td><td><a href="src/HeCO/HeCO_SAPT_1997.f90"><code>HeCO_SAPT_1997</code></a></td><td><details><summary>Flexible CO–helium interaction potential</summary>T. G. A. Heijmen et al., J. Chem. Phys. 107, 9921 (1997), doi:10.1063/1.475290</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>HeCO<sub>2</sub></strong></td><td><a href="src/HeCO2/HeCO2_MB_PIP_2026.f90"><code>HeCO2_MB_PIP_2026</code></a></td><td><details><summary>Permutationally invariant polynomial potential</summary>He--CO2 supporting data, Zenodo record 22911016 (2026)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="2" valign="top"><strong>HeCrH</strong></td><td><a href="src/HeCrH/HeCrH_Klos_2016_MRCISDQ.f90"><code>HeCrH_Klos_2016_<br>MRCISDQ</code></a></td><td><details><summary>Rare-gas--diatom analytic potential</summary>J. Klos et al., J. Chem. Phys. 145, 214305 (2016); DOI 10.1063/1.4971231</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/HeCrH/HeCrH_Klos_2016_RCCSDT.f90"><code>HeCrH_Klos_2016_RCCSDT</code></a></td><td><details><summary>Rare-gas--diatom analytic potential</summary>J. Klos et al., J. Chem. Phys. 145, 214305 (2016); DOI 10.1063/1.4971231</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>HeH<sub>2</sub>O</strong></td><td><a href="src/HeH2O/HeH2O_SAPT_2002.f90"><code>HeH2O_SAPT_2002</code></a></td><td><details><summary>Rigid-water–helium SAPT interaction potential</summary>Patkowski et al., J. Mol. Struct. THEOCHEM 591, 231 (2002).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="7" valign="top"><strong>HeH<sub>2</sub><sup>+</sup></strong></td><td><a href="src/HeH2p/HeH2p_AP_LR_2024.f90"><code>HeH2p_AP_LR_2024</code></a></td><td><details><summary>H + HeH⁺ ⇌ H₂⁺ + He, long-range corrected Aguado–Paniagua potential<br>H,H,He; zero at complete three-body dissociation.</summary>J. Sahoo et al., J. Chem. Phys. (2024), doi:10.1063/5.0233558</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/HeH2p/HeH2p_ADT_2023_DPEM.f90"><code>HeH2p_ADT_2023_DPEM</code></a></td><td><details><summary>Four-state HeH₂⁺ diabatic matrix diabatic representation</summary>10.1021/acs.jpca.3c01047</details></td><td align="center">4</td><td>Diabatic matrix</td></tr>
<tr><td><a href="src/HeH2p/HeH2p_MP2_RKHS_2023.f90"><code>HeH2p_MP2_RKHS_2023</code></a></td><td><details><summary>RKHS-fitted potential</summary>L. I. Vazquez-Salazar and M. Meuwly,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/HeH2p/HeH2p_FCI_RKHS_2019.f90"><code>HeH2p_FCI_RKHS_2019</code></a></td><td><details><summary>RKHS-fitted potential</summary>D. Koner, J. C. San Vicente Veliz, A. van der Avoird,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/HeH2p/HeH2p_MRCIQ_LR_RKHS_2019.f90"><code>HeH2p_MRCIQ_LR_RKHS_<br>2019</code></a></td><td><details><summary>RKHS-fitted potential</summary>D. Koner, J. C. San Vicente Veliz, A. van der Avoird,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/HeH2p/HeH2p_MTJS_1987.f90"><code>HeH2p_MTJS_1987</code></a></td><td><details><summary>Analytic potential</summary>T. Joseph and N. Sathyamurthy, J. Chem. Phys. 86, 704 (1987)</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/HeH2p/HeH2p_DIM_1976.f90"><code>HeH2p_DIM_1976</code></a></td><td><details><summary>Diatomics-in-molecules potential</summary>W. N. Whitton and P. J. Kurtz, J. Chem. Phys. 64, 3624 (1976)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>HeNO</strong></td><td><a href="src/HeNO/HeNO_Klos_2000.f90"><code>HeNO_Klos_2000</code></a></td><td><details><summary>Rare-gas--diatom analytic potential</summary>J. Klos et al., J. Chem. Phys. 112, 2195 (2000)</details></td><td align="center">2</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>HN<sub>2</sub></strong></td><td><a href="src/HN2/HN2_KSW_1991.f90"><code>HN2_KSW_1991</code></a></td><td><details><summary>Diazenyl decay to H + N₂ on the Koizumi–Schatz–Walch potential</summary>J. Chem. Phys. 95, 4130 (1991), doi:10.1063/1.460768</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="3" valign="top"><strong>HNi</strong></td><td><a href="src/HNi/HNi_EAM7_1998.f90"><code>HNi_EAM7_1998</code></a></td><td><details><summary>Embedded-atom potential</summary>S. E. Wonchoba and D. G. Truhlar, J. Phys. Chem. B 102, 6842 (1998)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/HNi/HNi_EAM6_1996.f90"><code>HNi_EAM6_1996</code></a></td><td><details><summary>Embedded-atom potential</summary>S. E. Wonchoba and D. G. Truhlar, Phys. Rev. B 53, 11222 (1996)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/HNi/HNi_EAM5_1995.f90"><code>HNi_EAM5_1995</code></a></td><td><details><summary>Embedded-atom potential</summary>S. E. Wonchoba, W.-P. Hu, and D. G. Truhlar, Phys. Rev. B 51, 9985 (1995)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>HNNH<sup>+</sup></strong></td><td><a href="src/HNNHp/HNNHp_CC5_2009.f90"><code>HNNHp_CC5_2009</code></a></td><td><details><summary>Coupled-cluster polynomial potential</summary>D. Lauvergnat and M. Hochlaf,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>HNO<sub>2</sub></strong></td><td><a href="src/HNO2/HNO2_Richter_2004.f90"><code>HNO2_Richter_2004</code></a></td><td><details><summary>Analytic potential</summary>F. Richter, M. Hochlaf, P. Rosmus, F. Gatti, and H.-D. Meyer,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>HO<sub>3</sub></strong></td><td><a href="src/HO3/HO3_PIPNN.f90"><code>HO3_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>J. Zuo, Q. Chen, X. Hu, H. Guo, and D. Xie, &quot;Theoretical Investigations of Rate Coefficients for H + O3 and HO2 + O Reactions on a Full-Dimensional Potential Energy Surface&quot;, J. Phys. Chem. A 124, 6427-6437 (2020).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>HOBr</strong></td><td><a href="src/HOBr/HOBr_3App_PIP.f90"><code>HOBr_3App_PIP</code></a></td><td><details><summary>O(³P) + HBr → OH + Br on the triplet A″ RKHS surface</summary>A. G. S. de Oliveira-Filho, F. R. Ornellas, and K. A. Peterson &quot;Accurate ab initio potential energy surfaces for the 3A&quot; and 3A&#x27; electronic states of the O(3P)+HBr system&quot;, J. Chem. Phys. 136, 174316 (2012).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>HOCO·Ar</strong></td><td><a href="src/HOCO_Ar/HOCO_Ar_PIP.f90"><code>HOCO_Ar_PIP</code></a></td><td><details><summary>Permutationally invariant polynomial potential</summary>R. Conte, P. L. Houston, J. M. Bowman, &quot;Communication: A benchmark-quality, full-dimensional ab initio potential energy surface for Ar-HOCO&quot;, J. Chem. Phys. 140, 151101 (2014).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="3" valign="top"><strong>HOO</strong></td><td><a href="src/HOO/HOO_Xie_Guo_Ground_2007.f90"><code>HOO_Xie_Guo_Ground_<br>2007</code></a></td><td><details><summary>H + O₂ ⇌ O + OH on the ground-state HO₂ spline surface</summary>D. Xie et al., DOI 10.1063/1.1944290</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/HOO/HOO_DMBE_IV_1990.f90"><code>HOO_DMBE_IV_1990</code></a></td><td><details><summary>Double many-body expansion potential</summary>M. R. Pastrana, L. A. M. Quintales, J. Brandao,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/HOO/HOO_Xie_Guo_1Delta.f90"><code>HOO_Xie_Guo_1Delta</code></a></td><td><details><summary>Analytic potential</summary>Debasish Koner, HOOlusPES</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>HOPO</strong></td><td><a href="src/HOPO/HOPO_Tew.f90"><code>HOPO_Tew</code></a></td><td><details><summary>Analytic potential</summary>D. P. Tew, released analytic HOPO potential, https://davidtew.uk/pes/</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="6" valign="top"><strong>HX<sub>2</sub></strong></td><td><a href="src/HX2/HX2_ANT_ad_2023.f90"><code>HX2_ANT_ad_2023</code></a></td><td><details><summary>Two-state ANT dynamics benchmark (placeholder X atoms)</summary>ANT 2023.B, doi:10.5281/zenodo.10011<br>563</details></td><td align="center">2</td><td>Energy, NAC</td></tr>
<tr><td><a href="src/HX2/HX2_ANT_ad_2023_DPEM.f90"><code>HX2_ANT_ad_2023_DPEM</code></a></td><td><details><summary>Two-state ANT dynamics benchmark (placeholder X atoms)</summary>ANT 2023.B, doi:10.5281/zenodo.10011<br>563</details></td><td align="center">2</td><td>Diabatic matrix</td></tr>
<tr><td><a href="src/HX2/HX2_ANT_exb_2023.f90"><code>HX2_ANT_exb_2023</code></a></td><td><details><summary>Two-state ANT dynamics benchmark (placeholder X atoms)</summary>ANT 2023.B, doi:10.5281/zenodo.10011<br>563</details></td><td align="center">2</td><td>Energy, NAC</td></tr>
<tr><td><a href="src/HX2/HX2_ANT_exb_2023_DPEM.f90"><code>HX2_ANT_exb_2023_DPEM</code></a></td><td><details><summary>Two-state ANT dynamics benchmark (placeholder X atoms)</summary>ANT 2023.B, doi:10.5281/zenodo.10011<br>563</details></td><td align="center">2</td><td>Diabatic matrix</td></tr>
<tr><td><a href="src/HX2/HX2_ANT_OH_2023.f90"><code>HX2_ANT_OH_2023</code></a></td><td><details><summary>Two-state ANT dynamics benchmark (placeholder X atoms)</summary>ANT 2023.B, doi:10.5281/zenodo.10011<br>563</details></td><td align="center">2</td><td>Energy, NAC</td></tr>
<tr><td><a href="src/HX2/HX2_ANT_OH_2023_DPEM.f90"><code>HX2_ANT_OH_2023_DPEM</code></a></td><td><details><summary>Two-state ANT dynamics benchmark (placeholder X atoms)</summary>ANT 2023.B, doi:10.5281/zenodo.10011<br>563</details></td><td align="center">2</td><td>Diabatic matrix</td></tr>
<tr><td rowspan="3" valign="top"><strong>I<sub>2</sub>H</strong></td><td><a href="src/I2H/I2H_LEPS_KK_1981.f90"><code>I2H_LEPS_KK_1981</code></a></td><td><details><summary>LEPS reactive potential</summary>J. A. Kaye, and A. Kuppermann, &quot;Collinear quantum mechanical probabilities for the I + HI → IH + I reaction using hyperspherical coordinates&quot;, Chem. Phys. Lett. 77, 573-579 (1981).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/I2H/I2H_LEPS_PT1_1971.f90"><code>I2H_LEPS_PT1_1971</code></a></td><td><details><summary>LEPS reactive potential</summary>C. A. Parr, and D. G. Truhlar, &quot;Potential Energy Surfaces for Atom Transfer Reactions Involving Hydrogens and Halogens&quot; J. Phys. Chem. 75, 1844-1860 (1971).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/I2H/I2H_LEPS_PT2_1971.f90"><code>I2H_LEPS_PT2_1971</code></a></td><td><details><summary>LEPS reactive potential</summary>C. A. Parr, and D. G. Truhlar, &quot;Potential Energy Surfaces for Atom Transfer Reactions Involving Hydrogens and Halogens&quot; J. Phys. Chem. 75, 1844-1860 (1971).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="5" valign="top"><strong>IH<sub>2</sub></strong></td><td><a href="src/IH2/IH2_LEPS_PPW1_1974.f90"><code>IH2_LEPS_PPW1_1974</code></a></td><td><details><summary>LEPS reactive potential</summary>D. S. Perry, J. C. Polanyi, and C. W. Wilson, Jr., &quot;Location of energy barriers. VI. The dynamics of endothermic reactions, ab + c&quot;, Chem. Phys. 3, 317-331 (1974).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/IH2/IH2_LEPS_DT1_1971.f90"><code>IH2_LEPS_DT1_1971</code></a></td><td><details><summary>LEPS reactive potential</summary>J. W. Duff, and D. G. Truhlar, &quot;Effect of curvature of the reaction path on dynamic effects in endothermic chemical reactions and product energies in exothermic reactions&quot;, J. Chem. Phys. 62, 2477-2491 (1975).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/IH2/IH2_LEPS_DT2_1971.f90"><code>IH2_LEPS_DT2_1971</code></a></td><td><details><summary>LEPS reactive potential</summary>J. W. Duff, and D. G. Truhlar, &quot;Effect of curvature of the reaction path on dynamic effects in endothermic chemical reactions and product energies in exothermic reactions&quot;, J. Chem. Phys. 62, 2477-2491 (1975).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/IH2/IH2_LEPS_RSPTS_1970.f90"><code>IH2_LEPS_RSPTS_1970</code></a></td><td><details><summary>LEPS reactive potential</summary>L. Raff, L. Stivers, R. N. Porter, D. L. Thompson, and L. B. Sims, &quot;Semiempirical VB Calculation of the (H2I2) Interaction Potential&quot;, J. Chem. Phys. 52, 3449-3457 (1970).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/IH2/IH2_LEPS_KNPRY_1966.f90"><code>IH2_LEPS_KNPRY_1966</code></a></td><td><details><summary>LEPS reactive potential</summary>P. J. Kuntz, E. M. Nemth, J. C. Polanyi, S. D. Rosner, and C. E. Young , &quot;Energy Distribution Among Products of Exothermic Reactions. II. Repulsive, Mixed, and Attractive Energy Release&quot;, J. Chem. Phys. 44, 1168-1184 (1966).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>K<sub>2</sub>Rb<sub>2</sub></strong></td><td><a href="src/K2Rb2/K2Rb2_PIPNN.f90"><code>K2Rb2_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>D. Yang, J. Zuo, J. Huang, X. Hu, R. Dawes, D. Xie, and H. Guo, &quot;A Global Full-Dimensional Potential Energy Surface for theK2Rb2 Complex and Its Lifetime&quot;, J. Phys. Chem. Lett. 11, 2605−2610 (2020).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>KrNO</strong></td><td><a href="src/KrNO/KrNO_Klos_2009.f90"><code>KrNO_Klos_2009</code></a></td><td><details><summary>Rare-gas--diatom analytic potential</summary>B. Wen et al., J. Phys. Chem. A 113, 7366--7375 (2009); DOI 10.1021/jp811513j</details></td><td align="center">2</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>Li<sub>2</sub>H</strong></td><td><a href="src/Li2H/Li2H_Global_MSA_2019.f90"><code>Li2H_Global_MSA_2019</code></a></td><td><details><summary>Global Li + LiH and H + Li₂ reactive potential</summary>M. A. Furudate, D. Hagebaum-Reignier and G.-H. Jeung, Molecules 24, 26 (2019).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="7" valign="top"><strong>LiFH</strong></td><td><a href="src/LiFH/LiFH_LEPS_JHTP1_2002.f90"><code>LiFH_LEPS_JHTP1_2002</code></a></td><td><details><summary>LEPS reactive potential</summary>A. W. Jasper, M. D. Hack, D. G. Truhlar, and P. Piecuch, &quot;Coupled quasidiabatic potential energy surfaces for LiFH&quot; J. Chem. Phys. 116, 8353-8366 (2022).</details></td><td align="center">2</td><td>Energy</td></tr>
<tr><td><a href="src/LiFH/LiFH_LEPS_JHTP1_2002_DPEM.f90"><code>LiFH_LEPS_JHTP1_2002_<br>DPEM</code></a></td><td><details><summary>LEPS reactive diabatic representation</summary>A. W. Jasper, M. D. Hack, D. G. Truhlar, and P. Pie</details></td><td align="center">2</td><td>Diabatic matrix</td></tr>
<tr><td><a href="src/LiFH/LiFH_LEPS_JHTP2_2002.f90"><code>LiFH_LEPS_JHTP2_2002</code></a></td><td><details><summary>LEPS reactive potential</summary>A. W. Jasper, M. D. Hack, D. G. Truhlar, and P. Piecuch, &quot;Coupled quasidiabatic potential energy surfaces for LiFH&quot; J. Chem. Phys. 116, 8353-8366 (2022).</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/LiFH/LiFH_LEPS_JHTP2_2002_DPEM.f90"><code>LiFH_LEPS_JHTP2_2002_<br>DPEM</code></a></td><td><details><summary>LEPS reactive diabatic representation</summary>A. W. Jasper, M. D. Hack, D. G. Truhlar, and P. Pie</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/LiFH/LiFH_LEPS_JHCTP_2001.f90"><code>LiFH_LEPS_JHCTP_2001</code></a></td><td><details><summary>LEPS reactive potential</summary>A. W. Jasper, M. D. Hack, A. Chakraborty, D. G. Truhlar, and P. Piecuch, &quot;Photodissociation of LiFH and NaFH van der Waals complexes: A semiclassical trajectory study&quot;, J. Chem. Phys. 115, 7945-7952 (2001).</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/LiFH/LiFH_LEPS_JHCTP_2001_DPEM.f90"><code>LiFH_LEPS_JHCTP_2001_<br>DPEM</code></a></td><td><details><summary>LEPS reactive diabatic representation</summary>A. W. Jasper, M. D. Hack, A. Chakraborty, D. G. Tru</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/LiFH/LiFH_AP_IITK.f90"><code>LiFH_AP_IITK</code></a></td><td><details><summary>Li + HF ⇌ LiF + H on the Aguado–Paniagua many-body potential</summary>IIT Kanpur, N. Sathyamurthy potential energy surface collection, LiHF_AP.f</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>LiH<sub>2</sub></strong></td><td><a href="src/LiH2/LiH2_Yuan_2015.f90"><code>LiH2_Yuan_2015</code></a></td><td><details><summary>H + LiH → Li + H₂ on the neutral doublet surface</summary>J. Yuan et al., DOI 10.1039/C4CP05352D</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="8" valign="top"><strong>LiH<sub>2</sub><sup>+</sup></strong></td><td><a href="src/LiH2p/LiH2p_1_1Ap_2023.f90"><code>LiH2p_1_1Ap_2023</code></a></td><td><details><summary>LiH₂⁺ hydrogen exchange, first singlet A prime potential</summary>Hernández et al., PCCP (2023), doi:10.1039/D3CP02959J</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/LiH2p/LiH2p_1_1App_2023.f90"><code>LiH2p_1_1App_2023</code></a></td><td><details><summary>LiH₂⁺ hydrogen exchange, first singlet A double prime potential</summary>Hernández et al., PCCP (2023), doi:10.1039/D3CP02959J</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/LiH2p/LiH2p_1_3Ap_2023.f90"><code>LiH2p_1_3Ap_2023</code></a></td><td><details><summary>LiH₂⁺ hydrogen exchange, first triplet A prime potential</summary>Hernández et al., PCCP (2023), doi:10.1039/D3CP02959J</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/LiH2p/LiH2p_1_3App_2023.f90"><code>LiH2p_1_3App_2023</code></a></td><td><details><summary>LiH₂⁺ hydrogen exchange, first triplet A double prime potential</summary>Hernández et al., PCCP (2023), doi:10.1039/D3CP02959J</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/LiH2p/LiH2p_2_1Ap_2023.f90"><code>LiH2p_2_1Ap_2023</code></a></td><td><details><summary>LiH₂⁺ hydrogen exchange, second singlet A prime potential</summary>Hernández et al., PCCP (2023), doi:10.1039/D3CP02959J</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/LiH2p/LiH2p_2_3Ap_2023.f90"><code>LiH2p_2_3Ap_2023</code></a></td><td><details><summary>LiH₂⁺ hydrogen exchange, second triplet A prime potential</summary>Hernández et al., PCCP (2023), doi:10.1039/D3CP02959J</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/LiH2p/LiH2p_Excited_2003.f90"><code>LiH2p_Excited_2003</code></a></td><td><details><summary>Analytic potential</summary>R. Martinazzo et al., J. Chem. Phys. 119, 11241 (2003)</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/LiH2p/LiH2p_Ground_2003.f90"><code>LiH2p_Ground_2003</code></a></td><td><details><summary>Analytic potential</summary>R. Martinazzo et al., J. Chem. Phys. 119, 11241 (2003)</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>LiOH</strong></td><td><a href="src/LiOH/LiOH_Koput_2013.f90"><code>LiOH_Koput_2013</code></a></td><td><details><summary>Ground-state spectroscopic potential</summary>J. Koput, J. Chem. Phys. 138, 234301 (2013); Owens et al., MNRAS 527, 731 (2024).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>C<sub>3</sub>H<sub>4</sub>O<sub>2</sub> (malonaldehyde)</strong></td><td><a href="src/malonaldehyde/malonaldehyde_MHT_2014.f90"><code>malonaldehyde_MHT_2014</code></a></td><td><details><summary>Analytic potential<br>Intramolecular proton transfer</summary>W. Mizukami, S. Habershon, and D. P. Tew, J. Chem. Phys. 141, 144310 (2014)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="10" valign="top"><strong>MCH</strong></td><td><a href="src/MCH/MCHSB_LEPS_ModelSurface.f90"><code>MCHSB_LEPS_<br>ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>A. W. Jasper, and D. G. Truhlar, &quot;Conical intersections and semiclassical trajectories: Comparison to accurate quantum dynamics and analyses of the trajectories&quot;, J. Chem. Phys. 122 044101 (2005).</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/MCH/MCHSB_LEPS_ModelSurface_DPEM.f90"><code>MCHSB_LEPS_<br>ModelSurface_DPEM</code></a></td><td><details><summary>LEPS reactive diabatic representation</summary>A. W. Jasper and D. G. Truhlar, J. Chem. Phys., submitte</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/MCH/MCHSL_LEPS_ModelSurface.f90"><code>MCHSL_LEPS_<br>ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>A. W. Jasper, and D. G. Truhlar, &quot;Conical intersections and semiclassical trajectories: Comparison to accurate quantum dynamics and analyses of the trajectories&quot;, J. Chem. Phys. 122 044101 (2005).</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/MCH/MCHSL_LEPS_ModelSurface_DPEM.f90"><code>MCHSL_LEPS_<br>ModelSurface_DPEM</code></a></td><td><details><summary>LEPS reactive diabatic representation</summary>A. W. Jasper and D. G. Truhlar, J. Chem. Phys., submitte</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/MCH/MCHTL_LEPS_ModelSurface.f90"><code>MCHTL_LEPS_<br>ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>A. W. Jasper, and D. G. Truhlar, &quot;Conical intersections and semiclassical trajectories: Comparison to accurate quantum dynamics and analyses of the trajectories&quot;, J. Chem. Phys. 122 044101 (2005).</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/MCH/MCHTL_LEPS_ModelSurface_DPEM.f90"><code>MCHTL_LEPS_<br>ModelSurface_DPEM</code></a></td><td><details><summary>LEPS reactive diabatic representation</summary>A. W. Jasper and D. G. Truhlar, J. Chem. Phys., submitte</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/MCH/MCHWB_LEPS_ModelSurface.f90"><code>MCHWB_LEPS_<br>ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>A. W. Jasper, and D. G. Truhlar, &quot;Conical intersections and semiclassical trajectories: Comparison to accurate quantum dynamics and analyses of the trajectories&quot;, J. Chem. Phys. 122 044101 (2005).</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/MCH/MCHWB_LEPS_ModelSurface_DPEM.f90"><code>MCHWB_LEPS_<br>ModelSurface_DPEM</code></a></td><td><details><summary>LEPS reactive diabatic representation</summary>A. W. Jasper and D. G. Truhlar, J. Chem. Phys., submitte</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/MCH/MCHWL_LEPS_ModelSurface.f90"><code>MCHWL_LEPS_<br>ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>A. W. Jasper, and D. G. Truhlar, &quot;Conical intersections and semiclassical trajectories: Comparison to accurate quantum dynamics and analyses of the trajectories&quot;, J. Chem. Phys. 122 044101 (2005).</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/MCH/MCHWL_LEPS_ModelSurface_DPEM.f90"><code>MCHWL_LEPS_<br>ModelSurface_DPEM</code></a></td><td><details><summary>LEPS reactive diabatic representation</summary>A. W. Jasper and D. G. Truhlar, J. Chem. Phys., submitte</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td rowspan="6" valign="top"><strong>MXH</strong></td><td><a href="src/MXH/MXHSB_LEPS_ModelSurface.f90"><code>MXHSB_LEPS_<br>ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>Y. L. Volobuev, M. D. Hack, M. S. Topaler, and D. G. Truhlar, &quot;Continuous surface switching: An improved time-dependent self-consistent-field method for nonadiabatic dynamics&quot;, J. Chem. Phys. 112, 9716-9726 (2000).</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/MXH/MXHSB_LEPS_ModelSurface_DPEM.f90"><code>MXHSB_LEPS_<br>ModelSurface_DPEM</code></a></td><td><details><summary>LEPS reactive diabatic representation</summary>Y. L. Volobuev, M. D. Hack, M. S. Topaler, and D. G. Tru</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/MXH/MXHSL_LEPS_ModelSurface.f90"><code>MXHSL_LEPS_<br>ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>Y. L. Volobuev, M. D. Hack, M. S. Topaler, and D. G. Truhlar, &quot;Continuous surface switching: An improved time-dependent self-consistent-field method for nonadiabatic dynamics&quot;, J. Chem. Phys. 112, 9716-9726 (2000).</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/MXH/MXHSL_LEPS_ModelSurface_DPEM.f90"><code>MXHSL_LEPS_<br>ModelSurface_DPEM</code></a></td><td><details><summary>LEPS reactive diabatic representation</summary>Y. L. Volobuev, M. D. Hack, M. S. Topaler, and D. G. Tru</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/MXH/MXHWL_LEPS_ModelSurface.f90"><code>MXHWL_LEPS_<br>ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>Y. L. Volobuev, M. D. Hack, M. S. Topaler, and D. G. Truhlar, &quot;Continuous surface switching: An improved time-dependent self-consistent-field method for nonadiabatic dynamics&quot;, J. Chem. Phys. 112, 9716-9726 (2000).</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/MXH/MXHWL_LEPS_ModelSurface_DPEM.f90"><code>MXHWL_LEPS_<br>ModelSurface_DPEM</code></a></td><td><details><summary>LEPS reactive diabatic representation</summary>Y. L. Volobuev, M. D. Hack, M. S. Topaler, and D. G. Tru</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>N<sub>2</sub>HOC<sup>+</sup></strong></td><td><a href="src/N2HOCp/N2HOCp_PIPNN.f90"><code>N2HOCp_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>Q. Yao, C. Xie, and H. Guo, &quot;Competition between Proton Transfer and Proton Isomerization in the N2 + HOC+ Reaction on an Ab Initio-Based Global Potential Energy Surface&quot; J. Phys. Chem. A 123, 5347-5355 (2019).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="17" valign="top"><strong>N<sub>2</sub>O</strong></td><td><a href="src/N2O/N2O_13_1Ap_2026.f90"><code>N2O_13_1Ap_2026</code></a></td><td>Analytic potential</td><td align="center">13</td><td>Energy</td></tr>
<tr><td><a href="src/N2O/N2O_13_1Ap_AE_2026.f90"><code>N2O_13_1Ap_AE_2026</code></a></td><td>Analytic potential</td><td align="center">13</td><td>Energy</td></tr>
<tr><td><a href="src/N2O/N2O_D2n_2026.f90"><code>N2O_D2n_2026</code></a></td><td><details><summary>Analytic potential<br>Ground-state spectroscopic surface in the N(center)-N-O atom order.</summary>X. Huang and D. W. Schwenke, PCCP (2026)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N2O/N2O_D2nB_2026.f90"><code>N2O_D2nB_2026</code></a></td><td><details><summary>Analytic potential<br>Ground-state spectroscopic surface in the N(center)-N-O atom order.</summary>X. Huang and D. W. Schwenke, PCCP (2026)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N2O/N2O_11_1App_2025.f90"><code>N2O_11_1App_2025</code></a></td><td><details><summary>Analytic potential</summary>Q. Meng, Y. Shu, Z. Varga, D. Zhang, D. G. Truhlar, &quot;Automated Learning of a Dense Manifold of Electronic States and Electronic Energy Transfer and Reactions in Singlet O O Collisions with N2&quot;, Research, 9, 0992 (2026).</details></td><td align="center">11</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N2O/N2O_11_1App_AE_2025.f90"><code>N2O_11_1App_AE_2025</code></a></td><td>Analytic potential</td><td align="center">11</td><td>Energy</td></tr>
<tr><td><a href="src/N2O/N2O_13_1Ap_2025.f90"><code>N2O_13_1Ap_2025</code></a></td><td>Analytic potential</td><td align="center">13</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N2O/N2O_13_1Ap_AE_2025.f90"><code>N2O_13_1Ap_AE_2025</code></a></td><td>Analytic potential</td><td align="center">13</td><td>Energy</td></tr>
<tr><td><a href="src/N2O/N2O_Ames_B1b_2025.f90"><code>N2O_Ames_B1b_2025</code></a></td><td><details><summary>Analytic potential<br>Ground-state spectroscopic surface in the N(center)-N-O atom order.</summary>X. Huang, D. W. Schwenke, and S. Tashkun, JQSRT (2025)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N2O/N2O_Ames1_2023.f90"><code>N2O_Ames1_2023</code></a></td><td><details><summary>Analytic potential<br>Ground-state spectroscopic surface in the N(center)-N-O atom order.</summary>X. Huang, D. W. Schwenke, and T. J. Lee, Mol. Phys. (2023)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N2O/N2O_1Ap_RKHS_2020.f90"><code>N2O_1Ap_RKHS_2020</code></a></td><td><details><summary>RKHS-fitted potential</summary>D. Koner, J. C. San Vicente Veliz, R. J. Bemish, and M. Meuwly, Phys. Chem. Chem. Phys. 22, 18488-18498 (2020).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N2O/N2O_3Ap_RKHS_2020.f90"><code>N2O_3Ap_RKHS_2020</code></a></td><td><details><summary>RKHS-fitted potential</summary>D. Koner, J. C. San Vicente Veliz, R. J. Bemish,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N2O/N2O_3App_RKHS_2020.f90"><code>N2O_3App_RKHS_2020</code></a></td><td><details><summary>RKHS-fitted potential</summary>D. Koner, J. C. San Vicente Veliz, R. J. Bemish,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N2O/N2O_3Ap_PIP.f90"><code>N2O_3Ap_PIP</code></a></td><td><details><summary>Permutationally invariant polynomial potential</summary>W. Lin, Z. Varga, G. Song, Y. Paukku, and D. G. Truhlar, &quot;Potential Energy Surfaces for the N2(X 1Σ) + O(3P) → NO(X 2Π) + N(4S) Reaction&quot;, J. Chem. Phys. 144, 024309 (2016).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N2O/N2O_3Ap_ZV.f90"><code>N2O_3Ap_ZV</code></a></td><td><details><summary>ZV analytic potential<br>Reaction, J. Chem. Phys. 2016, 144, 024309.</summary>W. Lin, Z. Varga, G. Song, Y. Paukku, and D. G. Truhlar, &quot;Potential Energy Surfaces for the N2(X 1Σ) + O(3P) → NO(X 2Π) + N(4S) Reaction&quot;, J. Chem. Phys. 144, 024309 (2016).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N2O/N2O_3App_PIP.f90"><code>N2O_3App_PIP</code></a></td><td><details><summary>Permutationally invariant polynomial potential</summary>W. Lin, Z. Varga, G. Song, Y. Paukku, and D. G. Truhlar, &quot;Potential Energy Surfaces for the N2(X 1Σ) + O(3P) → NO(X 2Π) + N(4S) Reaction&quot;, J. Chem. Phys. 144, 024309 (2016).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N2O/N2O_3App_ZV.f90"><code>N2O_3App_ZV</code></a></td><td><details><summary>ZV analytic potential<br>Reaction, J. Chem. Phys. 2016, 144, 024309.</summary>W. Lin, Z. Varga, G. Song, Y. Paukku, and D. G. Truhlar, &quot;Potential Energy Surfaces for the N2(X 1Σ) + O(3P) → NO(X 2Π) + N(4S) Reaction&quot;, J. Chem. Phys. 144, 024309 (2016).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="2" valign="top"><strong>N<sub>2</sub>O<sub>2</sub></strong></td><td><a href="src/N2O2/N2O2_3A_PIP.f90"><code>N2O2_3A_PIP</code></a></td><td><details><summary>Permutationally invariant polynomial potential</summary>Z. Varga, R. Meana-Pañeda, G. Song, Y. Paukku, and D. G. Truhlar, &quot;Potential energy surface of triplet N2O2&quot; J. Chem. Phys. 144, 024310 (2016).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N2O2/N2O2_3A_ZV.f90"><code>N2O2_3A_ZV</code></a></td><td><details><summary>ZV analytic potential</summary>Z. Varga, R. Meana-Pañeda, G. Song, Y. Paukku, and D. G. Truhlar, &quot;Potential energy surface of triplet N2O2&quot; J. Chem. Phys. 144, 024310 (2016).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>N<sub>2</sub>O<sup>+</sup></strong></td><td><a href="src/N2Op/N2Op_Quartet_PIPNN_2026.f90"><code>N2Op_Quartet_PIPNN_<br>2026</code></a></td><td><details><summary>Quartet N₂O⁺ PIP neural network potential</summary>10.1021/acs.jpca.5c08231</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="3" valign="top"><strong>N<sub>3</sub></strong></td><td><a href="src/N3/N3_4App_RKHS_2024.f90"><code>N3_4App_RKHS_2024</code></a></td><td><details><summary>RKHS-fitted potential</summary>J. Wang, J. C. San Vicente Veliz, and M. Meuwly, J. Phys. Chem. A 128, 8322-8332 (2024).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N3/N3_MBP_2017.f90"><code>N3_MBP_2017</code></a></td><td><details><summary>Many-body polynomial potential</summary>T. K. Mankodi, U. V. Bhandarkar, B. P. Puranik, &quot;Dissociation cross sections for N2+N → 3N and O2+O → 3O using the QCT method&quot;, J. Chem. Phys. 146, 204307 (2017).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/N3/N3_4App_ZV.f90"><code>N3_4App_ZV</code></a></td><td><details><summary>ZV analytic potential</summary>Z. Varga, and D. G. Truhlar, &quot;Potential energy surface for high-energy N + N2 collisions&quot;, Phys. Chem. Chem. Phys. 23, 26273-26284 (2021).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="4" valign="top"><strong>N<sub>3</sub><sup>+</sup></strong></td><td><a href="src/N3p/N3p_CCSDT_F12b_aVQZ_2020.f90"><code>N3p_CCSDT_F12b_aVQZ_<br>2020</code></a></td><td><details><summary>Coupled-cluster polynomial potential</summary>D. Koner, M. Schwilk, S. Patra, E. J. Bieske,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N3p/N3p_CCSDT_F12b_aVTZ_2020.f90"><code>N3p_CCSDT_F12b_aVTZ_<br>2020</code></a></td><td><details><summary>Coupled-cluster polynomial potential</summary>D. Koner, M. Schwilk, S. Patra, E. J. Bieske,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N3p/N3p_MRCISD_aVTZ_2020.f90"><code>N3p_MRCISD_aVTZ_2020</code></a></td><td><details><summary>Analytic potential</summary>D. Koner, M. Schwilk, S. Patra, E. J. Bieske,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N3p/N3p_MRCISD_F12_aVTZ_2020.f90"><code>N3p_MRCISD_F12_aVTZ_<br>2020</code></a></td><td><details><summary>Analytic potential</summary>D. Koner, M. Schwilk, S. Patra, E. J. Bieske,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="6" valign="top"><strong>N<sub>4</sub></strong></td><td><a href="src/N4/N4_1A_MEG2_2020.f90"><code>N4_1A_MEG2_2020</code></a></td><td><details><summary>Analytic potential</summary>J. Li et al., J. Chem. Theory Comput. 16, 4822 (2020)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N4/N4_BDTC_2014.f90"><code>N4_BDTC_2014</code></a></td><td><details><summary>Analytic potential</summary>J. D. Bender, S. Doraiswamy, D. G. Truhlar, and G. V. Candler, &quot;Potential energy surface fitting by a statistically localized, permutationally invariant, local interpolating moving least squares method for the many-body potential: Method and application to N4&quot;, J. Chem. Phys. 140, 054302 (2014).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N4/N4_1A_PIP_2013.f90"><code>N4_1A_PIP_2013</code></a></td><td><details><summary>Permutationally invariant polynomial potential</summary>Y. Paukku, K. R. Yang, Z, Varga, and D. G. Truhlar, &quot;Global ab initio ground-state potential energy surface of N4&quot;, J. Chem. Phys. 139, 044309 (2013).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N4/N4_1A_PIP.f90"><code>N4_1A_PIP</code></a></td><td><details><summary>Permutationally invariant polynomial potential</summary>J. D. Bender, P. Valentini, I. Nompelis, Y. Paukku, Z. Varga, D. G. Truhlar, T. Schwartzentruber, and G. V. Candler, &quot;An improved potential energy surface and multi-temperature quasiclassical trajectory calculations of N2 + N2 dissociation reactions&quot; J. Chem. Phys. 143, 054304 (2015).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N4/N4_1A_PIPNN.f90"><code>N4_1A_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>J. Li, Z. Varga, D. G. Truhlar, and H. Guo, &quot;Many-Body Permutationally Invariant Polynomial Neural Network Potential Energy Surface for N4&quot;, J. Chem. Theory Comput. 16, 4822-4832 (2020).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/N4/N4_1A_ZV.f90"><code>N4_1A_ZV</code></a></td><td><details><summary>ZV analytic potential</summary>J. Li, Z. Varga, D. G. Truhlar, and H. Guo, &quot;Many-Body Permutationally Invariant Polynomial Neural Network Potential Energy Surface for N4&quot;, J. Chem. Theory Comput. 16, 4822-4832 (2020).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>Na<sub>2</sub>Rb<sub>2</sub></strong></td><td><a href="src/Na2Rb2/Na2Rb2_PIPNN_2022.f90"><code>Na2Rb2_PIPNN_2022</code></a></td><td><details><summary>NaRb + NaRb ⇌ Na₂ + Rb₂ exchange potential<br>Sodium-rubidium exchange PIP neural network with two asymptotic channels</summary>10.1021/acs.jpca.2c06438</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="6" valign="top"><strong>NaFH</strong></td><td><a href="src/NaFH/NaFH_LEPS_JHCTP_2001.f90"><code>NaFH_LEPS_JHCTP_2001</code></a></td><td><details><summary>LEPS reactive potential</summary>A. W. Jasper, M. D. Hack, A. Chakraborty, D. G. Truhlar, and P. Piecuch, &quot;Photodissociation of LiFH and NaFH van der Waals complexes: A semiclassical trajectory study&quot;, J. Chem. Phys. 115, 7945-7952 (2001).</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/NaFH/NaFH_LEPS_JHCTP_2001_DPEM.f90"><code>NaFH_LEPS_JHCTP_2001_<br>DPEM</code></a></td><td><details><summary>LEPS reactive diabatic representation</summary>A. W. Jasper, M. D. Hack, A. Chakraborty, D. G. Truhlar</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/NaFH/NaFH_LEPS_TTYPP1_1998.f90"><code>NaFH_LEPS_TTYPP1_1998</code></a></td><td><details><summary>LEPS reactive potential</summary>M. S. Topaler, D. G. Truhlar, X. Y. Chang, P. Piecuch, and J. C. Polanyi, &quot;Potential energy surfaces of NaFH&quot;, J. Chem. Phys. 108, 5349-5377 (1998).</details></td><td align="center">2</td><td>Energy</td></tr>
<tr><td><a href="src/NaFH/NaFH_LEPS_TTYPP1_1998_DPEM.f90"><code>NaFH_LEPS_TTYPP1_1998_<br>DPEM</code></a></td><td>LEPS reactive diabatic representation</td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/NaFH/NaFH_LEPS_TTYPP2_1998.f90"><code>NaFH_LEPS_TTYPP2_1998</code></a></td><td><details><summary>LEPS reactive potential</summary>M. S. Topaler, D. G. Truhlar, X. Y. Chang, P. Piecuch, and J. C. Polanyi, &quot;Potential energy surfaces of NaFH&quot;, J. Chem. Phys. 108, 5349-5377 (1998).</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/NaFH/NaFH_LEPS_TTYPP2_1998_DPEM.f90"><code>NaFH_LEPS_TTYPP2_1998_<br>DPEM</code></a></td><td>LEPS reactive diabatic representation</td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td rowspan="15" valign="top"><strong>NaH<sub>2</sub></strong></td><td><a href="src/NaH2/NaH2_NN_2024.f90"><code>NaH2_NN_2024</code></a></td><td><details><summary>Neural-network potential</summary>Molecules 29, 4871 (2024).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/NaH2/NaH2_LEPS_6_2000.f90"><code>NaH2_LEPS_6_2000</code></a></td><td><details><summary>LEPS reactive potential</summary>Y. L. Volobuev, M. D. Hack, M. S. Topaler, and D. G. Truhlar, &quot;Continuous surface switching: An improved time-dependent self-consistent-field method for nonadiabatic dynamics&quot;, J. Chem. Phys. 112, 9716-9726 (2000).</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/NaH2/NaH2_LEPS_6_2000_DPEM.f90"><code>NaH2_LEPS_6_2000_DPEM</code></a></td><td><details><summary>LEPS reactive diabatic representation</summary>M. D. Hack and D. G. Truhlar, J. Chem. Phys.</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/NaH2/NaH2_LEPS_7L_2000.f90"><code>NaH2_LEPS_7L_2000</code></a></td><td><details><summary>LEPS reactive potential</summary>M. D. Hack, A. W. Jasper, Y. L. Volobuev, D. W. Schwenke, and D. G. Truhlar, &quot;Do Semiclassical Trajectory Theories Provide an Accurate Picture of Radiationless Decay for Systems with Accessible Surface Crossings?&quot;, J. Phy.s Chem. A 104, 217-232 (2000)</details></td><td align="center">2</td><td>Energy</td></tr>
<tr><td><a href="src/NaH2/NaH2_LEPS_7L_2000_DPEM.f90"><code>NaH2_LEPS_7L_2000_DPEM</code></a></td><td><details><summary>LEPS reactive diabatic representation</summary>Unpublished, M. D. Hack and D. G. Truhlar (2000</details></td><td align="center">2</td><td>Diabatic matrix</td></tr>
<tr><td><a href="src/NaH2/NaH2_LEPS_7LD_2000.f90"><code>NaH2_LEPS_7LD_2000</code></a></td><td><details><summary>LEPS reactive potential</summary>M. D. Hack, A. W. Jasper, Y. L. Volobuev, D. W. Schwenke, and D. G. Truhlar, &quot;Do Semiclassical Trajectory Theories Provide an Accurate Picture of Radiationless Decay for Systems with Accessible Surface Crossings?&quot;, J. Phy.s Chem. A 104, 217-232 (2000)</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/NaH2/NaH2_LEPS_7LD_2000_DPEM.f90"><code>NaH2_LEPS_7LD_2000_<br>DPEM</code></a></td><td><details><summary>LEPS reactive diabatic representation</summary>Unpublished, M. D. Hack and D. G. Truhlar (2000)</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/NaH2/NaH2_LEPS_7S_2000.f90"><code>NaH2_LEPS_7S_2000</code></a></td><td><details><summary>LEPS reactive potential</summary>M. D. Hack, A. W. Jasper, Y. L. Volobuev, D. W. Schwenke, and D. G. Truhlar, &quot;Do Semiclassical Trajectory Theories Provide an Accurate Picture of Radiationless Decay for Systems with Accessible Surface Crossings?&quot;, J. Phy.s Chem. A 104, 217-232 (2000)</details></td><td align="center">2</td><td>Energy</td></tr>
<tr><td><a href="src/NaH2/NaH2_LEPS_7S_2000_DPEM.f90"><code>NaH2_LEPS_7S_2000_DPEM</code></a></td><td><details><summary>LEPS reactive diabatic representation</summary>Unpublished, M. D. Hack and D. G. Truhlar (2000)</details></td><td align="center">2</td><td>Diabatic matrix</td></tr>
<tr><td><a href="src/NaH2/NaH2_LEPS_7SD_2000.f90"><code>NaH2_LEPS_7SD_2000</code></a></td><td><details><summary>LEPS reactive potential</summary>M. D. Hack, A. W. Jasper, Y. L. Volobuev, D. W. Schwenke, and D. G. Truhlar, &quot;Do Semiclassical Trajectory Theories Provide an Accurate Picture of Radiationless Decay for Systems with Accessible Surface Crossings?&quot;, J. Phy.s Chem. A 104, 217-232 (2000)</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/NaH2/NaH2_LEPS_7SD_2000_DPEM.f90"><code>NaH2_LEPS_7SD_2000_<br>DPEM</code></a></td><td><details><summary>LEPS reactive diabatic representation</summary>Unpublished, M. D. Hack and D. G. Truhlar (2000)</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/NaH2/NaH2_LEPS_5F_1992.f90"><code>NaH2_LEPS_5F_1992</code></a></td><td><details><summary>LEPS reactive potential</summary>P. Halvick, and D. G. Truhlar, &quot;A new diabatic representation of the coupled potential energy surfaces for Na(3p 2P) + H2 → Na(3s 2S) + H2 or NaH + H&quot;, J. Chem. Phys. 96, 2895-2909 (1992); E 100, 4718 (1994).</details></td><td align="center">2</td><td>Energy</td></tr>
<tr><td><a href="src/NaH2/NaH2_LEPS_5F_1992_DPEM.f90"><code>NaH2_LEPS_5F_1992_DPEM</code></a></td><td>LEPS reactive diabatic representation</td><td align="center">2</td><td>Diabatic matrix</td></tr>
<tr><td><a href="src/NaH2/NaH2_LEPS_5G_1992.f90"><code>NaH2_LEPS_5G_1992</code></a></td><td><details><summary>LEPS reactive potential</summary>P. Halvick, and D. G. Truhlar, &quot;A new diabatic representation of the coupled potential energy surfaces for Na(3p 2P) + H2 → Na(3s 2S) + H2 or NaH + H&quot;, J. Chem. Phys. 96, 2895-2909 (1992); E 100, 4718 (1994).</details></td><td align="center">2</td><td>Energy</td></tr>
<tr><td><a href="src/NaH2/NaH2_LEPS_5G_1992_DPEM.f90"><code>NaH2_LEPS_5G_1992_DPEM</code></a></td><td>LEPS reactive diabatic representation</td><td align="center">2</td><td>Diabatic matrix</td></tr>
<tr><td rowspan="1" valign="top"><strong>NaH<sub>2</sub><sup>+</sup></strong></td><td><a href="src/NaH2p/NaH2p_3D_RKHS_2008.f90"><code>NaH2p_3D_RKHS_2008</code></a></td><td><details><summary>RKHS-fitted potential</summary>B. L. J. Poad et al., J. Chem. Phys. 129, 184306 (2008)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>nAlkane</strong></td><td><a href="src/nAlkane/nAlkane_MB_PIP_2024.f90"><code>nAlkane_MB_PIP_2024</code></a></td><td><details><summary>Permutationally invariant polynomial potential<br>Transferable n-alkane MB-PIP</summary>C. Qu et al., J. Chem. Theory Comput. 20, 9339 (2024)</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>NeH<sub>2</sub><sup>+</sup></strong></td><td><a href="src/NeH2p/NeH2p_CCSDT_RKHS_2023.f90"><code>NeH2p_CCSDT_RKHS_2023</code></a></td><td><details><summary>RKHS-fitted potential</summary>MMunibas rgh2 release, revision 8cebd02281cca56648ff9f3e<br>2743eb748cb9c6ef</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="2" valign="top"><strong>NeNO</strong></td><td><a href="src/NeNO/NeNO_Klos_2016_v0.f90"><code>NeNO_Klos_2016_v0</code></a></td><td><details><summary>Rare-gas--diatom analytic potential</summary>J. Klos et al., J. Chem. Phys. 144, 114307 (2016); DOI 10.1063/1.4943797</details></td><td align="center">2</td><td>Energy</td></tr>
<tr><td><a href="src/NeNO/NeNO_Klos_2016_v2.f90"><code>NeNO_Klos_2016_v2</code></a></td><td><details><summary>Rare-gas--diatom analytic potential</summary>J. Klos et al., J. Chem. Phys. 144, 114307 (2016); DOI 10.1063/1.4943797</details></td><td align="center">2</td><td>Energy</td></tr>
<tr><td rowspan="11" valign="top"><strong>NH<sub>3</sub></strong></td><td><a href="src/NH3/NH3_ANT_NOC_2023.f90"><code>NH3_ANT_NOC_2023</code></a></td><td><details><summary>Ammonia photodissociation without empirical dissociation shifts</summary>Li, Valero and Truhlar, Theor. Chem. Acc. 118, 9–24 (2007)</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/NH3/NH3_ANT_NOC_2023_DPEM.f90"><code>NH3_ANT_NOC_2023_DPEM</code></a></td><td><details><summary>Ammonia photodissociation without empirical dissociation shifts</summary>Li, Valero and Truhlar, Theor. Chem. Acc. 118, 9–24 (2007)</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/NH3/NH3_CoYuTe_2019.f90"><code>NH3_CoYuTe_2019</code></a></td><td><details><summary>Ammonia umbrella inversion (CoYuTe spectroscopic fit) potential<br>Ammonia umbrella inversion (CoYuTe)</summary>Coles et al., doi:10.1016/j.jqsrt.2018<br>.07.022</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/NH3/NH3_Surfgen_2state_2012.f90"><code>NH3_Surfgen_2state_<br>2012</code></a></td><td><details><summary>Surfgen multistate potential</summary>X. Zhu and D. R. Yarkony, J. Chem. Phys. 137, 22A511 (2012).</details></td><td align="center">2</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/NH3/NH3_Surfgen_2state_2012_DPEM.f90"><code>NH3_Surfgen_2state_<br>2012_DPEM</code></a></td><td><details><summary>Surfgen multistate diabatic representation</summary>X. Zhu and D. R. Yarkony, J. Chem. Phys. 137, 22A511 (2012).</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/NH3/NH3_BYTe_2011.f90"><code>NH3_BYTe_2011</code></a></td><td><details><summary>Ammonia umbrella inversion (BYTe spectroscopic fit) potential<br>Ammonia umbrella inversion (BYTe)</summary>Yurchenko et al., doi:10.1016/j.jms.2011.0<br>4.005</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/NH3/NH3_GEN_FFW2_2007.f90"><code>NH3_GEN_FFW2_2007</code></a></td><td><details><summary>General analytic potential</summary>Z. H. Li, R. Valero, and D. G. Truhlar, &quot;Improved direct diabatization and coupled potential energy surfaces for the photodissociation of ammonia&quot;, Theor. Chem. Acc. 118, 9-24 (2007).</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/NH3/NH3_GEN_FFW2_2007_DPEM.f90"><code>NH3_GEN_FFW2_2007_DPEM</code></a></td><td>General analytic diabatic representation</td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/NH3/NH3_GEN_FFW1_2006.f90"><code>NH3_GEN_FFW1_2006</code></a></td><td><details><summary>General analytic potential</summary>S. Nangia, and D. G. Truhlar, &quot;Direct calculation of coupled diabatic potential -energy surfaces for ammonia and mapping of a four -dimensional conical intersection seam&quot;, J. Chem. Phys. 124, 124309 (2006).</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/NH3/NH3_GEN_FFW1_2006_DPEM.f90"><code>NH3_GEN_FFW1_2006_DPEM</code></a></td><td>General analytic diabatic representation</td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/NH3/NH3_MBMW_1984.f90"><code>NH3_MBMW_1984</code></a></td><td><details><summary>Ammonia umbrella inversion, Maessen–Bopp–McLaughlin–Wolfsberg potential<br>N, H, H, H. Local inversion and vibrational motion near the two pyramidal wells.</summary>doi:10.1515/zna-1984-101<br>7</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>NH<sub>3</sub>CN</strong></td><td><a href="src/NH3CN/NH3CN_VBMM.f90"><code>NH3CN_VBMM</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>J. Espinosa-Garcia, C. Rangel, M. Garcia-Chamorro, and J. C. Corchado, &quot;Quasi-Classical Trajectory Study of the CN + NH3 Reaction Based on a Global Potential Energy Surface&quot;, Molecules 26, 994 (2021).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>NH<sub>3</sub>OH</strong></td><td><a href="src/NH3OH/NH3OH_VBMM.f90"><code>NH3OH_VBMM</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>M. Monge-Palacios, C. Rangel, and J. Espinosa-Garcia, &quot;Ab initio based potential energy surface and kinetics study of the OH + NH3 hydrogen abstraction reaction&quot; J.Chem.Phys. 138, 084305 (2013).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="2" valign="top"><strong>NH<sub>4</sub></strong></td><td><a href="src/NH4/NH4_VBMM_2010.f90"><code>NH4_VBMM_2010</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>J. Espinosa-Garcia, and J. C. Corchado, &quot;Analytical Potential Energy Surface and Kinetics of the NH3 + H f NH2 + H2 Hydrogen Abstraction and the Ammonia Inversion Reactions&quot;, J. Phys. Chem. A 114, 4455-4463 (2010).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/NH4/NH4_VBMM_1997.f90"><code>NH4_VBMM_1997</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>J. C. Corchado, and J. Espinosa-Garcia, &quot;Analytical potential energy surface for the NH3 + H ↔ NH2 + H2 reaction: Application of variational transition-state theory and analysis of the equilibrium constants and kinetic isotope effects using curvilinear and rectilinear coordinates&quot;, J. Chem. Phys. 106, 4013-4021 (1997).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>NH<sub>4</sub><sup>−</sup></strong></td><td><a href="src/NH4m/NH4m_CC_PIPNN_2022.f90"><code>NH4m_CC_PIPNN_2022</code></a></td><td><details><summary>PIP neural-network potential</summary>K. Song, H. Song, and J. Li, Phys. Chem. Chem. Phys. 24, 10160-10167 (2022)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="9" valign="top"><strong>NO<sub>2</sub></strong></td><td><a href="src/NO2/NO2_2Ap_RKHS_2020.f90"><code>NO2_2Ap_RKHS_2020</code></a></td><td><details><summary>RKHS-fitted potential</summary>J. C. San Vicente Veliz, D. Koner, M. Schwilk,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/NO2/NO2_2App_RKHS_2020.f90"><code>NO2_2App_RKHS_2020</code></a></td><td><details><summary>RKHS-fitted potential</summary>J. C. San Vicente Veliz, D. Koner, M. Schwilk,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/NO2/NO2_4Ap_RKHS_2020.f90"><code>NO2_4Ap_RKHS_2020</code></a></td><td><details><summary>RKHS-fitted potential</summary>J. C. San Vicente Veliz, D. Koner, M. Schwilk,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/NO2/NO2_2Ap_PIPNN.f90"><code>NO2_2Ap_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>Z. Varga, Y. Liu, J. Li, Y. Paukku, H. Guo, and D. G. Truhlar &quot;Potential energy surfaces for high-energy N + O2 collisions&quot;, J. Chem. Phys. 154, 084304 (2021).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/NO2/NO2_2Ap_ZV.f90"><code>NO2_2Ap_ZV</code></a></td><td><details><summary>ZV analytic potential</summary>Z. Varga, Y. Liu, J. Li, Y. Paukku, H. Guo, and D. G. Truhlar &quot;Potential energy surfaces for high-energy N + O2 collisions&quot;, J. Chem. Phys. 154, 084304 (2021).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/NO2/NO2_4Ap_PIPNN.f90"><code>NO2_4Ap_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>Z. Varga, Y. Liu, J. Li, Y. Paukku, H. Guo, and D. G. Truhlar &quot;Potential energy surfaces for high-energy N + O2 collisions&quot;, J. Chem. Phys. 154, 084304 (2021).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/NO2/NO2_4Ap_ZV.f90"><code>NO2_4Ap_ZV</code></a></td><td><details><summary>ZV analytic potential</summary>Z. Varga, Y. Liu, J. Li, Y. Paukku, H. Guo, and D. G. Truhlar &quot;Potential energy surfaces for high-energy N + O2 collisions&quot;, J. Chem. Phys. 154, 084304 (2021).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/NO2/NO2_6Ap_PIPNN.f90"><code>NO2_6Ap_PIPNN</code></a></td><td>PIP neural-network potential</td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/NO2/NO2_6Ap_ZV.f90"><code>NO2_6Ap_ZV</code></a></td><td><details><summary>ZV analytic potential</summary>: Z. Varga, Y. Liu, J. Li, Y. Paukku, H. Guo, and</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>NO<sub>3</sub></strong></td><td><a href="src/NO3/NO3_2Epp_Viel_2017_DPEM.f90"><code>NO3_2Epp_Viel_2017_<br>DPEM</code></a></td><td><details><summary>Analytic diabatic representation</summary>W. Eisfeld and A. Viel, J. Chem. Phys. 146, 034303 (2017),</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>NOH<sub>2</sub><sup>+</sup></strong></td><td><a href="src/NOH2p/NOH2p_4D_RKHS_2020.f90"><code>NOH2p_4D_RKHS_2020</code></a></td><td><details><summary>RKHS-fitted potential</summary>C. Orek et al., Zenodo 3928184 (2020)</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>O<sub>2</sub>H</strong></td><td><a href="src/O2H/O2H_GEN.f90"><code>O2H_GEN</code></a></td><td><details><summary>General analytic potential</summary>C. F. Melius, and R. J. Blint, &quot;The potential energy surface of the HO2 molecular system&quot;, Chem. Phys. Lett. 64, 183-189 (1979).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>O<sub>2</sub>H<sub>3</sub></strong></td><td><a href="src/O2H3/O2H3_PIPNN.f90"><code>O2H3_PIPNN</code></a></td><td><details><summary>PIP neural-network potential</summary>M. Bai, D. Lu, J. Li, &quot;Quasi-classical trajectory studies on the full-dimensional accurate potential energy surface for the OH + H2O = H2O + OH reaction&quot;, Phys. Chem. Chem. Phys. 19, 17718-17725 (2017)</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="36" valign="top"><strong>O<sub>3</sub></strong></td><td><a href="src/O3/O3_16_3App_2026.f90"><code>O3_16_3App_2026</code></a></td><td><details><summary>Analytic potential</summary>Q. Meng, Y. Shu, Z. Varga, D. G. Truhlar, &quot;Nonadiabatic Dynamics of O2 + O Collisions on Sixteen New Machine- Learned 3A′′ Global Potential Energy Surfaces&quot;, submitted</details></td><td align="center">16</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_16_3App_AE_2026.f90"><code>O3_16_3App_AE_2026</code></a></td><td><details><summary>Analytic potential</summary>Q. Meng, Y. Shu, Z. Varga, D. G. Truhlar, &quot;Nonadiabatic Dynamics of O2 + O Collisions on Sixteen New Machine- Learned 3A′′ Global Potential Energy Surfaces&quot;, submitted</details></td><td align="center">16</td><td>Energy</td></tr>
<tr><td><a href="src/O3/O3_6_5app_2026.f90"><code>O3_6_5app_2026</code></a></td><td><details><summary>Analytic potential</summary>Q. Meng, Y. Shu, Z. Varga, D. G. Truhlar, submitted</details></td><td align="center">6</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_6_5app_AE_2026.f90"><code>O3_6_5app_AE_2026</code></a></td><td><details><summary>Analytic potential</summary>Q. Meng, Y. Shu, Z. Varga, D. G. Truhlar, submitted</details></td><td align="center">6</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_14_3Ap_2024.f90"><code>O3_14_3Ap_2024</code></a></td><td><details><summary>Analytic potential</summary>X. Zhao, Y. Shu, Q. Meng, J. J. Bao, X. Xu, D. G. Truhlar, &quot;Improvement of Fourteen Coupled Global Potential Energy Surfaces of 3A′ States of O + O2&quot;, J. Phys. Chem. a. 129, 3166 (2025)</details></td><td align="center">14</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/O3/O3_14_3Ap_2024_DPEM.f90"><code>O3_14_3Ap_2024_DPEM</code></a></td><td>Analytic diabatic representation</td><td align="center">14</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/O3/O3_14_3Ap_2023.f90"><code>O3_14_3Ap_2023</code></a></td><td><details><summary>Analytic potential</summary>F. B. Akher, Y. Shu, Z. Varga, S. Bhaumik, D. G. Truhlar, &quot;Parametrically Managed Activation Function for Fitting a Neural Network Potential with Physical Behavior Enforced by a Low-Dimensional Potential&quot;, J. Phys. Chem. A 127, 5287 (2023)</details></td><td align="center">14</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/O3/O3_14_3Ap_2023_DPEM.f90"><code>O3_14_3Ap_2023_DPEM</code></a></td><td>Analytic diabatic representation</td><td align="center">14</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/O3/O3_14_3Ap_2023a.f90"><code>O3_14_3Ap_2023a</code></a></td><td><details><summary>Analytic potential</summary>Y. Shu, F. B. Akher, H. Guo, D. G. Truhlar, &quot;Parametrically Managed Activation Functions for Improved Global Potential Energy Surfaces for Six Coupled 5A′ States and Fourteen Coupled 3A′ States of O + O2&quot;, J. Phys. Chem. A 128, 1207 (2024)</details></td><td align="center">14</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/O3/O3_14_3Ap_2023a_DPEM.f90"><code>O3_14_3Ap_2023a_DPEM</code></a></td><td>Analytic diabatic representation</td><td align="center">14</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/O3/O3_6_5Ap_2023.f90"><code>O3_6_5Ap_2023</code></a></td><td><details><summary>Analytic potential</summary>F. B. Akher, Y. Shu, Z. Varga, S. Bhaumik, D. G. Truhlar, &quot;Semiclassical Multistate Dynamics for Six Coupled 5A′ States of O + O2&quot;, J. Chem. Theory Comput. 19, 4389 (2023)</details></td><td align="center">6</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/O3/O3_6_5Ap_2023_DPEM.f90"><code>O3_6_5Ap_2023_DPEM</code></a></td><td>Analytic diabatic representation</td><td align="center">6</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/O3/O3_6_5Ap_2023a.f90"><code>O3_6_5Ap_2023a</code></a></td><td><details><summary>Analytic potential</summary>Y. Shu, F. B. Akher, H. Guo, D. G. Truhlar, &quot;Parametrically Managed Activation Functions for Improved Global Potential Energy Surfaces for Six Coupled 5A′ States and Fourteen Coupled 3A′ States of O + O2&quot;, J. Phys. Chem. A 128, 1207 (2024)</details></td><td align="center">6</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/O3/O3_6_5Ap_2023a_DPEM.f90"><code>O3_6_5Ap_2023a_DPEM</code></a></td><td>Analytic diabatic representation</td><td align="center">6</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/O3/O3_14_3Ap_2022.f90"><code>O3_14_3Ap_2022</code></a></td><td><details><summary>Analytic potential</summary>Z. Varga, Y. Shu, J. Ning, D. G. Truhlar, &quot;Diabatic potential energy surfaces and semiclassical multi-state dynamics for fourteen coupled 3A&#x27; states of O3&quot;, Electron. Struct. 4, 047002 (2022).</details></td><td align="center">14</td><td>Energy</td></tr>
<tr><td><a href="src/O3/O3_14_3Ap_2022_DPEM.f90"><code>O3_14_3Ap_2022_DPEM</code></a></td><td>Analytic diabatic representation</td><td align="center">14</td><td>Diabatic matrix</td></tr>
<tr><td><a href="src/O3/O3_MBP_2017.f90"><code>O3_MBP_2017</code></a></td><td><details><summary>Many-body polynomial potential</summary>T. K. Mankodi, U. V. Bhandarkar, B. P. Puranik, &quot;Dissociation cross sections for N2+N → 3N and O2+O → 3O using the QCT method&quot;, J. Chem. Phys. 146, 204307 (2017).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/O3/O3_1_1Ap.f90"><code>O3_1_1Ap</code></a></td><td><details><summary>Analytic potential</summary>Z. Varga, Y. Paukku, and D. G. Truhlar, &quot;Potential energy surfaces for O + O2 collisions&quot;, J. Chem. Phys. 147, 154312/1-17 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_1_1Ap_ZV.f90"><code>O3_1_1Ap_ZV</code></a></td><td><details><summary>ZV analytic potential</summary>Z. Varga, Y. Paukku, and D. G. Truhlar, &quot;Potential energy surfaces for O + O2 collisions&quot;, J. Chem. Phys. 147, 154312/1-17 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_1_1App.f90"><code>O3_1_1App</code></a></td><td><details><summary>Analytic potential</summary>Z. Varga, Y. Paukku, and D. G. Truhlar, &quot;Potential energy surfaces for O + O2 collisions&quot;, J. Chem. Phys. 147, 154312/1-17 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_1_1App_ZV.f90"><code>O3_1_1App_ZV</code></a></td><td><details><summary>ZV analytic potential</summary>Z. Varga, Y. Paukku, and D. G. Truhlar, &quot;Potential energy surfaces for O + O2 collisions&quot;, J. Chem. Phys. 147, 154312/1-17 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_1_3Ap.f90"><code>O3_1_3Ap</code></a></td><td><details><summary>Analytic potential</summary>: Z. Varga, Y. Paukku, and D. G. Truhlar,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_1_3Ap_ZV.f90"><code>O3_1_3Ap_ZV</code></a></td><td><details><summary>ZV analytic potential</summary>: Z. Varga, Y. Paukku, and D. G. Truhlar,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_1_3App.f90"><code>O3_1_3App</code></a></td><td><details><summary>Analytic potential</summary>Z. Varga, Y. Paukku, and D. G. Truhlar, &quot;Potential energy surfaces for O + O2 collisions&quot;, J. Chem. Phys. 147, 154312/1-17 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_1_3App_ZV.f90"><code>O3_1_3App_ZV</code></a></td><td><details><summary>ZV analytic potential</summary>Z. Varga, Y. Paukku, and D. G. Truhlar, &quot;Potential energy surfaces for O + O2 collisions&quot;, J. Chem. Phys. 147, 154312/1-17 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_1_5Ap.f90"><code>O3_1_5Ap</code></a></td><td><details><summary>Analytic potential</summary>Z. Varga, Y. Paukku, and D. G. Truhlar, &quot;Potential energy surfaces for O + O2 collisions&quot;, J. Chem. Phys. 147, 154312/1-17 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_1_5Ap_ZV.f90"><code>O3_1_5Ap_ZV</code></a></td><td><details><summary>ZV analytic potential</summary>Z. Varga, Y. Paukku, and D. G. Truhlar, &quot;Potential energy surfaces for O + O2 collisions&quot;, J. Chem. Phys. 147, 154312/1-17 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_1_5App.f90"><code>O3_1_5App</code></a></td><td><details><summary>Analytic potential</summary>Z. Varga, Y. Paukku, and D. G. Truhlar, &quot;Potential energy surfaces for O + O2 collisions&quot;, J. Chem. Phys. 147, 154312/1-17 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_1_5App_ZV.f90"><code>O3_1_5App_ZV</code></a></td><td><details><summary>ZV analytic potential</summary>Z. Varga, Y. Paukku, and D. G. Truhlar, &quot;Potential energy surfaces for O + O2 collisions&quot;, J. Chem. Phys. 147, 154312/1-17 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_1Ap_RKHS.f90"><code>O3_1Ap_RKHS</code></a></td><td><details><summary>RKHS-fitted potential</summary>M. Meuwly and co-workers, High-Energy Reaction Dynamics of O3</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_2_1Ap.f90"><code>O3_2_1Ap</code></a></td><td><details><summary>Analytic potential</summary>Z. Varga, Y. Paukku, and D. G. Truhlar, &quot;Potential energy surfaces for O + O2 collisions&quot;, J. Chem. Phys. 147, 154312/1-17 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_2_1Ap_ZV.f90"><code>O3_2_1Ap_ZV</code></a></td><td><details><summary>ZV analytic potential</summary>Z. Varga, Y. Paukku, and D. G. Truhlar, &quot;Potential energy surfaces for O + O2 collisions&quot;, J. Chem. Phys. 147, 154312/1-17 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_2_3Ap.f90"><code>O3_2_3Ap</code></a></td><td><details><summary>Analytic potential</summary>Z. Varga, Y. Paukku, and D. G. Truhlar, &quot;Potential energy surfaces for O + O2 collisions&quot;, J. Chem. Phys. 147, 154312/1-17 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_2_3Ap_ZV.f90"><code>O3_2_3Ap_ZV</code></a></td><td><details><summary>ZV analytic potential</summary>Z. Varga, Y. Paukku, and D. G. Truhlar, &quot;Potential energy surfaces for O + O2 collisions&quot;, J. Chem. Phys. 147, 154312/1-17 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_2_5Ap.f90"><code>O3_2_5Ap</code></a></td><td><details><summary>Analytic potential</summary>Z. Varga, Y. Paukku, and D. G. Truhlar, &quot;Potential energy surfaces for O + O2 collisions&quot;, J. Chem. Phys. 147, 154312/1-17 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O3/O3_2_5Ap_ZV.f90"><code>O3_2_5Ap_ZV</code></a></td><td><details><summary>ZV analytic potential</summary>Z. Varga, Y. Paukku, and D. G. Truhlar, &quot;Potential energy surfaces for O + O2 collisions&quot;, J. Chem. Phys. 147, 154312/1-17 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="7" valign="top"><strong>O<sub>4</sub></strong></td><td><a href="src/O4/O4_MBP_singlet_2018.f90"><code>O4_MBP_singlet_2018</code></a></td><td><details><summary>Many-body polynomial potential</summary>T. J. Mankodi, U. V. Bhandarkar, and B. P. Puranik, &quot;Global potential energy surface of ground state signlet spin O4&quot;, J. Chem. Phys. 148, 074305 (2018).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/O4/O4_quintet.f90"><code>O4_quintet</code></a></td><td><details><summary>Analytic potential</summary>Y. Paukku, K. R. Yang, Z. Varga, G. Song, J. D. Bender, and D. G. Truhlar, &quot;Potential energy surfaces of quintet and singlet O4&quot;, J. Chem. Phys. 147, 034301 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O4/O4_quintet_ZV.f90"><code>O4_quintet_ZV</code></a></td><td><details><summary>ZV analytic potential</summary>Y. Paukku, K. R. Yang, Z. Varga, G. Song, J. D. Bender, and D. G. Truhlar, &quot;Potential energy surfaces of quintet and singlet O4&quot;, J. Chem. Phys. 147, 034301 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O4/O4_singlet.f90"><code>O4_singlet</code></a></td><td><details><summary>Analytic potential</summary>Y. Paukku, K. R. Yang, Z. Varga, G. Song, J. D. Bender, and D. G. Truhlar, &quot;Potential energy surfaces of quintet and singlet O4&quot;, J. Chem. Phys. 147, 034301 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O4/O4_singlet_ZV.f90"><code>O4_singlet_ZV</code></a></td><td><details><summary>ZV analytic potential</summary>Y. Paukku, K. R. Yang, Z. Varga, G. Song, J. D. Bender, and D. G. Truhlar, &quot;Potential energy surfaces of quintet and singlet O4&quot;, J. Chem. Phys. 147, 034301 (2017).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O4/O4_triplet_v2.f90"><code>O4_triplet_v2</code></a></td><td><details><summary>Analytic potential</summary>Y. Paukku, Z. Varga, and D. G. Truhlar, &quot;Potential energy surfaces of triplet O4&quot;, J. Chem. Phys. 148, 124314 (2018).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/O4/O4_triplet_ZV.f90"><code>O4_triplet_ZV</code></a></td><td><details><summary>ZV analytic potential</summary>Y. Paukku, Z. Varga, and D. G. Truhlar, &quot;Potential energy surfaces of triplet O4&quot;, J. Chem. Phys. 148, 124314 (2018).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>OCS</strong></td><td><a href="src/OCS/OCS_Ames1_2025.f90"><code>OCS_Ames1_2025</code></a></td><td><details><summary>Analytic potential<br>Ground-state spectroscopic surface in O-C-S order.</summary>X. Huang, Ames-1 OCS PES, Zenodo record 14957224 (2025)</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="9" valign="top"><strong>OH<sub>2</sub></strong></td><td><a href="src/OH2/OH2_App_GEN_M3n1988.f90"><code>OH2_App_GEN_M3n1988</code></a></td><td><details><summary>General analytic potential</summary>T. Joseph, D. G. Truhlar, and B. C. Garrett, &quot;Improved potential energy surfaces for the reaction O(3P) + H2 → OH + H&quot;, J. Chem. Phys. 88, 6982-6990 (1988).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/OH2/OH2_App_GEN_M3na1988.f90"><code>OH2_App_GEN_M3na1988</code></a></td><td><details><summary>General analytic potential</summary>T. Joseph, D. G. Truhlar, and B. C. Garrett, &quot;Improved potential energy surfaces for the reaction O(3P) + H2 → OH + H&quot;, J. Chem. Phys. 88, 6982-6990 (1988).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/OH2/OH2_LEPS_JWS1985.f90"><code>OH2_LEPS_JWS1985</code></a></td><td><details><summary>LEPS reactive potential</summary>G. C. Schatz, &quot;A coupled states distorted wave study of the O(3P) + H2 (D2, HD, DH) reaction&quot;, J. Chem. Phys. 83, 5677-5686 (1985).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/OH2/OH2_GEN_DIM1981.f90"><code>OH2_GEN_DIM1981</code></a></td><td><details><summary>General analytic potential</summary>G. C. Schatz, A. F. Wagner, S. P. Walch, J. M. Bowman, &quot;A comparative study of the reaction dynamics of several potential energy surfaces of O(3P) + H2 → OH + H. I&quot;, J. Chem. Phys. 74, 4984-4996 (1981).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/OH2/OH2_GEN_POL1980.f90"><code>OH2_GEN_POL1980</code></a></td><td><details><summary>General analytic potential</summary>S. P. Walch, T. H. Dunning, Jr., F. W. Bobrowicz, R. Raffenetti, &quot;A theoretical study of the potential energy surface for O(3P) + H2&quot;, J. Chem. Phys. 72, 406-415 (1980). A. F. Wagner, G. C. Schatz, and T. H. Dunning, Jr., &quot;Theoretical studies of the O + H2 reaction&quot;, J. Chem. Phys. 72, 2894-2896 (1980). A. F. Wagner, G. C. Schatz, J. M. Bowman, &quot;The evaluation of fitting functions for the representation of an O(3P) + H2 potential energy surface. I &quot;, J. Chem. Phys. 74, 4960-4983 (1981).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/OH2/OH2_GEN_SL1979.f90"><code>OH2_GEN_SL1979</code></a></td><td><details><summary>General analytic potential</summary>R. Schinke and W. A. Lester, Jr., &quot;Trajectory study of O + H2 reactions on fitted ab initio surfaces I: Triplet case&quot;, J. Chem. Phys. 70, 4893-4902 (1979).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/OH2/OH2_LEPS_JW1977.f90"><code>OH2_LEPS_JW1977</code></a></td><td><details><summary>LEPS reactive potential</summary>B. R. Johnson, and N. W. Winter, &quot;Classical trajectory study of the effect of vibrational energy on the reaction of molecular hydrogen with atomic oxygen&quot;, J. Chem. Phys. 66, 4116-4120 (1977).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/OH2/OH2_Ap_GEN_M21986.f90"><code>OH2_Ap_GEN_M21986</code></a></td><td><details><summary>General analytic potential</summary>B. C. Garrett, and D. G. Truhlar, &quot;Thermal and state‐selected rate constant calculations for O(3p) + H2 → OH + H and isotopic analogs&quot;, Int. J. Quantum Chem. 29, 1463-1482 (1986).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/OH2/OH2_App_GEN_M21986.f90"><code>OH2_App_GEN_M21986</code></a></td><td><details><summary>General analytic potential</summary>B. C. Garrett, and D. G. Truhlar, &quot;Thermal and state‐selected rate constant calculations for O(3p) + H2 → OH + H and isotopic analogs&quot;, Int. J. Quantum Chem. 29, 1463-1482 (1986).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="6" valign="top"><strong>OH<sub>3</sub></strong></td><td><a href="src/OH3/OH3_PIP_FFW2_2022.f90"><code>OH3_PIP_FFW2_2022</code></a></td><td><details><summary>Permutationally invariant polynomial potential</summary>Shanyu Han, Antonio Gustavo Sampaio de Oliveira Filho, Yinan Shu, Donald G. Truhlar, and Hua Guo, &quot;Semiclassical Trajectory Studies of Reactive and Nonreactive Scattering of OH(A2Sigma+) by H2 Based on an Improved Full-Dimensional Ab Initio Diabatic Potential Energy Matrix&quot;, Chem. Phys. Chem. 23, e202200039 (2022).</details></td><td align="center">3</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/OH3/OH3_PIP_FFW2_2022_DPEM.f90"><code>OH3_PIP_FFW2_2022_DPEM</code></a></td><td>Permutationally invariant polynomial diabatic representation</td><td align="center">3</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/OH3/OH3_PIP_FFW1_2019.f90"><code>OH3_PIP_FFW1_2019</code></a></td><td><details><summary>Permutationally invariant polynomial potential</summary>Yinan Shu, Joanna Kryven, Antonio Gustavo Sampaio de Oliveira Filho, Steven L. Mielke, Linyao Zhang, Guo-Liang Song, Shaohong L. Li, Rubén Meana-Pañeda, Bina Fu, Joel M. Bowman, and Donald G. Truhlar, &quot;Direct diabatization and analytic representation of coupled potential energy surfaces and couplings for the reactive quenching of the excited 2Σ+ state of OH by molecular hydrogen&quot;, J. Chem. Phys. 151, 104311 (2019).</details></td><td align="center">3</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/OH3/OH3_PIP_FFW1_2019_DPEM.f90"><code>OH3_PIP_FFW1_2019_DPEM</code></a></td><td><details><summary>Permutationally invariant polynomial diabatic representation</summary>Yinan Shu, Joanna Kryven, Antonio Gustavo Sampaio de Oliveira Filho,</details></td><td align="center">3</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td><a href="src/OH3/OH3_CXZ_2013.f90"><code>OH3_CXZ_2013</code></a></td><td><details><summary>Segmented neural-network potential</summary>J. Chen, X. Xu, X. Xu, and D. H. Zhang, J. Chem. Phys. 138, 154301 (2013).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/OH3/OH3_LEPS_SE_1986.f90"><code>OH3_LEPS_SE_1986</code></a></td><td><details><summary>LEPS reactive potential</summary>G. C. Schatz, and H. Elgersma, &quot;A quasi-classical trajectory study of product vibrational distributions in the OH + H2 → H2O + H reaction&quot;, Chem. Phys. Lett. 73, 21-25 (1980).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>OHCl</strong></td><td><a href="src/OHCl/OHCl_RSW_4C_1999.f90"><code>OHCl_RSW_4C_1999</code></a></td><td><details><summary>Triplet O + HCl ⇌ OH + Cl, RSW 4C potential</summary>B. Ramachandran et al., J. Chem. Phys. 111, 3862 (1999), doi:10.1063/1.480264.</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>PH<sub>3</sub></strong></td><td><a href="src/PH3/PH3_SAlTY_2015.f90"><code>PH3_SAlTY_2015</code></a></td><td><details><summary>Phosphine umbrella inversion (SAlTY spectroscopic fit) potential<br>Phosphine umbrella inversion (SAlTY)</summary>Sousa-Silva et al., doi:10.1093/mnras/stu224<br>6</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>PO<sub>2</sub></strong></td><td><a href="src/PO2/PO2_CHIPR_2023.f90"><code>PO2_CHIPR_2023</code></a></td><td><details><summary>Analytic potential</summary>G. Chen, Z. Qin, X. Li, and L. Liu,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>C<sub>5</sub>H<sub>8</sub>N<sup>+</sup> (PSB3)</strong></td><td><a href="src/PSB3/PSB3_Marsili_2020_DPEM.f90"><code>PSB3_Marsili_2020_DPEM</code></a></td><td><details><summary>Analytic diabatic representation<br>Photoisomerization of a protonated Schiff base</summary>J. Chem. Theory Comput. 16, 6032–6048 (2020)</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>Rb<sub>2</sub></strong></td><td><a href="src/Rb2/Rb2_3Su_RPRKHS_2021.f90"><code>Rb2_3Su_RPRKHS_2021</code></a></td><td><details><summary>RKHS-fitted potential</summary>J. Schnabel et al., Zenodo 5379475 (2021)</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>Rb<sub>3</sub></strong></td><td><a href="src/Rb3/Rb3_4A2p_RPRKHS_2021.f90"><code>Rb3_4A2p_RPRKHS_2021</code></a></td><td><details><summary>RKHS-fitted potential</summary>J. Schnabel et al., Zenodo 5379475 (2021)</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>SiC<sub>2</sub></strong></td><td><a href="src/SiC2/SiC2_1Ap_CHIPR_2022.f90"><code>SiC2_1Ap_CHIPR_2022</code></a></td><td><details><summary>Analytic potential</summary>C. M. R. Rocha, H. Linnartz, and A. J. C. Varandas,</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="1" valign="top"><strong>SiH<sub>2</sub><sup>+</sup></strong></td><td><a href="src/SiH2p/SiH2p_2state_NN_2024_DPEM.f90"><code>SiH2p_2state_NN_2024_<br>DPEM</code></a></td><td><details><summary>Neural-network diabatic representation</summary>W. Li, Y. Liang, X. Niu, D. He, W. Xing, and Y. Zhang</details></td><td align="center">2</td><td>Diabatic matrix</td></tr>
<tr><td rowspan="1" valign="top"><strong>SiH<sub>4</sub></strong></td><td><a href="src/SiH4/SiH4_OY2T_2017.f90"><code>SiH4_OY2T_2017</code></a></td><td><details><summary>Ground-state spectroscopic potential</summary>A. Owens et al., MNRAS 471, 5025 (2017).</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="1" valign="top"><strong>SiH<sub>4</sub>Cl</strong></td><td><a href="src/SiH4Cl/SiH4Cl_VBMM.f90"><code>SiH4Cl_VBMM</code></a></td><td><details><summary>Valence-bond molecular-mechanics potential</summary>J. Espinosa-Garcia, and J. C. Corchado, &quot;Theoretical study of the Cl(2P) + SiH4 reaction: global potential energy surface and product pair-correlated distributions. Comparison with experiment&quot;, Phys. Chem. Chem. Phys. 23, 21065-21077 (2021).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="2" valign="top"><strong>SiH<sub>5</sub></strong></td><td><a href="src/SiH5/SiH5_LEP_1998v1.f90"><code>SiH5_LEP_1998v1</code></a></td><td><details><summary>LEPS reactive potential</summary>J. Espinosa-Garcia, J. Sanson, and J.C. Corchado, &quot;The SiH4 + H → SiH3 + H2 reaction: Potential energy surface, rate constants, and kinetic isotope effects&quot;, J. Chem. Phys. 109, 466-473 (1998).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/SiH5/SiH5_LEP_1998v2.f90"><code>SiH5_LEP_1998v2</code></a></td><td><details><summary>LEPS reactive potential</summary>J. Espinosa-Garcia, J. Sanson, and J.C. Corchado, &quot;The SiH4 + H → SiH3 + H2 reaction: Potential energy surface, rate constants, and kinetic isotope effects&quot;, J. Chem. Phys. 109, 466-473 (1998).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="2" valign="top"><strong>SiOH</strong></td><td><a href="src/SiOH/HOSi_MBE_2024.f90"><code>HOSi_MBE_2024</code></a></td><td><details><summary>Many-body expansion potential</summary>J. Phys. Chem. A 128, 10837-10850 (2024).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td><a href="src/SiOH/SiOH_GEN_1988.f90"><code>SiOH_GEN_1988</code></a></td><td><details><summary>General analytic potential</summary>B. P. Feuston, S. H. Garofalini, &quot;Empirical three‐body potential for vitreous silica&quot;, J. Chem. Phys. 89, 5818-5824 (1988). D. A. Litton, S. H. Garofalini, &quot;Modeling of hydrophilic wafer bonding by molecular dynamics simulations&quot;, J. Appl. Phys. 89, 6013-6023 (2001).</details></td><td align="center">1</td><td>Energy, energy gradient</td></tr>
<tr><td rowspan="3" valign="top"><strong>SO<sub>2</sub></strong></td><td><a href="src/SO2/SO2_C_MRCIF12_2016.f90"><code>SO2_C_MRCIF12_2016</code></a></td><td><details><summary>Analytic potential</summary>J. Klos et al., J. Chem. Phys. 144, 174301 (2016)</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/SO2/SO2_X_CCSDTF12_2016.f90"><code>SO2_X_CCSDTF12_2016</code></a></td><td><details><summary>Analytic potential</summary>J. Klos et al., J. Chem. Phys. 144, 174301 (2016)</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td><a href="src/SO2/SO2_X_MRCIF12_2016.f90"><code>SO2_X_MRCIF12_2016</code></a></td><td><details><summary>Analytic potential</summary>J. Klos et al., J. Chem. Phys. 144, 174301 (2016)</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="2" valign="top"><strong>(H<sub>2</sub>O)<sub>n</sub></strong></td><td><a href="src/WaterCluster/WaterCluster_qAQUA_2022.f90"><code>WaterCluster_qAQUA_<br>2022</code></a></td><td><details><summary>Flexible-water cluster, one- through four-body potential</summary>Yu et al., doi:10.1021/acs.jpclett.<br>2c00966</details></td><td align="center">1</td><td>Energy, mixed analytic/numerical gradient</td></tr>
<tr><td><a href="src/WaterCluster/WaterCluster_CCpol23_2014.f90"><code>WaterCluster_CCpol23_<br>2014</code></a></td><td><details><summary>Many-body rigid-water cluster interaction potential</summary>U. Góra et al., J. Chem. Phys. 140, 194101 (2014), doi:10.1063/1.4875097</details></td><td align="center">1</td><td>Energy</td></tr>
<tr><td rowspan="2" valign="top"><strong>YRH</strong></td><td><a href="src/YRH/YRH_LEPS_ModelSurface.f90"><code>YRH_LEPS_ModelSurface</code></a></td><td><details><summary>LEPS reactive potential</summary>A. W. Jasper, M. D. Hack, and D. G. Truhlar, &quot;The treatment of classically forbidden electronic transitions in semiclassical trajectory surface hopping calculations&quot;, J. Chem. Phys. 115, 1804-1816 (2001).</details></td><td align="center">2</td><td>Energy, energy gradient, NAC</td></tr>
<tr><td><a href="src/YRH/YRH_LEPS_ModelSurface_DPEM.f90"><code>YRH_LEPS_ModelSurface_<br>DPEM</code></a></td><td><details><summary>LEPS reactive diabatic representation</summary>A. W. Jasper, M. D. Hack, and D. G. Truhlar, J. Chem.</details></td><td align="center">2</td><td>Diabatic matrix, matrix gradient</td></tr>
</tbody>
</table>

<!-- END GENERATED PES CATALOG -->
