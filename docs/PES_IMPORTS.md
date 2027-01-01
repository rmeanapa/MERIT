# PES import record

All fitted parameters are bundled in Fortran source. The maintainer confirmed permission to redistribute the generated modules. Component-specific terms and attribution remain in the adjacent license records. [Original archive digests and locations](parameter_sources.json) document provenance. Replaying a publication comparison with an external author's program is optional and separate from the offline regression suite.


This living note records the contract, implementation status, independent
evidence, and validation criteria for surfaces imported after the initial
MERIT modernization.

## Contract

Imported surfaces use the public MERIT angstrom/eV boundary, own their
published fit parameters, and reuse the core for kinds, constants, unit
conversions, geometry operations, status reporting, and shared numerical
algorithms. Released parameter files are converted into immutable Fortran
modules; installed evaluators perform no runtime file I/O. Fitting programs,
precompiled objects, and unrelated utilities distributed with a surface are
not part of its runtime kernel.

Every import must have a reference calculation from the released evaluator,
nine catalog regression geometries, strict compilation, an isolated Python
extension check, and a standalone-export check.

## Neutral triplet methylene exchange

`CH2_3App_NN_2026_DPEM` gives the signed, real 2 × 2 diabatic matrix for the first and second ³A″ states of C(³P) + H₂ ⇌ CH + H. Zhang, Chang, Li and Yan fit MRCI-F12/AVQZ calculations with a constrained 3–45–45–3 neural network. The earlier three-state CH₂⁺ entry is a different charge state and fit. The new evaluator embeds all 2,388 weights and biases from the CC BY 4.0 supplement. [Paper](https://doi.org/10.1063/5.0314304) · [Versioned original Fortran and parameters](https://doi.org/10.60893/figshare.jcp.31123900.v1)

The native order is C,H₁,H₂. The original `chh3ppes` takes C–H₁, C–H₂ and H–H in bohr and returns hartree. Scanning its separated C + H₂ entrance channel places the H₂ minimum at 1.40 bohr. MERIT returns the deposited energy zero and converts the original hartree output to eV. Exchanging the hydrogen labels reverses the sign of the off-diagonal coupling and preserves the two diagonal elements. Use the same hydrogen labeling across a trajectory. The angular factor is undefined when carbon sits at the hydrogen midpoint. At collinearity the coupling vanishes and its Cartesian derivative generally has a cusp, so the matrix alone is available there.

The reference test compiles the original fixed-form Fortran with GNU Fortran and BLAS. It checks all three independent matrix entries at 16 geometries, including the nine catalog geometries, reactant and product channels, bent and hydrogen-exchanged methylene, a symmetric approach, and a near-collinear approach. The authors provide matrix values only. The independent gradient reference uses a five-point Cartesian stencil with 0.00012 Å spacing on the original evaluator. MERIT uses a two-point central difference with 0.00001 Å spacing. On macOS ARM64, the largest absolute differences across the native and labeled Python interfaces were 2.85e-14 eV for the matrix and 6.58e-9 eV/Å for its derivatives. The tests allow 3e-12 eV and 4e-8 eV/Å for compiler and finite-difference roundoff.

```sh
python scripts/build_pes.py --system CH2
python -m unittest -v tests.test_ch2_triplet
# Replay the independent reference with the downloaded supplement, NumPy, gfortran and BLAS.
python tests/verify_ch2_triplet.py "/path/to/supplemental material.docx"
```

### Other reactive candidates checked in this batch

| System | Release finding |
| --- | --- |
| H + H₂, three-state H₃ | The 2025 release includes the matrix grid and compilable Fortran. Its two public coordinate entry points disagree. For Jacobi distances 1.8 and 3.4 bohr and angle 60°, `potential_jacobi` gives U₁₁ = 0.901778 eV. Converting the same point through the authors’ mass scaling to (ρ, θ, φ) = (4.0192363 bohr, 48.990589°, 149.864316°) and calling `potential_hyper` gives 1.047991 eV. The largest matrix-element difference is 1.324744 eV. The Jacobi wrapper passes its angle directly to a radian sine and scales the resulting φ by radians per degree before calling a routine expecting degrees. The Cartesian convention needs resolving before registering the signed matrix. [Original source and grid](https://doi.org/10.1021/acs.jpca.5c03032.s002) |
| N(²D) + H₂ | The archive includes interpolation tables, compiled objects, a driver executable and a sample output. It contains no Fortran source that can be independently compiled for this comparison. [Author archive](https://doi.org/10.1021/acsomega.9b01395.s002) |
| Zn⁺ + H₂ | The deposited supplement contains potential cuts and reaction-probability plots. An evaluator and fitted parameters are still needed. [Publisher supplement](https://doi.org/10.1021/acs.jpca.5c03148.s001) |
| P(²D) + H₂ | The paper identifies a Fortran supplement. The publisher’s ZIP returned HTTP 403, and the archive lookup returned no snapshot for that URL. [Paper and supplement](https://doi.org/10.1039/D2CP02690B) |

## Reactive singlet and triplet LiH₂⁺ surfaces

Hernández, Sanz, Enríquez, González and Paniagua published six global adiabatic fits for the H + LiH⁺ and H⁺ + LiH reaction system. Each fit has its own two-body curves and exchange-symmetric three-body expansion. The library keeps the separated-atom energy zero of each listing. For example, the first singlet A′ dissociates to Li⁺ + H + H, while the second singlet A′ uses Li + H + H⁺. Comparing absolute energies across states requires aligning their reference limits. These six fits are distinct from the two Martinazzo et al. 2003 surfaces. [Paper](https://doi.org/10.1039/D3CP02959J) · [Original Fortran, supplementary information pp. 21–54](https://www.rsc.org/suppdata/d3/cp/d3cp02959j/d3cp02959j1.pdf) · [Archived supplement](https://web.archive.org/web/20240415103507id_/https://www.rsc.org/suppdata/d3/cp/d3cp02959j/d3cp02959j1.pdf)

| Electronic state | MERIT identifier | Max absolute energy error (eV) | Max Cartesian gradient error (eV/Å) |
| --- | --- | ---: | ---: |
| 1 ¹A′ | `LiH2p_1_1Ap_2023` | 2.7e-15 | 1.8e-14 |
| 2 ¹A′ | `LiH2p_2_1Ap_2023` | 1.7e-11 | 9.4e-12 |
| 1 ¹A″ | `LiH2p_1_1App_2023` | 1.1e-13 | 5.1e-13 |
| 1 ³A′ | `LiH2p_1_3Ap_2023` | 1.4e-12 | 1.2e-11 |
| 2 ³A′ | `LiH2p_2_3Ap_2023` | 3.9e-13 | 6.2e-13 |
| 1 ³A″ | `LiH2p_1_3App_2023` | 6.9e-12 | 6.2e-11 |

The table rounds the largest differences upward across both the native Fortran and reordered Python interfaces on macOS ARM64 with GNU Fortran 16. Each comparison uses 19 geometries, including the nine catalog geometries, the reported T-shaped and collinear stationary geometries in Tables S2–S5, a bent complex, separated diatomic channels and separated atoms. Each listing supplies one energy and three analytic radial derivatives. The independent reference driver passes distances in bohr in the order Li–H₁, Li–H₂, H₁–H₂, then projects the derivatives onto all nine Cartesian components in eV/Å. The public native atom order is H,H,Li. The Python test supplies Li first and exchanges the hydrogens.

The test compiles each published listing separately. The printed derivative routines access index −1 when a radial power is zero. For bounds-checked replay the driver extends the three power arrays by one zero sentinel. This gave identical energies and derivatives to the unmodified listings at all 114 model–geometry combinations with GNU Fortran at `-O0`. Production computes the derivative of a constant power directly. The regression allows 2e-10 eV and 3e-10 eV/Å for roundoff in the fitted polynomial sums and also checks all nine analytic components by finite differences at a bent geometry.

Build the models, and run the comparisons from the repository root. The final command optionally replays the independent reference using a Python environment with NumPy and `pypdf` with layout extraction support.

```sh
python scripts/build_pes.py --system LiH2p
python -m unittest tests.test_lih2p_hernandez -v
python tests/verify_lih2p_hernandez.py build/author-sources/lih2p-hernandez.pdf
```

## Arsine umbrella inversion

Three neutral singlet AsH₃ models connect the two equivalent pyramids through the planar inversion barrier. Coles, Yurchenko, Kovacich, Hobby and Tennyson released a separate coefficient table for each model and one Fortran energy function, `potential` in `pes_ash3.f90`. CYT18 refines the VQZ-PP-F12 surface against spectroscopic observations. AVQZ-DK uses a separate relativistic electronic structure calculation. The VQZ-PP-F12 grid spans As–H distances of 1.10–3.74 Å, H–As–H angles of 37–130° and energies up to 27,000 cm⁻¹. The AVQZ-DK grid spans 1.3–1.8 Å, 65–130° and energies below 15,000 cm⁻¹. [Paper](https://doi.org/10.1039/C8CP07110A) · [Archived publisher supplement](https://web.archive.org/web/20220420051417id_/https://www.rsc.org/suppdata/c8/cp/c8cp07110a/c8cp07110a1.zip)

| Model | Published fitted energies checked | Max. difference from printed energy (cm⁻¹) | Max. energy difference from double-precision Fortran (eV) | Max. Cartesian gradient component difference (eV/Å) |
| --- | ---: | ---: | ---: | ---: |
| `AsH3_CYT18_2019` | 39,873 | 0.01478 | 7.11 × 10⁻¹⁵ | 2.26 × 10⁻⁹ |
| `AsH3_AVQZ_DK_2019` | 16,396 | 0.01266 | 3.78 × 10⁻¹⁵ | 2.16 × 10⁻⁹ |
| `AsH3_VQZ_PP_F12_2019` | 39,873 | 0.01312 | 3.56 × 10⁻¹⁵ | 2.17 × 10⁻⁹ |

The native interface takes As,H,H,H Cartesian coordinates in Å and preserves the original fitted energy origin. The checksum-pinned build embeds all 184 parameters for each model. The source returns energies in cm⁻¹. MERIT returns eV and supplies an optional numerical gradient in eV/Å. The compiled library and standalone exports evaluate the fits offline.

The last two columns compare 16 geometries per model, covering nine catalog geometries, the two pyramids, the published planar geometry, displacements to either side of the plane, and asymmetric stretches and bends. The independent driver compiles the original function verbatim using GNU Fortran at `-O0`. Five-point differences at 0.0002 Å supply all 576 reference derivatives. The library uses centered differences at 0.00001 Å. The tests check native Fortran and the labeled Python interface with shuffled atoms.

The original function uses an unsuffixed π literal and implicitly single-precision fifth-order terms. The double-precision comparison uses `-fdefault-real-8 -fdefault-double-8` to match the library’s working precision. The replay also runs the unmodified function at GNU Fortran’s default precision. Across all probes the two reference builds differ by up to 1.08 × 10⁻⁶ eV and 1.55 × 10⁻⁶ eV/Å. A separate test reconstructs Cartesian geometries for every row of the published outputs and compares the compiled extension against the printed fitted energy, given to two decimal places in cm⁻¹.

For CYT18, the paper’s code applies the coefficient labeled `f1a0` to the eighth power of the umbrella coordinate. At the published planar distance of 1.4688 Å it gives 14,494.67 cm⁻¹ above the reference pyramid, consistent with the paper’s rounded 14,495 cm⁻¹. The later ExoMol input routes that coefficient through a linear stretch in TROVE, giving 14,497.76 cm⁻¹ at the same geometry. The catalog entry follows the publisher’s Fortran and counts CYT18 once. [Paper, Table 3](https://doi.org/10.1039/C8CP07110A) · [ExoMol model](https://www.exomol.com/models/AsH3/75As-1H3/CYT18/)

To replay the original Fortran and check all 96,142 published grid energies, run these commands from the repository root. For this optional replay, place the archived supplement in the indicated cache as `arsine-supplement.zip`.

```bash
python scripts/build_pes.py --system AsH3 --jobs 3
python tests/verify_arsine_inversions.py build/author-sources --published-grids
python -m unittest -v tests.test_exomol_inversions
```

## Ammonia and phosphine umbrella inversion

These three ground-state fits connect the two equivalent pyramidal configurations of intact NH₃ or PH₃ through the planar geometry. The native order is N,H,H,H or P,H,H,H. Cartesian input is in Å, energy in eV and the optional numerical gradient in eV/Å. Each surface preserves the energy origin of its release. In particular, CoYuTe's additive correction gives a nonzero energy at the structural parameters in the input deck.

| Model | Public model and fit | Geometries | Max. energy difference (eV) | Max. gradient component difference (eV/Å) |
| --- | --- | ---: | ---: | ---: |
| `NH3_BYTe_2011` | 109-coefficient MORBID expansion. [Model](https://www.exomol.com/models/NH3/14N-1H3/BYTe/) · [Fit paper](https://doi.org/10.1016/j.jms.2011.04.005) | 15 | 1.00 × 10⁻¹⁵ | 6.73 × 10⁻⁹ |
| `NH3_CoYuTe_2019` | 304-coefficient expansion plus a separately weighted correction in raw N–H distances. [Model](https://www.exomol.com/models/NH3/14N-1H3/CoYuTe/) · [Fit paper](https://doi.org/10.1016/j.jqsrt.2018.07.022) | 15 | 1.45 × 10⁻¹⁵ | 8.65 × 10⁻⁹ |
| `PH3_SAlTY_2015` | Refined 109-coefficient phosphine expansion. [Model](https://www.exomol.com/models/PH3/31P-1H3/SAlTY/) · [Fit paper](https://doi.org/10.1093/mnras/stu2246) | 16 | 6.00 × 10⁻¹⁵ | 1.25 × 10⁻⁸ |

Each comparison covers the nine catalog geometries, both pyramids, the planar configuration, displacements on each side of the plane, and asymmetric stretches and bends. For PH₃ an additional test fixes all three P–H distances at 1.3611 Å in the plane. The computed barrier relative to the reference pyramid is 11,129.96 cm⁻¹, consistent with the authors’ rounded 11,130.0 cm⁻¹. The authors describe this barrier as an extrapolation of the spectroscopic fit. [Tunnelling study](https://doi.org/10.1063/1.4962259)

The independent driver builds the original TROVE function bodies with GNU Fortran 16.2 at `-O0` and reads the active input fields from the releases. BYTe and SAlTY use `MLpoten_xy3_morbid_10`. CoYuTe uses `MLpoten_xy3_morbid_Roman_10`, including its second polynomial in untransformed distances and the negative umbrella sine. The original routines return energies in cm⁻¹. All 552 Cartesian gradient components were independently calculated with five-point differences of original energies at a step of 0.0002 Å. The library uses its shared two-point rule at 0.00001 Å. The table gives upper bounds rounded up across native calls and shuffled-atom Python calls on macOS ARM64. Tests allow 10⁻¹¹ eV and 3 × 10⁻⁸ eV/Å for roundoff and finite-difference truncation. [Original BYTe and SAlTY Fortran](https://github.com/Trovemaster/TROVE/blob/d7ad47c5cbbc6409372e52e88bf18391aaec1f8b/pot_xy3.f90) · [Original CoYuTe Fortran](https://github.com/Trovemaster/TROVE/blob/d7ad47c5cbbc6409372e52e88bf18391aaec1f8b/pot_NH3_Roman.f90)

Run the following from the repository root. The optional replay takes a directory containing `byte-release.inp`, `coyute.inp`, `salty.inp`, `pot_xy3.f90` and `roman.f90` with the hashes in the verifier. These are the filenames used in the download cache.

```bash
python scripts/build_pes.py --surface NH3_BYTe_2011
python scripts/build_pes.py --surface NH3_CoYuTe_2019
python scripts/build_pes.py --surface PH3_SAlTY_2015
python -m unittest -v tests.test_exomol_inversions
python tests/verify_xy3_inversions.py build/author-sources
```

The CoYuTe-15 line list reuses the CoYuTe potential with different isotope masses, so its electronic potential is already covered. [CoYuTe-15 publication](https://doi.org/10.1093/mnras/stae1849)

## Peroxide torsional isomerization and hydronium umbrella inversion

Both models are gas-phase, ground-state spectroscopic fits to intact molecules. APTY describes interconversion of the two gauche H₂O₂ conformers through either planar barrier. Its refined coefficients distinguish it from the catalog’s 1998 Koput surface. The eXeL hydronium model connects the two equivalent pyramidal H₃O⁺ configurations through planar H₃O⁺. [APTY paper](https://doi.org/10.1093/mnras/stw1295) · [eXeL paper](https://doi.org/10.1093/mnras/staa2034)

| Model | Native Cartesian order | Fit and energy convention | Independent geometries |
| --- | --- | --- | ---: |
| `H2O2_APTY_2016` | H,O,O,H, with each terminal H bonded to its adjacent O | 162 symmetrized stretch/bend and torsion terms. Preserves the original energy origin and TROVE’s internal scale of 219474.63067 cm⁻¹ per polynomial unit. | 18 |
| `H3Op_eXeL_2020` | O,H,H,H | 307 model entries specify the equilibrium geometry, Morse range, and symmetry-adapted polynomial. Preserves the published equilibrium energy origin. | 16 |

The bundled coefficients come from the active `POTEN` blocks of the pinned ExoMol models. The potential blocks in the APTY step 1 and step 3 files agree. For eXeL the active potential uses the first value after each fitting flag in the list. The compiled evaluators accept Å and return eV, with all parameters embedded. Both original Fortran evaluators return energies in cm⁻¹. MERIT adds a numerical Cartesian gradient in eV/Å using its shared centered-difference routine. [APTY model](https://www.exomol.com/models/H2O2/1H2-16O2/APTY/) · [eXeL model](https://www.exomol.com/models/H3O_p/1H3-16O_p/eXeL/)

The reference driver compiles the original TROVE function bodies with GNU Fortran at `-O0`, uses binary64 arithmetic, and reads the parameters directly from the author files. The peroxide tests include both minima, cis and trans planar geometries, intermediate torsions, and an asymmetric distortion. Hydronium tests include both pyramids, the planar midpoint, displacements on either side, and unequal O–H lengths and angles. Nine geometries per model are included in the catalog regression. Each Cartesian derivative was checked against a five-point stencil of original energies (0.0002 Å step), independently of the library’s two-point calculation (0.00001 Å step). These are fixed-geometry comparisons. [Original peroxide routine](https://github.com/Trovemaster/TROVE/blob/d7ad47c5cbbc6409372e52e88bf18391aaec1f8b/pot_abcd.f90) · [Original hydronium routine](https://github.com/Trovemaster/TROVE/blob/d7ad47c5cbbc6409372e52e88bf18391aaec1f8b/pot_xy3.f90)

Across the native and shuffled-atom Python comparisons on macOS ARM64, maximum absolute energy differences were 4.45 × 10⁻¹⁶ eV for APTY and 1.20 × 10⁻¹⁵ eV for eXeL. Maximum component differences were 6.06 × 10⁻⁹ and 7.09 × 10⁻⁹ eV/Å, respectively. The tests allow 10⁻¹¹ eV and 3 × 10⁻⁸ eV/Å to accommodate roundoff and finite-difference truncation.

```bash
python scripts/build_pes.py --system H2O2 --surface H2O2_APTY_2016
python scripts/build_pes.py --system H3Op --surface H3Op_eXeL_2020
python -m unittest -v tests.test_exomol_inversions
```

To replay the original Fortran, put the linked APTY step 1 and eXeL model files in a directory as `apty.inp` and `exel.inp`, alongside the pinned `pot_abcd.f90` and `pot_xy3.f90`. Run `python tests/verify_exomol_inversions.py DIRECTORY`. The script verifies all four input hashes.


## Ethanol and N-methylacetamide torsional isomerization

| Model | Gas-phase domain | DFT + correction basis sizes | Native atom order |
| --- | --- | ---: | --- |
| `C2H6O_Ethanol_DeltaPIP_2022` | Ethanol trans and gauche conformers | 14,752 + 208 | Methylene C, methyl C, O, two methylene H, three methyl H, hydroxyl H |
| `C3H7NO_NMA_DeltaPIP_2021` | Cis and trans N-methylacetamide | 8,040 + 569 | Three N-methyl H, N-methyl C, N, amide H, O, carbonyl C, acetyl methyl C, three acetyl methyl H |

Both ground-state singlet models combine a B3LYP PIP with the authors’ CCSD(T) correction. The existing `C3H7NO_PIP` represents the earlier DFT fit. The existing `C2H6O_VBMM` describes O + ethane abstraction. For these two new models, the labeled Python interface identifies the bonded groups from distances in the intact molecule. Native Fortran callers supply the site order above. [Ethanol paper](https://doi.org/10.1021/acs.jctc.2c00760) · [N-methylacetamide paper](https://doi.org/10.1063/5.0038301)

MERIT includes the fitted bases and coefficients from the pinned author archive. Both terms use exp(−r/2) for distances in bohr. The port preserves the sign of the released correction and the energy offsets of +154.842488763961 and +248.170442116938 hartree, respectively. These offsets place the trans reference at zero. The evaluator returns eV and analytic Cartesian gradients in eV/Å. [Original Fortran, coefficients and example geometries](https://github.com/szquchen/pippes/tree/faddf3a8648282ff8266a4c12c980a5d06b68060)

For each model the fixture contains nine catalog geometries starting at the authors’ optimized trans configuration, the second optimized conformer, and six rigid torsion probes from −120° to 180°. The second catalog endpoint rotates the hydroxyl H or the amide N-side group by 35°. The original `calc_ef` routines take bohr and return hartree and **forces**. The reference driver reverses the force sign before unit conversion. Across the native Fortran and Python comparisons, including reordered atoms, the observed differences were below 4.4 × 10⁻¹¹ eV and 4.0 × 10⁻¹² eV/Å for ethanol, and below 2.3 × 10⁻¹¹ eV and 1.4 × 10⁻¹² eV/Å for N-methylacetamide. The tests allow 2 × 10⁻¹⁰ eV and 5 × 10⁻¹¹ eV/Å for compiler and summation-order differences. The two checks cover 32 energies and 1,008 gradient components.

From the repository root, run the regression and optionally replay the two unchanged Fortran evaluators with GNU Fortran:

```bash
python scripts/build_pes.py --system C2H6O --surface C2H6O_Ethanol_DeltaPIP_2022
python scripts/build_pes.py --system C3H7NO --surface C3H7NO_NMA_DeltaPIP_2021
python -m unittest -v tests.test_delta_pip_isomers
# Supply the pinned archive directly for the optional reference replay.
python tests/verify_delta_pip_isomers.py build/author-sources/pippes.tar.gz
```

## Proton transfer and dissociation of the Zundel ion on PES110K

`H5O2p_PES110K` is Kotaru and co-workers’ seventh-degree, 8,717-coefficient fit to electronic energies up to 110,046 cm⁻¹ above the minimum. It describes the seven-atom H₅O₂⁺ system, including shared-proton motion and separation into H₃O⁺ and H₂O. PES60K uses a separate basis and a lower fitting ceiling. PES110K accepts O,O,H,H,H,H,H coordinates in Å and preserves the original absolute electronic energy zero. It returns energies in eV and analytic Cartesian gradients in eV/Å. The corresponding model, coefficients and packaged reference outputs are attributed in the adjacent license record. [Paper](https://doi.org/10.1021/acs.jpca.5c07198) · [Original Fortran, parameters and example outputs](https://github.com/jmbowma/QM-22/blob/d05fa944864334fcc305b23e70bac7d6cbb55875/H5O2%2B/PES110K.zip)

The independent fixture comes from the authors’ Intel-compiled Fortran `f` and `g` in the pinned archive. A Linux driver passes positions in bohr and collects energies in hartree and gradients in hartree/bohr. All 18 distinct geometries are checked, including the nine catalog geometries, four stationary structures, a proton displaced toward either oxygen, and H₃O⁺ + H₂O with O–O distances of 3.5, 5 and 8 Å. The first catalog geometry also reproduces the rounded energy and gradient in the authors’ `geom.out`.

The native Linux builds at `-O0` and `-O2` agreed with the independent reference to within 1.03 × 10⁻⁷ eV for energies and 9.46 × 10⁻⁸ eV/Å for gradient components. The labeled-atom macOS ARM64 comparison, including permutations of the H and O sites, stayed within 1.03 × 10⁻⁷ eV and 1.63 × 10⁻⁷ eV/Å. The permanent test uses absolute tolerances of 2 × 10⁻⁷ in the respective units for the large polynomial contraction. The original-versus-ported comparison covers all 378 gradient components.

```bash
python scripts/build_pes.py --system H5O2p --surface H5O2p_PES110K
python -m unittest -v tests.test_zundel_pes110k
# Replay the independently distributed Fortran objects on Linux x86-64 with Intel Fortran.
python tests/verify_zundel_pes110k.py /path/to/PES110K.zip --compiler ifx --release-objects
```

Omitting `--release-objects` compiles the full original Fortran source. The distributed example uses 0.5291772083 Å/bohr for its printed diagnostic. The replay and regression use the MERIT boundary values, 0.529177210544 Å/bohr and 27.211386245981 eV/hartree.

Two separate exchange surfaces remain candidates. Both papers describe Fortran supplements. The journal downloads available during this audit did not yield the source archives, so neither model has an independently verified import. [C + Si₂ → SiC + Si](https://doi.org/10.1093/mnras/stad1109) · [P + H₂ → PH + H](https://doi.org/10.1039/D2CP02690B)

## Bromochloromethane photodissociation

The Valero–Truhlar Hamiltonian describes competing C–Br and C–Cl cleavage in CH₂BrCl on 24 spin-coupled electronic states. The fitted coefficients are embedded in one system module. Two entries expose the same fit in adiabatic and diabatic representations. The native atom order is Br, C, Cl, H, H. The labeled Python interface accepts any atom order. The evaluators retain the energy zero of the released fit. [Original paper](https://doi.org/10.1063/1.4747704) · [ANT 2023 revision B Fortran release](https://doi.org/10.5281/zenodo.10011563)

| Entry | Outputs compared against original Fortran | Maximum absolute difference across tested macOS ARM64 and Linux x86-64 builds |
|---|---|---|
| `CH2BrCl_VT_2012` | All 24 adiabatic energies, their Cartesian gradients, and all 276 independent nonadiabatic coupling vectors | 9.1 × 10⁻¹³ eV, 2.5 × 10⁻⁹ eV/Å, and 2.1 × 10⁻⁹ Å⁻¹, respectively |
| `CH2BrCl_VT_2012_DPEM` | All 300 independent elements of the real symmetric diabatic matrix and their Cartesian gradients | 9.2 × 10⁻¹³ eV and 2.5 × 10⁻⁹ eV/Å, respectively |

Both entries use the release’s centered 0.001 Å displacement for energy derivatives. Signed nonadiabatic couplings use the phase convention that the largest-magnitude component of each eigenvector is positive. At an unresolved degeneracy an individual coupling vector is undefined. Request energies, or use the diabatic matrix and its derivatives there.

The fixture stores 149,184 original Fortran values at 16 geometries, including the nine catalog geometries, compressed bonds, the switching regions and both dissociation channels. The replay script checks the release source’s SHA-256 digest, compiles its original `POT` routine serially with GNU Fortran and LAPACK, and converts its outputs back to the fitted eV and Å units. Run these commands from the repository root:

```bash
python scripts/build_pes.py --system CH2BrCl --jobs 2
python -m unittest -v tests.test_ch2brcl_vt
python tests/verify_ch2brcl_vt.py /path/to/ANT2023_versionB/pot/BrCH2Cl-openmp.for
```

Two other reactive fits remain candidates. The public materials located for the two coupled ¹A″ states of neutral H₂S and the two-state H + O₂ ⇌ OH + O fit did not provide a complete original Fortran evaluator with its fitted parameters for independent verification. [H₂S photodissociation](https://doi.org/10.1039/D3CP03026A) · [H + O₂ exchange](https://doi.org/10.1021/acs.jctc.3c00291)

## ANT dissociation surfaces for HN₂ and HBr

Both modules use immutable parameter tables derived from the authors’ [ANT 2023 revision B Fortran release](https://doi.org/10.5281/zenodo.10011563). The comparison compiles the original fixed-form source separately with GNU Fortran at `-O0 -std=legacy -ffixed-line-length-72`. The 72-column setting preserves the sequence fields in the original HN₂ spline routines. Source checksums are recorded in the replay script.

| Model | Reaction and reference | Original outputs compared | Largest absolute energy / gradient difference |
|---|---|---|---|
| `HN2_KSW_1991` | HN₂ → H + N₂ in H,N,N order, with the ANT BS2 correction to the [Koizumi–Schatz–Walch fit](https://doi.org/10.1063/1.460768) | 18 energies and 162 Cartesian derivatives | 1.45 × 10⁻¹⁵ eV / 3.70 × 10⁻¹² eV/Å |
| `HBr_VTJ_2008` | HBr photodissociation in H,Br order, on the 12 [Valero–Truhlar–Jasper adiabatic states](https://doi.org/10.1021/jp800738b) | 192 energies and 1,152 analytic Cartesian derivatives at 16 geometries | 3.73 × 10⁻¹⁰ eV / 8.53 × 10⁻¹⁰ eV/Å |

HN₂ uses the release’s 40 × 10 distance–angle spline for the three Morse parameters, its short- and long-range continuations, and its H + equilibrium N₂ energy reference. The distributed evaluator subtracts the BS2 exponential correction. The NH + N channel is outside its scope. The test covers both N ends, linear and perpendicular arrangements, the spline boundaries, and separated H + N₂. The Cartesian derivative uses the release’s centered 0.001-bohr displacement. The independent driver calls the original `POT` in bohr and hartree.

HBr retains the eight distinct radial fits, their degeneracies and state order, and the release’s adiabatic ground-state minimum energy zero. The adapter accepts the paper’s 0.85–9 Å electronic-structure grid interval. The comparison includes both limits, the well, the switching region, and rotated bonds. It invokes the original `POT` and reverses its legacy unit conversions to recover the fitted eV and Å units. Near 9 Å large short-range terms cancel in the switching expression. The optimized native comparison at this endpoint uses absolute tolerances of 10⁻⁹ eV and 3 × 10⁻⁹ eV/Å. The tests preserve separate checks for every state and every gradient component.

The exported Fortran was also compared directly with both original evaluators on Linux x86-64 (GNU Fortran 8.5). Across the same geometries, the largest energy and gradient differences were 1.45 × 10⁻¹⁵ eV and 3.09 × 10⁻¹² eV/Å for HN₂, and 3.56 × 10⁻¹⁵ eV and 8.53 × 10⁻¹⁴ eV/Å for HBr. The table above reports the larger differences observed across the tested builds.

Only adiabatic energies and gradients are registered for HBr. The release explicitly flags its diabatic implementation as unverified. Its derivative-coupling assignments also leave the reverse of the (7,12) element zero when the forward element is nonzero. The ANT HOCO candidate remains pending because the archive includes `hoco.f` but omits its `traj.inc` include and interpolation inputs such as `IN_CNT`, `IN_ZMA` and `POT`.

The ANT release also contains three H–X–X models (`HX2ad.f`, `HX2exb.f`, and `HX2OH.f`) designed to test nonadiabatic dynamics algorithms. Their X sites are placeholders, so these are explicitly labeled benchmarks rather than physical chemical fits. MERIT exposes each model in both adiabatic and diabatic form. The reference fixture in `tests/data/hx2_ant_original.json` records 15 geometries per model, including the nine catalog points and bent, stretched, and near-crossing configurations. `tests/test_hx2_ant.py` compares all three independent matrix elements, both energies, all Cartesian matrix and energy gradients, and derivative-coupling magnitudes with the unmodified ANT Fortran. The signed matrix elements are retained in the original diabatic basis; coupling magnitudes account for arbitrary eigenvector phase. The original uses a 10⁻⁴ Å finite-difference step and the historical factor of 627.5095 kcal/mol per hartree, which the MERIT benchmark preserves.

Run the permanent comparison, or replay both original evaluators from the unpacked author release:

```bash
python -m unittest -v tests.test_ant_dissociation
python tests/verify_ant_dissociation.py /path/to/ANT2023_versionB/pot
```

To reproduce the bundled spline and fit tables, run `python scripts/import_ant_dissociation.py /path/to/ANT2023_versionB/pot` with GNU Fortran available. Installed evaluators and standalone exports need no ANT installation or external parameter files.

## HCN isomerization and Li + HF exchange

| Model | Domain and energy reference | Original comparison | Max absolute ΔE (eV) | Max absolute Δgradient (eV/Å) |
|---|---|---|---:|---:|
| `CNH_Makhnev_2018` | Global ground-state HCN ⇌ HNC fit for ¹H¹²C¹⁴N, in C,N,H order. Preserves the released energy shift and short-range walls. | 17 energies and 153 Cartesian components from five-point differences of original energies | 3.00 × 10⁻¹¹ | 2.79 × 10⁻⁶ |
| `LiFH_AP_IITK` | Li + HF ⇌ LiF + H, in Li,F,H order. The zero is set by the released HF equilibrium energy. | 17 wrapper energies and 153 Cartesian components from the original analytic radial derivatives | 6.22 × 10⁻¹⁴ | 3.56 × 10⁻¹⁵ |

The HCN evaluator uses the 277-parameter global MRCI+P-r table, the isotopic diagonal Born–Oppenheimer correction and the MVD1 scalar-relativistic correction enabled in the release. The deposition also contains a CBS table fitted to the low-energy HCN well. Its published domain ends before isomerization. The global fit is distinct from the 2001 VQZANO+ surface already in the catalog. [Paper](https://doi.org/10.1021/acs.jpca.7b10483) · [Original Fortran and parameters](https://doi.org/10.1021/acs.jpca.7b10483.s004)

The LiFH evaluator combines three diatomic curves with a seventh-degree, 98-term three-body expansion. The source wrapper accepts Li–F, Li–H and F–H distances in bohr. Its internal derivative routines return partials for Li–F, F–H and Li–H, which the comparison driver transforms independently to Cartesian coordinates. The source identifies this fit as `LiHF_AP`; the catalog preserves that identifier without assigning an AP generation. In the separate `LiHF_BO.f` candidate, the original initialization assigns `a3=a2e` with `a2e` undefined. The resulting HF repulsion exponent depends on that initialization. A GNU Fortran run with signaling NaNs and invalid-operation trapping stopped in setup. That fit remains deferred pending an authoritative parameter or corrected source. [IIT Kanpur Fortran collection](https://home.iitk.ac.in/~nsath/potentials.html)

Each fixture includes all nine catalog geometries and eight additional physical configurations. HCN covers both near-linear wells, bent isomerization geometries and the short-CN wall. LiFH covers separated channels, a bent abstraction geometry, stretched HF, compression and linear exchange. The references were compiled with GNU Fortran 16.2 at `-O0`. HCN uses independent five-point differences at 0.00004 Å against MERIT’s centered 0.00001 Å stencil. Cancellation near the HNC well limits gradient agreement. LiFH compares directly with analytic derivatives. Both replays use 0.529177210544 Å/bohr and 27.211386245981 eV/hartree.

The model-specific license records accompany the evaluators. The parameter modules are included in the repository. Run the permanent tests, or replay the original Fortran with downloaded originals:

```bash
python -m unittest -v tests.test_cnh_lifh_imports
python tests/verify_cnh_makhnev.py /path/to/jp7b10483_si_004.zip
python tests/verify_lifh_ap.py /path/to/LiHF_AP.f
```

## Dissociative adsorption and ammonia inversion in POLYRATE 17-C

| MERIT model | Coordinates and domain | Largest absolute energy / gradient component difference |
|---|---|---|
| `H2Ni_LD_LEPS_1986` | Two H atoms in the fixed Ni(100) substrate frame. The origin is a Ni site in the top layer, with vacuum along +z. The released 817-site fcc half-sphere is implicit. | 1.47 × 10⁻¹⁰ eV / 1.44 × 10⁻¹⁰ eV/Å |
| `NH3_MBMW_1984` | N, H, H, H. Local vibrational and umbrella-inversion model through the planar structure joining the two equivalent pyramids. | 4.56 × 10⁻¹² eV / 4.83 × 10⁻¹¹ eV/Å |

The nickel surface describes H₂ dissociation into two adsorbed H atoms. It retains the release’s finite cluster, cutoff, and energy shift. Supply absolute Cartesian coordinates for the two hydrogens. Translation relative to the substrate changes the energy. The one-H Ni(111) EAM models already in the catalog describe a different process. The ammonia fit uses the released C₃ᵥ equilibrium energy zero. Its domain is intramolecular inversion near equilibrium. [Lee and DePristo](https://doi.org/10.1063/1.450889) · [Maessen et al.](https://doi.org/10.1515/zna-1984-1017) · [POLYRATE 17-C release](https://comp.chem.umn.edu/polyrate/)

The independent fixture contains 15 geometries per surface, including all nine catalog points. The additional nickel points cover the released molecular, path-start and dissociated geometries, tilted approach, the cutoff shell, and asymmetric adsorption. The ammonia points cover both pyramids, the planar structure, two near-planar displacements and asymmetric stretch/bend motion. The checks compare all six or twelve analytic Cartesian components, exercise permutation of labeled Python inputs and independently difference energies at an asymmetric point. The core supplies π at working precision. The original fits use rounded values of π, which account for differences at the scale reported above.

Run the permanent comparison, then optionally replay the checksum-pinned original Fortran with an unpacked release:

```bash
python -m unittest tests.test_adsorption_inversion_fortran
python tests/verify_polyrate17_adsorption_inversion.py /path/to/polyrate17
```

The reference executables were built with GNU Fortran 16.2.0. The original driver reads bohr and returns hartree and hartree/bohr. The fixture converts to Å, eV, and eV/Å. GNU Fortran's `-fno-automatic` gives the old ammonia routine its expected static local arrays, including its partially assigned quartic-derivative array. The MERIT routine computes all six polynomial derivatives explicitly.

When both H atoms are outside all nickel cutoffs, the released embedding derivative divides by zero. MERIT uses the zero-density limit there. A separate test verifies the shifted gas-phase Morse energy and all six gradient components against the closed form. That point is excluded from the original-Fortran error statistics.

## Reactive surfaces with original Fortran references

The public energy unit is eV and Cartesian gradients are in eV/Å. Each fit has nine catalog geometries and a separate fixture from the original Fortran. The fixtures retain their native energy zeros. Each surface's adjacent `.license` file records the source, modifications and applicable terms.

| Surface | Reaction and native atom order | Derivative reference |
| --- | --- | --- |
| `Li2H_Global_MSA_2019` | Li + LiH ⇌ H + Li₂. H, Li, Li. The global 252-term fit returns absolute electronic energies. | Original Cartesian gradient. [Release](https://doi.org/10.3390/molecules24010026) |
| `H3COp_LFC_2010` | H₃⁺ + CO → H₂ + HCO⁺ or H₂ + HOC⁺. H, H, H, O, C. The 1,242 interpolation centers and their confidence metrics are embedded. | Original Cartesian gradient. [Fortran and example](https://doi.org/10.1021/jp1060182.s001) |
| `CH3Cl2m_Tucker_Truhlar_1990` | Cl⁻ + CH₃Cl identity substitution, surface S. C, Cl, H, H, H, Cl. | Original POLYRATE 17-C body-frame Cartesian gradient. [Paper](https://doi.org/10.1021/ja00165a013) · [POLYRATE](https://comp.chem.umn.edu/polyrate/) |
| `FNH3_FI_NN_2019` | F + NH₃ → HF + NH₂. H, H, H, N, F. | The authors supply energy only. Use the library's finite-difference interface for a gradient. [Paper](https://doi.org/10.1039/C9CP02113B) · [Fortran](https://github.com/apmtcc/AB-CDE/blob/cf80441fe5d67993c1fd824d6f1c800f67bdb4b6/PES/fnh3_finn.f) |
| `HCO_Song_2013` | H + CO ⇌ HCO, H, C, O. The interaction fit covers CO stretches of 1.65–2.85 bohr. The released energy includes the CO diatomic potential. | Centered differences of the original energy. [Fortran and examples](https://doi.org/10.1021/jp402470b.s001) |
| `FH2_SW_1996` | F + H₂ → HF + H. F, H, H. Spin-free Stark–Werner fit. | Centered differences of the original ABC energy. [Paper](https://doi.org/10.1063/1.471372) · [ABC release](https://doi.org/10.17632/r4ccz5y9xs.1) |
| `ClH2_BW4_ABC_2000` | Cl + H₂ → HCl + H. Cl, H, H. The ABC `BW4` fit retains the 50 eV ceiling of `clh2pt`. | Centered differences of the original ABC energy. [Paper](https://doi.org/10.1063/1.480574) · [ABC release](https://doi.org/10.17632/r4ccz5y9xs.1) |

**Chloride exchange uses the POLYRATE body frame.** Use the released orientation with the first chlorine on the positive z side of carbon and the second on the negative z side. Preserve the methyl hydrogen ordering (+x, −y, +y). The Cartesian force field depends on those axes even for a rigidly rotated copy of the same geometry. The `PROD1` and `START` inputs in the fixture show the convention.

The HCO fixture includes all 44 published sample rows. An additional comparison through the Python extension at all 4,401 released geometries differed from the original evaluator by at most 6.35 × 10⁻¹³ hartree.

Run the independent comparisons from the repository root with GNU Fortran and NumPy installed.

```bash
python -m unittest tests.test_li2h_global_msa_import tests.test_lfc_song_imports \
    tests.test_chloride_ammonia_originals tests.test_abc_reactive_import
```

The two ABC coefficient modules and the F + NH₃ fitted parameter module are included in MERIT. Preparation requires no download for these three surfaces. The source options remain available to regenerate and verify the bundled modules against their pinned releases.

```bash
python scripts/prepare_reactive_pes.py --abc-source /path/to/abc --fnh3-source /path/to/PES/fnh3_finn.f
```

Git and the Python source distribution carry the evaluators, importers, ABC coefficient modules and F + NH₃ fitted parameter module. The maintainer confirmed redistribution permission for these coefficients and fitted parameters on 2026-12-17. The original authors' programs are not included; preserve their notices in standalone exports. The HCO and H₃CO⁺ supplementary deposits specify CC BY-NC 4.0. Each surface's rights record accompanies its source. [ABC license](https://www.elsevier.com/about/policies-and-standards/open-access-licenses/elsevier-user/cpc)

## Oxygen–acetylene, spectroscopy and intermolecular potentials

These seven evaluators take Cartesian coordinates in angstrom, return energy in
eV, and provide numerical Cartesian gradients in eV/angstrom. Each has nine
catalog energies recorded from the original Fortran. The dedicated tests also
exercise geometries chosen for the individual fits.

| Surface | What the original Fortran comparison covers |
| --- | --- |
| `C2H2O_GRB_Singlet_2013` | O + acetylene on the singlet surface. All 40 Cartesian geometries in the authors’ two XYZ files are evaluated at their printed angstrom coordinates. The fit retains the length calibration of the deposited driver and its absolute electronic energy in hartree. [Fortran and test geometries](https://ccl.net/cca/software/SOURCES/FORTRAN90/potential_energy_surface_O_C2H2/index.shtml) |
| `C2H2O_GRB_Triplet_2013` | The independent triplet coefficient set is tested at the same 40 geometries. Both fits also have derivative checks and conserve energy under exchange of identical atoms. Their native Fortran atom order is H,H,C,C,O. [Original study](https://doi.org/10.1016/j.cplett.2013.09.060) |
| `LiOH_Koput_2013` | Koput’s ground-state lithium hydroxide potential from the OYT7 archive. Original energies in cm⁻¹ check linearity, bending and unequal stretches. [ExoMol OYT7](https://exomol.com/db/LiOH/7Li-16O-1H/OYT7/7Li-16O-1H__OYT7__model.zip) |
| `SiH4_OY2T_2017` | Refined ground-state silane potential from the OY2T release. Comparisons use the released evaluator and coefficients in cm⁻¹ and include asymmetric distortions and hydrogen permutations. [ExoMol OY2T](https://exomol.com/models/SiH4/28Si-1H4/OY2T/) |
| `H3p_PPKT_Fit2_2000` | Global H₃⁺ Fit 2 from the ExoMol DVR3D distribution. The comparisons preserve the original hartree energy zero and include equilateral, distorted and dissociating geometries. [DVR3D evaluator](https://github.com/ExoMol/dvr3d/blob/81c6ab0449450c7414f4d2dafce39f638481368d/H3%2BJacobi/source/pot_h3p.f90) |
| `HeH2O_SAPT_2002` | Rigid He–water interaction. The angle-resolved Hibridon `HEH2OSAPT` evaluator supplies reference energies in cm⁻¹ for axial, in-plane and out-of-plane approaches, the minimum and the long-range tail. [Hibridon release](https://github.com/hibridon/hibridon/tree/27b79222d0e09d1ea39de6651d465c932125654b/tests/h2ohe) |
| `WaterCluster_CCpol23_2014` | The revised CCpol23+ evaluator returns the interaction energy of rigid water monomers in hartree. Supply coordinates in consecutive O,H,H groups. Tests cover dimers, trimers and larger clusters, alongside derivatives and a long-range trimer case. The original uncut three-body term has a documented unphysical tail at large separations. [Author release and errata](https://www.physics.udel.edu/~szalewic/ccpol23/) |

The source and license records beside the evaluators identify the reference
versions and their terms. The deposited GRB and CCpol23+ archives contain no
explicit redistribution license.

Run the independent comparisons and the standalone TCP checks from the repository
root in an environment with NumPy and GNU Fortran.

```sh
python -m unittest -v tests.test_c2h2o_grb_import tests.test_koput_oy2t_ppkt_import \
    tests.test_heh2o_sapt_import tests.test_watercluster_ccpol23_import \
    tests.test_new_batch_providers
```

## Seven triatomic fits verified against the original Fortran

The public interfaces use Cartesian coordinates in angstrom and energies or
matrix elements in eV. Each fit includes a source and license record beside
its implementation. The release fixtures under `tests/data` use the original
programs' energy zeros and units. Cartesian gradients are numerical.

| Catalog key | Upstream evaluator and independent checks |
| --- | --- |
| `SiH2p/SiH2p_2state_NN_2024_DPEM` | Li et al. spin-free `ffpes`. Both diagonal energies, the signed coupling, hydrogen exchange and the short-range cap are checked. [Evaluator](https://doi.org/10.60893/figshare.jcp.26264147.v1) · [Weights](https://doi.org/10.60893/figshare.jcp.26264141.v1) |
| `BeH2/BeH2_2state_NN_2025_DPEM` | Zhao et al. `behhpes`. Checks include full matrices, hydrogen exchange and approach to the H–H midpoint. The coupling has no unique limit when Be is exactly at the midpoint. [Evaluator and weights](https://doi.org/10.60893/figshare.jcp.30743939.v1) |
| `CNH/CNH_VQZANOplus_2001` | ExoMol DVR3D `potv`, including its relativistic and adiabatic corrections. Eleven geometries cover linear HCN and HNC, bent configurations and the fitted domain's repulsive walls. A gradient stencil crossing a wall samples a discontinuity. [DVR3D release](https://github.com/ExoMol/dvr3d/tree/81c6ab0449450c7414f4d2dafce39f638481368d/HCN) |
| `H2S/H2S_AYT2_2016` | The standalone ExoMol PES-Y0125 `poten` provides neutral H₂S reference energies in cm⁻¹. Cases include the quadratic continuation above 50,000 cm⁻¹. [AYT2 release](https://exomol.com/models/H2S/1H2-32S/AYT2/) |
| `H2O/H2O_PES15K_2018` | The PES15k `potv` for H₂¹⁶O provides energies in hartree. Its fixture includes unequal stretches and high-energy geometries. [PES15k release](https://doi.org/10.6084/m9.figshare.5759709.v2) |
| `H2O/H2O_HOT_WAT_2020` | The HOT_WAT `potv` for H₂¹⁶O supplies a separate set of reference energies, including the switch to its high-energy fit. The two water fits retain their individual energy zeros. [HOT_WAT supplement](https://doi.org/10.5194/acp-20-10015-2020-supplement) |
| `HeCO/HeCO_SAPT_1997` | Hibridon's `hecopot` returns the He–CO interaction energy for variable CO length. The angle is zero for linear C–O–He. The fixture checks both ends of the CO axis and the skew minimum. [Hibridon release](https://github.com/hibridon/hibridon/blob/27b79222d0e09d1ea39de6651d465c932125654b/tests/heco/pot_heco_sapt.F90) |

Run the original-release comparisons from the repository root with NumPy and
GNU Fortran installed.

```sh
python -m unittest tests.test_xh2_diabatic_import tests.test_cnh_vqzanoplus_import \
    tests.test_water_spectroscopic_import tests.test_heco_h2s_import -v
```

## Current import set

| Surface | Status | Main remaining work |
| --- | --- | --- |
| H3O2m_sGDML_2024 | Implemented and independently compared | None; all 50 released checkpoints, catalog, and standalone gates pass |
| H2O_PJT_1996 | Implemented and independently compared | None; released checkpoint, catalog, and standalone gates pass |
| C4H4N2O2_Uracil_VCM_2015_DPEM | Implemented and independently compared | None; four-state Cartesian vibronic model passes |
| H2_H2O20_SPCE_2005 | Implemented and independently compared | None; fixed-cage Cartesian adapter and standalone gates pass |
| C6H6O_Phenol_Lan_2005 | Implemented and independently compared | None; reduced two-coordinate PES and DPEM adapters pass |
| Ar2_Buckingham_1938 | Implemented and independently compared | None; released energy and radial derivative checkpoints pass |
| H5O2p_PIP_2005 | Implemented and independently compared | None; released energy/gradient, catalog, and standalone gates pass |
| H7p_PIP | Implemented and independently compared | None; catalog and standalone gates pass |
| HNi_EAM5_1995 Ni(111) adapter | Implemented and independently compared | None; canonical fixed-slab catalog and standalone gates pass |
| HNi_EAM6_1996 Ni(111) adapter | Implemented and independently compared | None; canonical fixed-slab catalog and standalone gates pass |
| HNi_EAM7_1998 Ni(111) adapter | Implemented with documented release repair | None; canonical fixed-slab catalog and standalone gates pass |
| CH4Ni_EAM6_J1_1996 Ni(111) adapter | Implemented and independently compared | None; all six released checkpoints, catalog, extension, and standalone gates pass |
| H3m_AS_2004 | Implemented with documented release repairs | None; catalog and standalone gates pass |
| HeH2p_DIM_1976 | Implemented and independently compared | None; catalog and standalone gates pass |
| HeH2p_MTJS_1987 | Implemented and independently compared | None; catalog and standalone gates pass |
| LiH2p_Ground_2003 | Implemented and independently compared | None; catalog and standalone gates pass |
| LiH2p_Excited_2003 | Implemented and independently compared | None; catalog and standalone gates pass |
| CH2OH two/three-state | Implemented and independently compared | None; catalog and standalone gates pass |
| Malonaldehyde MHT 2014 | Implemented and independently compared | None; catalog and standalone gates pass |
| CH2O2 Tew formic acid 2016 | Implemented and independently compared | None; released energy/gradient, catalog, and standalone gates pass |
| HOPO Tew | Implemented and independently compared | None; released energy/gradient, catalog, and standalone gates pass |
| H3FO Tew H2O-HF 2022 | Implemented and independently compared | None; embedded fit, released energy/gradient, catalog, and standalone gates pass |
| Malonaldehyde Bowman/Braams 2008 | Blocked: released archive omits the PES library source | Locate the source behind `libpes.a`; coefficient files alone are insufficient |
| C2H4O4 formic-acid dimer | Implemented and independently compared | None; catalog and standalone gates pass |
| CO2 five-state RKHS | Implemented and independently compared | None; catalog and standalone gates pass |
| O+C2H2 ground-triplet PIP-NN | Existing implementation independently audited | None; released 14-geometry example agrees |
| BrHCl BLM extended LEPS | Implemented and independently compared | None; catalog and standalone gates pass |
| C7H8S Ia, II, S1.8, S2.0, and S2.5 APRP pairs | Implemented and independently compared | None; all ten interfaces pass |
| CH2O2 local PIP-NN | Implemented and independently compared | None; embedded three-network ensemble passes |
| FH2 5SECGM4 | Implemented from the released evaluator | None; catalog and standalone gates pass |
| H3 LSTH | Implemented from the released evaluator | None; embedded spline and catalog gates pass |
| HCl-H2O Bowman-Mancini PIP 2013 | Implemented and independently compared | None; immutable 1,603-term fit passes |
| N4 MEG2 2020 | Implemented and independently compared | None; catalog and standalone gates pass |
| NH3 two-state Surfgen 2012 | Implemented and independently compared | None; adiabatic and diabatic interfaces pass |
| ArN2_Klos_2019 | Implemented and independently compared | None; 63 released checkpoints, catalog, and standalone gates pass |
| HeCH_Klos_2015 | Implemented and independently compared | None; 63 released two-component checkpoints pass |
| HeCrH_Klos_2016_RCCSDT | Implemented and independently compared | None; 63 rebuilt-release checkpoints pass |
| HeCrH_Klos_2016_MRCISDQ | Implemented and independently compared | None; 63 rebuilt-release checkpoints pass |
| N3+ four-surface RKHS family | Implemented and independently compared | None; 36 release checkpoints, catalog, and standalone gates pass |
| N3_4App_RKHS_2024 | Implemented and independently compared | None; nine release checkpoints, catalog, and standalone gates pass |
| N2O triplet RKHS pair | Implemented and independently compared | None; 18 release checkpoints, catalog, and standalone gates pass |
| NO2 three-surface RKHS family | Implemented and independently compared | None; 27 release checkpoints, catalog, and standalone gates pass |
| CNO three-surface RKHS family | Implemented and independently compared | None; 27 release checkpoints, catalog, and standalone gates pass |
| HeH2p FCI, MRCI+Q+LR, and MP2 RKHS family | Implemented and independently compared | None; 27 release checkpoints, catalog, and standalone gates pass |
| NeH2p CCSD(T) RKHS | Implemented and independently compared | None; nine release checkpoints, catalog, and standalone gates pass |
| CH3CN_CC_PIPNN_2025 | Implemented and independently compared | None; nine release checkpoints, catalog, and standalone gates pass |
| H4O_CC_MRCI_PIPNN_2022 | Implemented and independently compared | None; nine release checkpoints, catalog, and standalone gates pass |
| H4S2_CC_PIPNN_2024 | Implemented with documented release repair | None; nine corrected release checkpoints, catalog, and standalone gates pass |
| CH5O_CC_PIPNN_2020 | Implemented and independently compared | None; nine release checkpoints, catalog, and standalone gates pass |
| NH4m_CC_PIPNN_2022 | Implemented and independently compared | None; nine release checkpoints, catalog, and standalone gates pass |
| CH4_MRCI_PIPNN_2015 | Implemented and independently compared | None; nine release checkpoints, catalog, and standalone gates pass |
| H4SiCl_CC_PIPNN_2022 | Implemented and independently compared | None; nine release checkpoints, catalog, and standalone gates pass |
| C3 singlet DMBE-II 2018 | Implemented and independently compared | None; nine release checkpoints, catalog, and standalone gates pass |
| C3 DMBE/ES/SS beta 10 and beta 50 | Implemented with documented release repair | None; 18 release checkpoints, catalog, and standalone gates pass |
| CO2-CO FI-NN 2025 | Implemented and independently compared | None; nine release checkpoints, catalog, and standalone gates pass |
| OH3-CXZ 2013 | Implemented and independently compared | None; released 160-point reaction path and embedded-network gates pass |
| NaH2p_3D_RKHS_2008 | Implemented and independently compared | None; released well and grid checkpoints, catalog, and standalone gates pass |
| AgAuHm_NN_2024 | Implemented and independently compared | None; rebuilt-release network checkpoints, catalog, and standalone gates pass |
| N2O_Ames1_2023 | Implemented and independently compared | None; rebuilt-release spectroscopic checkpoints, catalog, and standalone gates pass |
| N2O_Ames_B1b_2025 | Implemented and independently compared | None; rebuilt-release spectroscopic checkpoints, catalog, and standalone gates pass |
| N2O_D2n_2026 | Implemented and independently compared | None; rebuilt-release spectroscopic checkpoints, catalog, and standalone gates pass |
| N2O_D2nB_2026 | Implemented and independently compared | None; rebuilt-release spectroscopic checkpoints, catalog, and standalone gates pass |
| O3_1Ap_RKHS | Implemented and independently compared | None; released fast-RKHS checkpoint, catalog, and standalone gates pass |
| CH2O_RKHS | Implemented and independently compared | None; rebuilt-release energy and analytic-gradient checkpoint, catalog, and standalone gates pass |
| CS2_Ames1_2024 | Implemented and independently compared | None; rebuilt-release spectroscopic checkpoints, catalog, and standalone gates pass |
| N2O_1Ap_RKHS_2020 | Implemented and independently compared | None; nine released-evaluator checkpoints, catalog, extension, and standalone gates pass |
| OCS_Ames1_2025 | Implemented and independently compared | None; both published checkpoints, catalog, extension, and standalone gates pass |
| HeCO2_MB_PIP_2026 | Implemented and independently compared | None; nine released test-set checkpoints, catalog, extension, and standalone gates pass |
| CN2 RKHS 2021 | Blocked: authoritative repository omits two of three arrangement fits | Obtain the six missing RKHS data and weight files from the authors |

## NaH2p, AgAuHm, N2O Ames-1, and CS2 Ames-1 batch

`NaH2p_3D_RKHS_2008` was rebuilt from Zenodo record `17459032`. The
released 1,847-point Jacobi grid, RKHS coefficients, and 42-point H2 spline
are immutable Fortran parameters. The evaluator reuses the core Jacobi
adapter, reciprocal-power kernel, associated Legendre polynomials, cubic
spline, finite differences, and CODATA unit conversions. At the published
well geometry the released program returns `-1184.3224411793703` inverse
centimeters. The modern evaluator returns `-1184.3220587398243` inverse
centimeters after replacing the release's rounded bohr and wavenumber
conversions with the canonical library values.

`AgAuHm_NN_2024` was rebuilt from authoritative repository revision
`bc10ef45597146a8b7decf284c333835e9bdb90e`. Its released 3-30-30-1
min--max network is embedded beside the PES and evaluated by the shared neural
network core. Rebuilt-release and modern energies agree within `1.4e-12` eV
at both independently selected triangular geometries.

`N2O_Ames1_2023` and `CS2_Ames1_2024` were rebuilt from Zenodo records
`7888194` and `14957138`. Their coefficients remain PES-owned while the shared
Ames polynomial, damping, and dissociation-continuation algebra lives in the
core. At distorted checkpoints the modern and released energies differ by
less than `2.5e-11` hartree; the difference is the canonical CODATA
inverse-centimeter conversion. Both surfaces provide numerical Cartesian
gradients through the shared finite-difference implementation.

## N2O refined, O3, and CH2O RKHS batch

The three refined N2O surfaces share the Ames spectroscopic functional form
with `N2O_Ames1_2023`, but retain independent released polynomial,
dissociation, and damping parameters. Their immutable generators preserve the
release-file digests, and the public evaluators provide canonical eV energies
and numerical Cartesian gradients. The nine regression geometries include
near-linear and bent structures that distinguish the B1b, D2n, and D2nB fits.

`O3_1Ap_RKHS` embeds the released three-arrangement fast lookup representation
and its asymptotic diatomic curves. Reusing that representation is numerically
important because directly contracting the ill-conditioned released RKHS
coefficients loses several microelectronvolts. The modern equilateral
checkpoint differs from the independently rebuilt release by less than
`4e-11` eV.

`CH2O_RKHS` embeds all 3,200 released training geometries and coefficients,
uses the core reciprocal-power kernel, all-pair distance Jacobian, and gradient
chain rule, and preserves the released C--O--H--H atom order. At the distributed
example geometry, rebuilt-release and modern energies agree within `5e-7` eV
and Cartesian gradients within `2e-7` eV/angstrom. The difference is bounded
floating-point cancellation in the rebuilt least-squares coefficients.

## N2O singlet, OCS, and He--CO2 batch

`N2O_1Ap_RKHS_2020` embeds the released fast RKHS lookup tensor from the
MMunibas N2O release and reuses the generalized core TS2/RP2 fast evaluator.
The public Cartesian adapter preserves the released N--N--O Jacobi convention.
Nine independently evaluated release points agree within `4.3e-6` eV. The
authors' fast contraction combines large cancelling lookup sums; even its
GNU Fortran `-O0` and `-O2` builds differ by about `2e-6` eV, so the focused
test uses a measured `6e-6` eV cross-optimization tolerance.

`OCS_Ames1_2025` was rebuilt from Zenodo record `14957224`. Its immutable
coefficients remain PES-owned, while the generalized Ames core supplies the
half-angle polynomial, asymmetric stretch damping, bend damping, and
dissociation continuation. The modern evaluator reproduces the release
checkpoints `35.34484` and `10638.97459` inverse centimeters.

`HeCO2_MB_PIP_2026` was rebuilt from Zenodo record `22911016`. The released
one-body and two-body PIP coefficients and generated bases are immutable
PES-owned parameters; pair distances and unit conversions use the core.
Direct evaluation of the released C++ expressions at the first nine author
test-set geometries agrees with the modern evaluator within `2e-12` eV.
All three installed evaluators perform no runtime file I/O and provide
numerical Cartesian gradients through the shared finite-difference core.

## CQPES PIP-NN batches

Seven full-dimensional PIP-NN surfaces were rebuilt from CQPES Model-Zoo
revision `40bfcc3c4a72d763dc77f4081e1de60980a44af7`. Their released network
files and generated PIP bases are compiled into immutable, PES-owned Fortran
modules. The installed evaluators perform no setup call or runtime file I/O;
all pair distances, neural-network evaluation, finite differences, kinds,
status handling, and public unit conversions use shared core facilities.

The modern implementations were compared with independently compiled author
evaluators at nine physical geometries per surface. Maximum absolute energy
differences are `2.72e-9` hartree for CH3CN, `5.57e-8` hartree for H4O,
`1.30e-8` hartree for CH5O, and `4.41e-9` hartree for NH4-. H4S2 agrees to
`6.83e-13` hartree after one documented release repair: the author wrapper
assigns its `-797.91758610` hartree energy zero from an unsuffixed default-real
literal, shifting every result by `-1.6439062505924085e-5` hartree before
promotion to binary64. The modern source uses an explicit working-precision
literal and therefore retains the published decimal value. H4S2's neural
network output is in inverse centimeters, unlike the electronvolt outputs of
the other four fits; its wrapper preserves the published fitted conversion
contract explicitly.

The second batch adds the three-network methane MRCI-F12 fit and the reactive
Cl + SiH4 CC fit. Both agree with independently compiled author evaluators at
nine geometries: methane to roundoff and H4SiCl within `3.64e-12` eV. The
H4CClO-CC-2020 and H4CFO-CC-2019 Model-Zoo releases were also evaluated at
nine geometries each. Their bases and network parameters are the models
already exposed as `CH4OCl_PIPNN` and `CH4OF_PIPNN`; the public evaluators
agree within `1.41e-12` and `2.88e-13` eV, respectively. Duplicate callable
aliases and duplicate parameter modules were therefore not added.

## Import boundary notes

### CO2-CO, OH3-CXZ, and CN2 candidate audit

`CO2CO_FINN_2025` was rebuilt from authoritative repository revision
`e6c89403c45f811abb2839df338af841103761d7`. Its two released neural-network
parameter files are generated into immutable PES-owned Fortran parameters,
while pair distances, the neural-network kernel, gradient chain rule, kinds,
status handling, and public unit conversions come from the core. The modern
evaluator was compared with the rebuilt release at nine geometries drawn from
the distributed ab-initio batches. The largest differences are below
`2.6e-6` eV for energy and `3.1e-5` eV/angstrom for gradients; these small
changes are caused by replacing the release's rounded conversion constants
with the library's canonical CODATA values.

`OH3_CXZ_2013` was rebuilt from authoritative repository revision
`b2d27eae98deb051a897de7a1f783f3a965a64eb`. All four segmented-network files
are immutable PES-owned parameters. The structured evaluator replaces the
released permutation `GOTO` flow and uses the shared finite-difference and
unit facilities. Its energy kernel agrees with the rebuilt release at all 160
distributed reaction-path geometries to within `5.2e-14` eV when both are
compared using the release's legacy `27.2116` hartree-to-eV multiplier. The
public evaluator returns the same model through the library's canonical
CODATA conversion.

The requested global CN + N RKHS release was audited at authoritative
repository revision `def652395d6f02c74374d0bf5c76cc5a437c0a00`. The source
unconditionally reads three arrangement fits. Only `data1.txt`, `w_tot1.dat`,
and `w_r1.dat` are published; `data2.txt`, `w_tot2.dat`, `w_r2.dat`,
`data3.txt`, `w_tot3.dat`, and `w_r3.dat` are absent from every published
revision and branch. An arrangement-1-only evaluator is not the published
global PES, so no callable surface or invented coefficients are included.
The regression fixture records this blocked state explicitly.

The fully variable Ni surface/cluster models still require a separate
variable-atom/environment contract and are not disguised as fixed-size
molecular PESs. The first Ni import is therefore an explicit adapter for the
released canonical 698-atom fixed Ni(111) configuration with one active H
coordinate. EAM5, EAM6, and EAM7 now share that explicit adapter contract.
The methane/Ni release uses a different explicit fixed-environment contract:
four active H atoms and one active C atom, in that order, above the released
397-atom Ni(111) secondary zone. Its implementation is tracked separately as
`CH4Ni_EAM6_J1_1996`. Movable-Ni configurations and alternate crystal faces
remain in the variable-environment batch.

POTLIB's `C2O2` archive was also audited. It is the same three-network model
already exposed as `COCO_PIPNN`, so a second callable name and a duplicate
parameter module were deliberately not added.

## David Tew PES collection

All four entries published at `https://davidtew.uk/pes/` are represented. The
malonaldehyde download is the source already modernized as
`malonaldehyde_MHT_2014`; its released-source SHA-256 is
`90aa74312151706bed35b3d1ac15a9f2e6ad63229ae50d97df4c6da0f92b830f`, so no
duplicate alias was added. The other three releases are exposed as
`CH2O2_Tew_2016`, `HOPO_Tew`, and `H3FO_Tew_2022`.

The formic-acid and HOPO DATA statements were converted to immutable fit
parameters while retaining the released binary64 evaluation behavior. At the
published equilibrium geometries, modern and released energies agree within
`8e-12` eV and analytic Cartesian gradients within `7e-8` eV/angstrom. The
H2O-HF release originally read 42,240 Gaussian indices and 42,240 Gaussian
parameters from an external file. They are now an immutable PES-owned module;
the installed evaluator performs no setup call and opens no data file. Its
equilibrium energy agrees with the rebuilt release within `5e-14` eV and its
gradient within `4e-8` eV/angstrom. The focused test also checks every analytic
gradient component against an independent centered finite difference.

## H3O2m sGDML and POTLIB alias audit

The requested POTLIB `N4_1A_MB-PIP-MEG3` and
`N2O2_3A_MB-PIP-MEG2` releases were already present as `N4_1A_ZV` and
`N2O2_3A_ZV`, respectively. Their source metadata, fit coefficients, updated
pair potentials, and distributed two-geometry outputs identify them as those
exact releases, so duplicate callable aliases were not added.

`H3O2m_sGDML_2024` embeds the authors' 3,000-point binary64 model and evaluates
all 12 oxygen/hydrogen permutations through the shared Matérn-5/2 sGDML core.
The 36,000 expanded descriptor records in the released text model are
reconstructed losslessly from the 3,000 base records and the published
permutation map. No model file is opened at runtime and no setup call or saved
mutable state is required.

GNU Fortran on Intel and ARM reduces the 36,000 kernel contributions in a
different order. The largest observed cross-platform energy difference is
`3.862e-9` eV, so the regression checker permits `5e-9` eV for this surface
only; every other PES retains the catalog default of `5e-10` eV.

Independent evidence was obtained by rebuilding commit `6dade4a` of the
authors' H3O2M Fortran evaluator with gfortran and comparing all 50 distributed
geometries in bohr. After applying the canonical CODATA 2022 public boundary,
the largest energy difference is `2.25e-9` hartree and the largest Cartesian
gradient difference is `3.82e-9` hartree/bohr. The nine catalog geometries use
two released configurations plus their controlled interpolations and
distortions. The test-only NPZ archive is retained as generator provenance;
the installed Fortran module contains the immutable parameters directly.

## 2026 POTLIB completion batch

This batch adds 18 callable interfaces and raises the catalog from 384 to 402
surfaces. Every new runtime is self-contained: released text parameters are
kept as provenance fixtures and generated into immutable Fortran modules, but
installed evaluators perform no file I/O and require no setup call.

The released CH2O2 local PIP-NN minimum evaluates to `-1.8556e-4` eV in both
implementations. The HCl-H2O 2013 minimum is
`-536.73159603777935` hartree in the released program and
`-536.7315960376366` hartree after the CODATA 2022 public-coordinate
conversion. The NH3 reference Hamiltonian has diagonal elements
`0.015036404252298` and `0.214925976476203` hartree in the rebuilt Surfgen
2.8.5 evaluator; the modern adiabatic interface returns the corresponding
`0.40916189` and `5.84843376` eV values.

The five added C7H8S parameterizations were rebuilt from their authoritative
POTLIB source at the first catalog geometry. Their released adiabatic energies
in hartree are, respectively: Ia `(5.6575397244, 6.1114383704,
6.2563635693)`, II `(5.6575397215, 6.1114266102, 6.2547584860)`, S1.8
`(5.6575397259, 6.1114391251, 6.2572688934)`, S2.0 `(5.6575397278,
6.1114401262, 6.2584872554)`, and S2.5 `(5.6575397326, 6.1114425576,
6.2615332311)`. The modern interfaces reproduce them after applying the
release's independently rounded coordinate boundary and the canonical CODATA
energy conversion. Each adiabatic/DPEM pair uses the same owned evaluator and
is checked at nine geometries.

The released N4 MEG2 evaluator returns `457.2551111154461` kcal/mol at the
first catalog geometry; the modern result is `457.2551130032926` kcal/mol.
The `1.9e-6` kcal/mol difference follows from the canonical public conversion
rather than a change to the 276 fit coefficients or the pair and D3 terms.
BrHCl BLM, FH2 5SECGM4, and H3 LSTH retain their released functional forms and
coefficient spelling while replacing COMMON/BLOCK-DATA/ENTRY lifecycles with
ordinary module ownership. LSTH's 87-point H2 spline is compiled directly into
the surface. All three pass strict compilation, nine-geometry numerical
regression, and standalone export.

## CH4Ni_EAM6_J1_1996 import contract

The public geometry contains `H,H,H,H,C` in angstrom. The 397 released Ni(111)
coordinates, all fit coefficients, and the density-to-pseudodistance maps are
immutable source parameters. Evaluation performs no setup call or runtime file
I/O. The energy is the sum of four generalized two-state DIM roots, the fixed
slab's density-dependent nickel embedding contribution, and the modified J1
methane bending term. First derivatives are evaluated from the same stateless
energy kernel using the shared centered finite-difference utility until the
released analytic chain rule has been independently reconstructed and audited.

The release has one numerically significant initialization defect. Carbon
declares ten orbital coefficients and its density loop visits all ten, but the
setup loop initializes only `NTS+NTP=4` radial prefactors. The six remaining
COMMON-block values happen to be zero in the distributed executable. The
modern evaluator makes that released behavior deterministic by retaining the
four initialized carbon radial terms explicitly; enabling the other published
coefficients would define a different surface and fails the released energy
checkpoints.

Independent component references were captured from a rebuilt authoritative
evaluator at all six distributed geometries. In hartree, the EAM/DIM and
modified-J1 contributions are respectively: `(-1.7594223550e-5,
1.7646716880e-5)`, `(1.9421758751e-2, 6.5940727505e-3)`,
`(5.1886733836e-2, 6.2008948652e-3)`, `(-1.1013728212e-2,
1.1774060522e-2)`, `(8.6729064300e-3, 1.3627036775e-2)`, and
`(3.2840793670e-3, 6.6481739535e-3)`. With the separated-slab zero aligned to
the release, the modern totals differ by at most `0.0017` kcal/mol over all six
geometries. This envelope comes from using the shared full-precision `PI` and
NIST CODATA 2022 boundary conversions instead of the rounded release constants.
At the asymmetric `geom3` checkpoint, the centered numerical gradient agrees
with 14 of the 15 printed release components within `1.3e-6` hartree/bohr; the
carbon z component differs by `1.3e-5` hartree/bohr from the release's analytic
chain rule. The numerical derivative is retained because it differentiates the
audited energy kernel directly. The six component and total-energy comparisons,
nine catalog geometries, strict compilation, Python extension, and standalone
export are the acceptance gates for the import.

The released Bowman/Braams malonaldehyde archive is different: its two source files are only
a command-line shell around a precompiled `libpes.a`. The module that owns
`pes0_init`, `pes1_init`, and `pes_h4c3o2s_pot` is supplied only as compiler-
specific module and object files. Importing the coefficient files without that
missing functional-form source would not reproduce the published surface, so
this entry remains blocked rather than being reverse engineered from binaries.

## Malonaldehyde MHT 2014 independent evidence

The Mizukami-Habershon-Tew release is a complete source evaluator for the
enol-malonaldehyde chelate and non-chelate regions, fitted to 14,757
fc-CCSD(T)(F12*)/def2-TZVP energies. Its 9 Morse, 80 one-dimensional, 1,728
two-dimensional, and 1,741 three-dimensional Gaussian terms are stored as
immutable parameters. The installed evaluator uses the shared all-pair
distance/Jacobian and internal-to-Cartesian gradient utilities; it performs no
runtime file I/O or initialization.

The authors' source was compiled in binary64-default mode and evaluated at the
published minimum plus seven independent distortions. Modern and released
energies agree exactly at all eight geometries, while the largest difference
among the 216 analytic Cartesian-gradient components is `1.2e-16`
hartree/bohr. A normal legacy build rounds the unsuffixed fit literals through
default real and differs by as much as `1.3e-7` hartree; the working-precision
module deliberately preserves the published decimal coefficients instead.

## HNi_EAM5_1995 independent evidence

POTLIB distributes EAM5 as a variable-atom program plus three environment
files. The fixed-size MERIT adapter embeds the released `potfile1`
Ni(111) environment: one active H atom and 698 fixed Ni atoms. The evaluator
reconstructs the electron densities, piecewise nickel and hydrogen embedding
energies, screened pair interaction, and analytic H gradient without COMMON
blocks, mutable initialization, global units, or runtime data files. The
historical fixed Ni-Ni pair energy is intentionally omitted, as in the
released secondary-zone algorithm.

At the two released Ni(111) test geometries, the modern energies differ from
the ordinary legacy build by about `5e-4` kcal/mol after retaining the zero
of separated H plus slab. The remaining change comes from using binary64 fit
coefficients and the shared NIST CODATA 2022 bohr conversion rather than the
release's rounded default-real literals and `0.52917706` factor. All three
analytic H-gradient components retain the released values to the printed
test precision; an independent centered-difference check agrees within
`1.2e-8` eV/angstrom.

## HNi_EAM6_1996 and HNi_EAM7_1998 independent evidence

The POTLIB EAM6 and EAM7 releases use the same canonical 698-atom `potfile1`
Ni(111) environment and nickel fit parameters. Their modern adapters therefore
share one immutable environment module and one stateless EAM runtime while
retaining the version-specific hydrogen embedding and effective-charge
branches. Only the active H coordinate is public; fixed-fixed pair energies
are omitted exactly as in the released secondary-zone algorithm. The shared
runtime contains no setup call, mutable saved state, global unit, or external
file dependency.

At the two released `geom1` and `geom2` checkpoints, modern EAM6 energies
differ from the published test output by at most `1.3e-4` kcal/mol and EAM7 by
at most `1.3e-4` kcal/mol. The small differences follow from binary64 fit
literals, the shared full-precision `PI`, and NIST CODATA 2022 boundary
conversions in place of rounded release constants. All active-H gradient
components agree with the printed legacy values. Independent centered
differences agree with the analytic gradients within `4.9e-8` eV/angstrom.
The separated H-plus-slab limit is retained as exactly zero.

The released EAM7 source initializes its auxiliary embedding values only when
the local density exceeds `0.5`, but later consumes them unconditionally. The
modern branch explicitly assigns zero below that threshold, which is the
continuous inactive-correction value and removes the compiler-dependent
uninitialized result without changing the published checkpoints.

## H3m_AS_2004 independent evidence

The authoritative Panda-Sathyamurthy source computes two isotropic
polarizability branches as `alpha01` and `alpha02` but then selects undefined
variables named `alpha1` and `alpha2`. The latter name is subsequently reused
for the anisotropic polarizability. Consequently, an asymptotic calculation
compiled with signaling-NaN initialization returns NaN. The release also
leaves `etot` undefined when its switching argument is exactly one. The modern
evaluator repairs the branch to select `alpha01` below 4 bohr and `alpha02`
above it—the two expressions meet there—and gives the switch boundary its
continuous limiting value.

The corrected fixed-form source was rebuilt with binary64 default literals and
compared at eight compact, switching-region, and asymptotic geometries. Away
from the exact piecewise boundary, the largest modern/legacy difference is
`2.4e-13` hartree. At a reconstructed nominal 4-bohr distance, the difference
is `9.3e-9` hartree because roundoff places the Cartesian reconstruction on the
other side of the published branch. The modern evaluator also identifies the
shortest H-H distance as the H2 asymptotic fragment; permutations of the three
atoms agree within `1.8e-14` hartree. The release's 10 pair coefficients and 43
three-body terms are immutable module parameters, with no `DATA`, implicit
typing, initialization, external files, or global state.

## C2H4O4 formic-acid dimer independent evidence

The released Qu-Bowman formic-acid dimer package contains 3,764 generated
Fortran source units, a precompiled invariant library, and external PES and
dipole coefficient files. The energy evaluator's transitive closure was first
reduced to 38 modules and then algebraically specialized for its fixed
four-H/four-O/two-C partition and degree-four fit. Unreachable degree-five and
higher generated terms and the independent dipole branch were excluded. The
installed runtime contains a 1,784-term invariant basis and the exact 1,784
released PES coefficients; it has no initialization, runtime file I/O, or
compiler-specific binary library.

The specialized basis was compared term-for-term with the full released
invariant engine at all 13,475 geometries in `pts.dat`. The largest energy
difference was exactly zero in binary64. The public evaluator uses the shared
NIST CODATA 2022 angstrom/bohr and hartree/eV conversions. Strict source and
standalone Fortran 2018 builds pass, and the standalone example reports energy,
finite-difference gradient, and finite-difference Hessian without external
data files.

## CO2 five-state RKHS independent evidence

The released `CO2-PESs` evaluators and RKHS toolkit were rebuilt with GNU
Fortran for the `1A'`, `1A"`, `(2)1A'`, `3A'`, and `3A"` states. At the
release's asymmetric `rOO=2.4`, `rOC=2.3`, and `rCO=4.5` bohr geometry, the
largest difference between the immutable MERIT energies and the released
fast-cache evaluator is `2.0e-7` hartree; the largest distance-gradient
difference is `8.2e-7` hartree/bohr. The difference is caused by replacing the
large pre-summed binary cache with a compensated direct contraction of the
same released double-precision RKHS coefficients. This reduces approximately
100 MB of compiler-specific runtime cache files to about 2.2 MB of portable
Fortran parameters and eliminates all runtime file I/O and initialization.

The shared core owns the Taylor-spline and reciprocal-power kernels. A CO2
runtime module owns the Jacobi transformations, channel blending, asymptotic
correction, switching weights, and Cartesian chain rule. Each of the five PES
modules owns only its fitted coefficients, channel offset, and switching
scales. All five pass strict compilation and the nine-geometry catalog gate;
the generated standalone source also compiles under strict Fortran 2018.

## O + C2H2 PIP-NN independent evidence

The existing `C2H2O_PIPNN` implementation was compared with the authoritative
POTLIB `C2H2O.zip` release at all 14 geometries distributed in `test.xyz`.
The largest energy difference is `4.3e-14` eV. The released evaluator reads six
weight and bias files during `pes_init`; the modern evaluator embeds the same
three-network ensemble and requires neither initialization nor a data-path
argument. Its large parameter constructors are split into standard-conforming
compile-time chunks, so the standalone export passes the Fortran continuation
limit without changing the coefficient ordering.

## H5O2p_PIP_2005 independent evidence

The authoritative QM-22 H5O2+ release supplies the 8,001 fitted coefficients,
an expanded PIP evaluator, reverse analytic derivatives, and a reference
geometry. At that geometry the release reports `-153.01000221` hartree; the
modern evaluator gives `-153.01000221171148` hartree with the NIST CODATA 2022
angstrom/bohr conversion. Every one of the 21 analytic gradient components
agrees with the release to its reported eight decimal places, and the modern
gradient also agrees with central finite differences.

The coefficient file is embedded verbatim (SHA-256
`a4941bb7cdeadbea6bde5c385f2a6928c4e339c1ce7fa9b444f1390e752d6ee3`).
The released generated source has SHA-256
`5741e49f6eff7e323a82de9f413d035c7414656d8c46ee3ec88299b10d051236`
and expands forward and reverse differentiation into roughly 221,000
Fortran lines, which made a GNU Fortran debug compile exceed 2.7 GB before
completion. The portable implementation encodes those same ordered expressions
as an immutable binary operation graph and performs reverse accumulation over
that graph. It compiles with strict Fortran 2018, needs no initialization or
external data files, and retains analytic first derivatives.

## H7p_PIP independent evidence

The authoritative POTLIB H7p archive was compiled with GNU Fortran on macOS.
At the released `geom.xyz` geometry, its evaluator produced
`-3.2966299861803634` hartree using the historical
`0.5291772083` angstrom-per-bohr boundary factor. The modern evaluator produced
`-3.2966299853096217` hartree using MERIT's NIST CODATA 2022 conversion.
The difference is `8.71e-10` hartree and is entirely consistent with the
boundary conversion update. The modern runtime retains the released 739 PIP
coefficients and degree-seven invariant construction.

## HeH2p_DIM_1976 independent evidence

The released Whitton-Kurtz evaluator from the IIT Kanpur analytic-potential
archive was compiled with GNU Fortran on macOS. Nine geometries were evaluated
with distances supplied in the release's bohr interface and converted back to
the fit's native eV units. The modern evaluator reproduced all nine energies
bit for bit. Its analytic Cartesian gradient additionally agrees with central
finite differences to `3.7e-9` eV/angstrom at an asymmetric geometry.

The release declares its distance argument as `rs(1)` while reading three
elements; GNU Fortran diagnoses those accesses as out of bounds. The modern
interface corrects the extent, removes implicit typing and `DATA`, and applies
the shared Cartesian-distance Jacobian. The embedded numerical coefficients
and native eV/angstrom algebra are unchanged.

## HeH2p_MTJS_1987 independent evidence

The released Joseph-Sathyamurthy evaluator was compiled with GNU Fortran's DEC
compatibility mode and evaluated at nine geometries. Standard legacy mode is
insufficient because the source initializes an implicitly integer array with
character data. It also performs first-call writes of uninitialized title data
to unit 9 and rounds both coordinates and unsuffixed `DATA` constants through
single precision.

The modern evaluator removes the output, initialization flag, dead derivative
branch, implicit typing, and forced single-precision conversions. Its largest
energy change over the nine-point comparison is `9.5e-7` eV. This is the
expected effect of retaining the published decimal coefficients in `wp`; the
functional form and coefficient values are otherwise unchanged.

## LiH2p 2003 independent evidence

The released ground- and first-excited-state evaluators were compiled with GNU
Fortran using binary64 default literals and evaluated at nine independent
triatomic geometries. The modern ground state agrees within `1.8e-14` hartree;
the excited state agrees within `2.2e-11` hartree. The latter envelope reflects
Cartesian reconstruction of the comparison geometries and cancellation among
the high-order fit terms.

The release required separate `GROUND_I` and `EXCITED_I` calls to populate
three COMMON blocks and printed every generated exponent. The modern modules
embed the exact exponent enumerations (140 ground-state terms and 227 excited-
state terms), published coefficients, pair potentials, and switched long-range
models. Initialization calls, COMMON storage, implicit typing, `DATA`, `STOP`,
and writes to global units have all been removed.

## CH2OH Surfgen independent evidence

The released two- and three-state Surfgen programs were rebuilt with GNU
Fortran, their LAPACK dependency, and the required default-eight-byte-integer
mode. At the supplied reference geometry, the released two-state energies are
`-0.006654787305166` and `0.142319682531917` hartree; the released three-state
energies are `-0.006584209731028`, `0.142001316298710`, and
`0.176830389007174` hartree. The immutable evaluators agree to approximately
`1e-14` hartree.

The generic runtime originally generated a 16,026-function symmetry basis and
read `coord.in`, `irrep.in`, `surfgen.in`, and `hd.data` during initialization.
The import contracts that result into one shared 49-coordinate definition,
normalized monomial recurrence arrays, and separate surface-owned coefficient
modules containing 30,180 and 60,360 nonzero contractions. Runtime file I/O,
mutable initialization, diagnostic output, and OpenMP global-state changes are
absent. At the reference geometry, centered Cartesian derivatives reproduce
the released analytic adiabatic and diabatic derivatives within
`1.4e-9` atomic units.

## Klos rigid-diatom completion batch

The Ar--N2, He--CH, and two He--CrH releases are now self-contained modern
Fortran modules. Their published radial grids and RKHS coefficients are
immutable surface-owned parameters; the reciprocal-power kernel, associated
Legendre polynomials, atomic masses, Jacobi transformation, and unit
conversion come from the shared core. No released executable, data file,
initialization call, or mutable saved state is required at runtime.

`ArN2_Klos_2019` and `HeCH_Klos_2015` each agree with 63 points sampled across
the authors' complete distributed output grids to the six decimal places
reported by those grids. Both `HeCrH_Klos_2016_RCCSDT` and
`HeCrH_Klos_2016_MRCISDQ` were compared at 63 radius/angle points generated by
rebuilding their released Fortran evaluators; the modern and released values
agree within `5e-8` inverse centimeters. The He--CH interface exposes the
published A-double-prime and A-prime energies as two electronic surfaces.

## Reactive-PES expansion

The reactive-PES expansion imports the following released evaluators without
changing their fitted numerical models. Full-dimensional global surfaces are
implemented first, followed by proton-transfer fits and reduced-dimensional
reactive or photochemical Hamiltonians. Every item remains incomplete until it
has independent release comparisons, nine catalog geometries, an embedded-data
runtime, strict compilation, an isolated Python extension, and a standalone
export.

| Batch | Surface | Source revision | Status |
| --- | --- | --- | --- |
| CQPES | CH3CN-CC-2025 | `40bfcc3c4a72d763dc77f4081e1de60980a44af7` | Implemented and independently compared |
| CQPES | H4O-CC-MRCI-2022 | `40bfcc3c4a72d763dc77f4081e1de60980a44af7` | Implemented and independently compared |
| CQPES | H4S2-CC-2024 | `40bfcc3c4a72d763dc77f4081e1de60980a44af7` | Implemented with documented release repair |
| CQPES | H5CO-CC-2020 | `40bfcc3c4a72d763dc77f4081e1de60980a44af7` | Implemented and independently compared |
| CQPES | NH4-anion-CC-2022 | `40bfcc3c4a72d763dc77f4081e1de60980a44af7` | Implemented and independently compared |
| CQPES | CH4-MRCI-2015 | `40bfcc3c4a72d763dc77f4081e1de60980a44af7` | Implemented and independently compared |
| CQPES | H4CClO-CC-2020 | `40bfcc3c4a72d763dc77f4081e1de60980a44af7` | Existing `CH4OCl_PIPNN` implementation independently audited; duplicate alias not added |
| CQPES | H4CFO-CC-2019 | `40bfcc3c4a72d763dc77f4081e1de60980a44af7` | Existing `CH4OF_PIPNN` implementation independently audited; duplicate alias not added |
| CQPES | H4SiCl-CC-2022 | `40bfcc3c4a72d763dc77f4081e1de60980a44af7` | Implemented and independently compared |
| MMunibas CNO | CNO 2A-prime RKHS | `8f01c6a3c8eb5ce14cae329bbbf27d5ba83987a4` | Implemented and independently compared |
| MMunibas CNO | CNO 2A-double-prime RKHS | `8f01c6a3c8eb5ce14cae329bbbf27d5ba83987a4` | Implemented and independently compared |
| MMunibas CNO | CNO 4A-double-prime RKHS | `8f01c6a3c8eb5ce14cae329bbbf27d5ba83987a4` | Implemented and independently compared |
| MMunibas N3 | N3 4A-double-prime RKHS | `054c6aec76728998c213dfeb83d310d7d42820e2` | Implemented and independently compared |
| MMunibas N3+ | N3+ CCSD(T)-F12b/aVQZ-F12 | `62ef4dc1d17e3525b121ab0503f34ddccb426545` | Implemented and independently compared |
| MMunibas N3+ | N3+ CCSD(T)-F12b/aVTZ-F12 | `62ef4dc1d17e3525b121ab0503f34ddccb426545` | Implemented and independently compared |
| MMunibas N3+ | N3+ MRCISD-F12/aVTZ-F12 | `62ef4dc1d17e3525b121ab0503f34ddccb426545` | Implemented and independently compared |
| MMunibas N3+ | N3+ MRCISD/aVTZ | `62ef4dc1d17e3525b121ab0503f34ddccb426545` | Implemented and independently compared |
| MMunibas HeH2+ | He-H2+ FCI | `f0f884bd15dc74331f708440eb8f86266d95f1c8` | Implemented and independently compared |
| MMunibas HeH2+ | He-H2+ MRCI+Q | `f0f884bd15dc74331f708440eb8f86266d95f1c8` | Implemented and independently compared |
| MMunibas HeH2+ | He-H2+ MP2 | `0f8797af387bfec7ec4f2c7bf4a56e78339586b7` | Implemented and independently compared |
| MMunibas NeH2+ | Ne-H2+ CCSD(T) | `8cebd02281cca56648ff9f3e2743eb748cb9c6ef` | Implemented and independently compared |
| MMunibas N2O | N2O 3A-prime RKHS | `5f2ff3b7fe90b2287db5b539febf5000d4404e6c` | Implemented and independently compared |
| MMunibas N2O | N2O 3A-double-prime RKHS | `5f2ff3b7fe90b2287db5b539febf5000d4404e6c` | Implemented and independently compared |
| MMunibas NO2 | NO2 2A-prime RKHS | `8bc127d4f01c7d7ab44960427dfb8c30fd95f369` | Implemented and independently compared |
| MMunibas NO2 | NO2 2A-double-prime RKHS | `8bc127d4f01c7d7ab44960427dfb8c30fd95f369` | Implemented and independently compared |
| MMunibas NO2 | NO2 4A-prime RKHS | `8bc127d4f01c7d7ab44960427dfb8c30fd95f369` | Implemented and independently compared |
| Rocha | HC3 ground-state CHIPR | `ddbeb37666ba12e93c683b4a92fd78ec0544a141` | Implemented and independently compared |
| Rocha | C3 triplet CHIPR | `ddbeb37666ba12e93c683b4a92fd78ec0544a141` | Implemented and independently compared |
| Rocha | C3 triplet CHIPR two-body exponential | `ddbeb37666ba12e93c683b4a92fd78ec0544a141` | Implemented and independently compared |
| Rocha | SiC2 ground-state CHIPR | `ddbeb37666ba12e93c683b4a92fd78ec0544a141` | Implemented and independently compared |
| Rocha | C3 ground-state DMBE-II | `ddbeb37666ba12e93c683b4a92fd78ec0544a141` | Implemented and independently compared |
| Rocha | C4 ground-state DMBE | `ddbeb37666ba12e93c683b4a92fd78ec0544a141` | Implemented and independently compared |
| Rocha | C3 ES-DMBE-II beta 10 | `ddbeb37666ba12e93c683b4a92fd78ec0544a141` | Implemented with documented release repair |
| Rocha | C3 ES-DMBE-II beta 50 | `ddbeb37666ba12e93c683b4a92fd78ec0544a141` | Implemented with documented release repair |
| Caracal | P + O2 CHIPR | `7f95ce9818b7f6d81d7cb3b634f360373c090820` | Implemented and independently compared |
| Proton transfer | NH3-HCl FI-NN | `8efa4988e288d12e4b54f0d9173c507726c4ad8f` | Implemented and independently compared |
| Proton transfer | NH3-HCl-H2O FI-NN | `8efa4988e288d12e4b54f0d9173c507726c4ad8f` | Implemented and independently compared |
| QML | ClH2+ CCSD(T)-F12 | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Imported; published example energy verified |
| QML | Ar2 Buckingham | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Imported with an analytic two-atom Cartesian gradient |
| QML | ClH2+ Botschwina | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Imported as CEPA-1 and corrected CEPA-1 surfaces; archived minima verified |
| QML | CNH Murrell | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Imported; three archived full-dimensional energies verified |
| QML | H2SiN | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Imported; F12a reference and displaced energies verified |
| QML | H2NSi | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Imported; F12a reference and displaced energies verified |
| QML | HNNH+ | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Imported; archived Cartesian energy verified |
| QML | PH4 | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Reaction-path Hamiltonian; not a general Cartesian PES |
| QML | PH4 Jo | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Reaction-path Hamiltonian; not a general Cartesian PES |
| QML | HOO DMBE | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Imported; three archived Table VII energies verified |
| QML | H2O Polyansky-Jensen-Tennyson | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Imported with Cartesian adapter; released energy checkpoint verified |
| QML | H2@(H2O)20 SPC/E | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Imported with two-active-atom fixed-cage contract |
| QML | Formic acid | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Reduced-dimensional review queued |
| QML | HONO Richter | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Imported with Cartesian adapter; trans and cis references verified |
| QML | NO3 2E-double-prime | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Imported as a two-state DPEM; two archived matrices verified |
| QML | Phenol | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Imported as three-state PES and DPEM with an explicit reduced-coordinate Cartesian adapter |
| QML | Fulvene | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Native-coordinate DPEM and derivatives verified below |
| QML | PSB3 | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Reduced-dimensional review queued |
| QML | Retinal JPCB 2000 | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Native-coordinate DPEM and derivatives verified below |
| QML | Uracil | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Imported as a four-state Cartesian DPEM; released transformation and fit verified |
| QML | DMABN | `64d14d724dc5c5fc6350c837d93c3b2c35bca4ee` | Reduced-dimensional review queued |

The MMunibas RKHS family shares one core kernel evaluator, but each PES
owns its published grid, kernel coefficients, asymptotic fits, electronic
state, and energy zero. The CQPES and FI-NN releases will reuse the core neural
network operations while embedding their surface-owned weights. QML models
will not be presented as full Cartesian reactive surfaces when their published
contract is a reduced coordinate Hamiltonian; those entries require an
explicit reduced-coordinate adapter and metadata declaration.

The imported QML polynomial models embed their released coefficient tables in
surface-owned Fortran parameter modules. `H2SiN`, `H2NSi`, and `HNNH+` share
core Cartesian-to-valence-coordinate adapters, while the fit coefficients and
reference geometries remain with each PES. The HONO import uses the shared
tetratomic valence-coordinate adapter, and the NO3 import uses shared
diagonalization while retaining its surface-specific symmetrized coordinates.
No model performs runtime file I/O or mutable first-call initialization.

### QML water and uracil Cartesian batch

`H2O_PJT_1996` embeds the Polyansky--Jensen--Tennyson spectroscopic fit and
maps the public `O,H,H` Cartesian geometry to its two O--H stretches and H--O--H
angle with shared geometry and CODATA unit utilities. At the QML checkpoint
`(1.8, 1.7, 1.8)` in bohr, bohr, and radians, the released evaluator returns
`3.9241223130162426e-3` hartree. The modern evaluator differs only because the
released `219474.624 cm-1/hartree` conversion is replaced by the shared CODATA
2022 value; the underlying fitted wavenumber energy agrees within
`4e-12 cm-1`.

`C4H4N2O2_Uracil_VCM_2015_DPEM` embeds the released reference geometry,
coordinate masses, 36-by-36 Cartesian-to-normal-mode transformation, and all
four-state vibronic-coupling parameters. The installed evaluator performs no
parameter-file access or setup call. An independent Python implementation of
the published equations agrees with the modern Fortran matrix at the reference
geometry and two displaced Cartesian geometries within `2e-12` eV. The focused
test also verifies deterministic atom ordering and regenerates the immutable
Fortran module from the three retained provenance files.

`H2_H2O20_SPCE_2005` exposes the two Cartesian H2 atoms as its active public
geometry and embeds the released 20-water small sII clathrate cage as immutable
surface-owned data. The cage is intentionally fixed, matching the published QML
contract; it is not presented as a general 62-atom water-cluster surface.
Electrostatic and Lennard--Jones energy conversions use the shared CODATA core,
while the released cage, charges, sigma, and epsilon remain PES-specific.
An independent Python reconstruction agrees with the Fortran evaluator at
centered, translated, and rotated H2 geometries within `2e-13` eV.

### QML phenol reduced-coordinate batch

`C6H6O_Phenol_Lan_2005` and `C6H6O_Phenol_Lan_2005_DPEM` expose the published
three-state Hamiltonian through the existing ordered 13-atom Cartesian
boundary. The adapter extracts only the two coordinates owned by the model:
the O--H distance and C--C--O--H dihedral. It does not imply dependence on the
remaining phenol modes. The distance and signed periodic dihedral operations
are shared core geometry utilities; all Hamiltonian constants remain with the
surface. At `R = 1.2` angstrom and `theta = 0.2` radians, the modern evaluator
reproduces the six-decimal diabatic matrix and adiabatic energies printed by
the pinned QuantumModelLib release.

### NH3--HCl hydrate FI-NN independent evidence

The binary `NH3_HCl_FI_NN_2026` and monohydrated
`NH3_HCl_H2O_FI_NN_2026` surfaces were imported from revision
`8efa4988e288d12e4b54f0d9173c507726c4ad8f` of the authors' public
`NH3-HCl_hydrate_PES` release. The 81- and 577-member fundamental-invariant
bases and both 50-by-50 neural networks are immutable surface-owned source
data. Pair distances, min--max scaling, neural-network evaluation, unit
conversion, and numerical Cartesian differentiation use the shared core.
Neither evaluator initializes mutable state or reads files at runtime.

The authors' unmodified evaluators were compiled separately and exercised at
nine configurations per surface: the released minimum plus eight configurations
distributed through each training set. MERIT deliberately applies its
shared CODATA angstrom--bohr conversion instead of the release's rounded 2008
factor. The largest resulting differences are `2.17e-9` hartree for the binary
surface and `2.40e-9` hartree for the monohydrate. These comparisons are stored
independently from the catalog regression fixture.

### Rocha--Varandas C3 DMBE batch

The singlet `C3_1Ap_DMBEII_2018` evaluator and its beta-10 and beta-50
energy-switched DMBE/ES/SS variants share one C3-owned numerical kernel while
remaining independent public PES modules. Published coefficients are embedded;
runtime evaluation performs no file I/O, initialization call, saved-state
mutation, or diagnostic output. Cartesian distances, the distance Jacobian,
unit conversion, and gradient chain rule use the common core adapter.

All 27 release energies at nine geometries agree bit for bit with evaluators
rebuilt from `PES_REPOSITORY` revision
`ddbeb37666ba12e93c683b4a92fd78ec0544a141`. The modernization makes one
documented release repair: the second C2v contribution declared local `ZERO`
and `PHASE` variables but used them before assignment. Their intended values
are zero, as in the neighboring first C2v branch; defining them explicitly
removes compiler- and stack-dependent behavior while reproducing the released
GNU Fortran results. The nine catalog geometries span the linear minimum, a
distorted configuration inside the switching window, and controlled
interpolations so the beta-10 and beta-50 variants remain numerically distinct.

### Remaining Rocha CHIPR and DMBE surfaces

The C3 triplet CHIPR fits with ab initio and experimental two-body terms, the
ground-state SiC2 CHIPR fit, the ground-state C4 DMBE fit, and the ground-state
C3H CHIPR fit were imported from `PES_REPOSITORY` revision
`ddbeb37666ba12e93c683b4a92fd78ec0544a141`. Each public PES is an independent
module, while large fit kernels remain private to their owning chemical system.
Published coefficients are embedded and evaluation is stateless: there is no
setup routine, external data, saved first-call flag, common block, or global
logical unit.

The release programs were rebuilt separately and evaluated at nine internal
geometries per surface. On x86-64 Linux with GNU Fortran 15.2, both C3 variants,
SiC2, and C4 match the release built on that machine exactly. C3H differs by at
most `2.23e-16` hartree. The release itself differs from the stored SiC2 and
C3H energies by up to `2.38e-12` and `3.60e-12` hartree, respectively. Their
absolute test tolerances are `3.0e-12` and `4.0e-12` hartree. The C3H port replaces
a 46 MB combinatorial scratch matrix with direct four-atom pair and triangle
enumeration. Its historical two-state diagonalizer is now a core compatibility
routine, including the released integer conversion that affects the last bits
of the fitted energy. The C4 Cartesian adapter explicitly preserves the
release's `12,13,14,34,24,23` edge order instead of assuming the core's usual
lexicographic pair order. Strict warning builds and the independent 45-value
regression fixture cover these compatibility decisions.

### PO2_CHIPR_2023 independent evidence

The ground-state PO2 CHIPR evaluator was imported from Caracal revision
`7f95ce9818b7f6d81d7cb3b634f360373c090820`. Its 227 three-body coefficients,
two diatomic fits, and contracted-basis parameters are immutable module
parameters; evaluation performs no setup call or runtime file access. The
public `P,O,O` Cartesian geometry is converted with the shared CODATA 2022
units and triatomic-distance adapter before evaluating the release's
`O-O,P-O,P-O` internal-coordinate order.

The released fixed-form evaluator was rebuilt independently and evaluated at
nine geometries, including the distributed transition-state geometry and
controlled interpolations and distortions. On x86-64 Linux with GNU Fortran
15.2, the released evaluator differs from its stored energies by up to
`1.53e-11` hartree. MERIT differs from the release rebuilt on that machine
by at most `4.60e-12` hartree. The nine-geometry test uses an absolute tolerance
of `2.0e-11` hartree to allow for rounding in the 227-term expansion.

### N3+ RKHS family independent evidence

The four published N3+ surfaces were imported from MMunibas revision
`62ef4dc1d17e3525b121ab0503f34ddccb426545`. Each surface owns its immutable
three-dimensional grid, RKHS coefficients, and asymptotic correction while
sharing the stateless Jacobi-coordinate and RKHS evaluation code. Installed
evaluators perform no initialization or file access. Their public boundary is
an unordered three-nitrogen Cartesian geometry in angstrom and returns energy
in eV.

The authors' released evaluator was rebuilt separately and exercised at nine
geometries for every electronic-structure level. The release uses
compiler-generated pre-summed binary caches; the portable implementation
contracts the published decimal coefficients directly. The largest resulting
energy differences are `7.24e-8`, `2.58e-6`, `2.71e-8`, and `1.00e-5`
hartree for CCSD(T)-F12b/aVQZ-F12, CCSD(T)-F12b/aVTZ-F12,
MRCISD-F12/aVTZ-F12, and MRCISD/aVTZ, respectively. The largest is about
`0.0063` kcal/mol. The four independent comparisons, strict warning builds,
isolated Python extensions, standalone drivers, and catalog regressions pass.

### N3_4App_RKHS_2024 independent evidence

The neutral N3 quartet A-double-prime surface was imported from MMunibas
revision `054c6aec76728998c213dfeb83d310d7d42820e2`. Three arrangement channels
share one published RKHS fit and are blended with the released distance-based
weights. The three binary grids, interpolation coefficients, and N2
asymptotic correction are immutable module parameters, and evaluation opens
no files. The Cartesian boundary converts angstrom distances to the release's
bohr-domain coordinates through the core triatomic adapter.

At nine Cartesian geometries the portable coefficient contraction differs
from the authors' compiler-generated fast cache by at most `6.60e-7` hartree.
The test retains those released fast-cache energies as independent references.
Strict warning compilation, the Python extension, standalone export, and
catalog regression pass.

### N2O triplet RKHS independent evidence

The global triplet A-prime and A-double-prime N2O surfaces were imported from
MMunibas revision `5f2ff3b7fe90b2287db5b539febf5000d4404e6c`. Each owns
separate N2 and NO arrangement-channel grids, coefficients, and asymptotic
fits; both reuse one stateless mass-weighted Jacobi and RKHS runtime. The
public `N,N,O` Cartesian geometry is converted from angstrom to the release's
bohr-domain grids by the core triatomic adapter. No initialization or runtime
file access remains.

The authors' evaluators were rebuilt and evaluated at nine geometries per
surface. Portable direct contractions reproduce the released binary fast
caches within `3.00e-8` hartree for A-prime and `1.37e-8` hartree for
A-double-prime. Both independent tests, strict warning builds, Python
extensions, standalone exports, and catalog regressions pass.

### NO2 RKHS family independent evidence

The doublet A-prime, doublet A-double-prime, and quartet A-prime NO2 surfaces
were imported from MMunibas revision
`8bc127d4f01c7d7ab44960427dfb8c30fd95f369`. Each owns separate O2 and NO
arrangement-channel data while sharing one immutable, stateless runtime. The
public order is `O,O,N`; core geometry and unit adapters produce the released
bohr-domain distance convention without runtime file access.

Rebuilt author evaluators supplied nine independent reference energies per
surface. The largest portable-direct versus released-fast-cache differences
are `2.85e-8`, `5.60e-8`, and `1.53e-8` hartree for doublet A-prime, doublet
A-double-prime, and quartet A-prime, respectively. All 27 comparisons, strict
warning builds, Python extensions, standalone exports, and catalog
regressions pass.

### CNO RKHS family independent evidence

The doublet A-prime, doublet A-double-prime, and quartet A-double-prime CNO
surfaces were imported from MMunibas revision
`8f01c6a3c8eb5ce14cae329bbbf27d5ba83987a4`. Each CN, NO, and CO arrangement
channel owns an immutable grid, coefficient tensor, and asymptotic fit. The
shared stateless runtime preserves the published mass-weighted Jacobi
transformations, channel weights, and CO energy offset.

The released CSV grids were used to rebuild the authors' omitted binary
kernels before evaluating nine independent geometries per surface. The
largest portable-direct versus released-fast-cache differences are `3.0e-7`,
`5.9e-7`, and `2.9e-6` hartree for doublet A-prime, doublet A-double-prime,
and quartet A-double-prime, respectively. All 27 comparisons, strict warning
builds, Python extensions, standalone exports, and catalog regressions pass.

### Rare-gas--H2+ RKHS independent evidence

The He--H2+ FCI and MRCI+Q+LR fits were imported from MMunibas revision
`f0f884bd15dc74331f708440eb8f86266d95f1c8`, the MP2 fit from revision
`0f8797af387bfec7ec4f2c7bf4a56e78339586b7`, and the Ne--H2+ CCSD(T) fit
from revision `8cebd02281cca56648ff9f3e2743eb748cb9c6ef`. Their released RKHS
objects and pair-potential data are embedded as immutable parameters. A common
Cartesian-to-Jacobi adapter handles the two equivalent hydrogen atoms, while
the FCI, MRCI+Q, MP2, and CCSD(T) two-body corrections remain with their
owning fits. The MRCI+Q implementation includes the published analytical
long-range tail and stable switching function.

Nine independently released energies are retained for each surface. The
largest differences are `2.0e-8`, `1.3e-7`, `3.6e-5`, and `3.7e-8` hartree
for He--H2+ FCI, He--H2+ MRCI+Q+LR, He--H2+ MP2, and Ne--H2+ CCSD(T),
respectively. The MP2 difference, about `0.023` kcal/mol, reflects direct
portable coefficient contraction versus the release's presummed fast cache.
All 36 comparisons, strict warning builds, Python extensions, standalone
exports, and catalog regressions pass.

### H4, H2S+, NaH2, and HOSi 2024--2025 batch

Four self-contained reactive models were added from their authors' releases:
the 2024 H4 PIP-NN ensemble, the 2025 two-state H2S+ diabatic neural
network, the 2024 NaH2 symmetry-adapted neural network, and the 2024 HOSi
MBE/CBS fit. Released weights, biases, and published fit coefficients are
generated into immutable PES-owned modules. Evaluation performs no setup,
file access, saved-state mutation, or output. Cartesian geometry, finite
differences, numerical kinds, and CODATA 2022 conversions remain core-owned.

The H4 evaluator reproduces the release's distributed transition-state value
within `1.0e-10` hartree after the canonical inverse-centimeter conversion.
The H2S+ matrix agrees with an independent contraction of all 2388 released
network parameters to roundoff. NaH2 agrees with an independent `wp`
reconstruction; the retained release checkpoint also records the
`3.98e-8`-hartree shift removed by replacing its unsuffixed default-real
constants. HOSi agrees with an independent contraction of its 293 published
two- and three-body coefficients. Each surface additionally has nine
end-to-end regression geometries, strict warning compilation, isolated
Python-extension coverage, and standalone-export validation.

### SO2, rare-gas, alkali, surface, and transferable-alkane batch

Nine callable surfaces were added from their authors' public releases. The
three SO2 spline surfaces come from Zenodo record `4382280`; the Rb2 triplet
and Rb3 quartet RP-RKHS models from record `5379475`; the rigid C2O--He RANGE
surface from record `15505121`; and the rigid NO+--H2 RKHS surface from record
`3928184`. The transferable n-alkane MB-PIP is from revision
`68bee96eb79b07c6927b8cfe5648c9e1a3ea42a9` of
`szquchen/alkane_PES`, and the ortho-site H2/BN PIP-NN is from revision
`c52c631f3c8693515da0a6bb902afb6e3cfad2f5` of
`Kuravax/pes_bnplush2_sitespecific`.

All released grids, spline coefficients, RKHS expansions, polynomial
coefficients, and neural-network parameters are immutable PES-owned module
data. Evaluation performs no setup call or file access. Shared geometry,
coordinate flattening, units, and neural-network evaluation remain in the
core library. The H2/BN public coordinates deliberately retain the release's
canonical periodic lattice frame: the first two atoms are H, while the B and
N Cartesian z coordinates supply the two local surface heights.

The SO2 reference examples reproduce their released values within
`1.0e-17` eV, and the NO+--H2 angular grid agrees at the printed precision.
The H2/BN checkpoint is `5.99749847486702` eV in both implementations. The
n-C14H30 example gives `-551.570797215026` hartree in the released and modern
energy evaluators. The Rb3 release equilibrium checkpoint is
`-1137.96231553957 cm-1`. In addition, every surface has nine end-to-end
catalog points spanning endpoint, interpolated, and locally distorted
geometries, and every source passes strict Fortran 2018 warning compilation.

The formic-acid dimer requested with this batch was not duplicated. The
existing `C2H4O4_FAD_PIP` is already the self-contained Qu--Bowman FAD model;
its complete 13,475-geometry release comparison is documented above.

## Seven reactive models validated against the authors’ Fortran

The Python coordinates are in angstrom. Scalar energies and diabatic matrix elements are in eV, and Cartesian gradients are in eV/angstrom. The atom sequences below apply to direct Fortran calls. The Python interface accepts labeled atoms and restores gradients to the caller’s order.

| Model | Fortran atom order | Independent comparison |
| --- | --- | --- |
| HC2O4m_PIP_2026 | O O O O C C H | Four energies and all 21 gradients per point from `oxa_ef`, with the published force sign reversed. [Qu et al.](https://doi.org/10.1063/5.0315917) |
| CH5p_Qu_PIP_2024 | C H H H H H | Four energies and all 18 gradients per point from `calc_ef`. The author driver takes carbon last and returns forces. [Qu et al.](https://doi.org/10.1080/00268976.2023.2262058) |
| H5O2p_PES60K | O O H H H H H | Four energies and all 21 analytic gradient components per point from the authors’ Intel-compiled `f` and `g` routines. [Kotaru et al.](https://doi.org/10.1021/acs.jpca.5c07198) |
| N2Op_Quartet_PIPNN_2026 | O N N | Four energies and all nine Cartesian components per point from `vvdvdx`, using the release’s centered difference with a step of one microbohr. [Huang et al.](https://doi.org/10.1021/acs.jpca.5c08231.s001) |
| FHFm_CM_2016 | F H F | Four wavenumbers from `FHFm` at linear, bent, and asymmetric geometries. [Cornaton and Marquardt](https://doi.org/10.1021/acs.jpca.6b05325.s001) |
| Na2Rb2_PIPNN_2022 | Na Na Rb Rb | Five energies from `pes_interface` spanning the collision complex and both asymptotic channels, relative to the D₂h minimum. [Liu et al.](https://doi.org/10.1021/acs.jpca.2c06438.s001) |
| HeH2p_ADT_2023_DPEM | H H He | Five full four-state matrices from `potential_jacobi`, including two hyperspherical grid nodes and three off-grid points. Every diagonal and signed off-diagonal entry is checked in the authors’ basis. [Naskar et al.](https://doi.org/10.1021/acs.jpca.3c01047.s002) |

Prepare the pinned releases and rerun the original-Fortran comparison from the repository root with a Fortran compiler and NumPy installed.

```bash
python -m unittest -v tests.test_reactive_seven_original_fortran
```

The independent reference results and coordinates are in `tests/data/reactive_seven_original_fortran.json`. The test uses absolute tolerances in the public units and checks the symmetry of the full HeH₂⁺ matrix separately. Downloaded release parameters are embedded at build time. The HeH₂⁺ table produces roughly 134 MiB of local Fortran source. The adjacent `.license` files identify the terms for each model.

The original drivers used 0.529177210544 Å/bohr and 27.211386245981 eV/hartree at the interface. Force components were negated before applying the hartree/bohr to eV/angstrom conversion. For PES60K, the reference driver linked the archive’s unmodified `pes_shell.o` and `DDbemsa_6PA8000rev.o` with Intel Fortran on x86-64 Linux. The other six reference drivers used the released Fortran with GNU Fortran.

## Methyl exchange and triplet O + HCl from POLYRATE 17-C

Both single-state fits come from the Apache-2.0 POLYRATE 17-C release. The
Fortran atom orders are C,H,H,H and O,H,Cl respectively. The adjacent
license records identify the implementation, coefficients and original source
hashes. Both evaluators are self-contained. [POLYRATE distribution](https://comp.chem.umn.edu/polyrate/)

| Model | Reactive domain and reference | Largest energy difference (eV) | Largest Cartesian gradient difference (eV/Å) |
| --- | --- | ---: | ---: |
| CH3_MHG_2006 | CH + H₂ ⇌ CH₂ + H through the methyl well. Four switched polynomial fits reproduce the released CH + H₂ energy zero. [Medvedev, Harding and Gray](https://doi.org/10.1080/00268970500238663) | 2.71 × 10⁻¹² | 7.60 × 10⁻⁷ |
| OHCl_RSW_4C_1999 | O(³P) + HCl ⇌ OH + Cl on the lowest triplet A″ surface, relative to separated O + HCl at equilibrium. The fit was developed for this abstraction channel. [Ramachandran et al.](https://doi.org/10.1063/1.480264) | 6.20 × 10⁻¹⁴ | 5.31 × 10⁻¹³ |

Each original-Fortran fixture includes nine reaction-specific geometries and
all nine catalog geometries. The methyl set exercises both asymptotic switches,
the methyl well, the global fit and permutations of the isolated hydrogen.
The release provides methyl energies only. Its reference gradients use a
five-point stencil at 0.00004 Å, independent of MERIT’s two-point
0.00001 Å derivative. The 2 × 10⁻⁶ eV/Å test tolerance accommodates rounding
in differences of the released 924-term fits. The RSW comparison uses all
nine analytic Cartesian components returned by the original SURF and CHAIN3
routines at each geometry, including linear, bent and nearly perpendicular
arrangements. A separate test exercises the exact right-angle limit.

The fixtures were produced with GNU Fortran 16.2 and the original source at
-O0 with -std=legacy. The interface uses 0.529177210544 Å/bohr and
27.211386245981 eV/hartree. Run the first command for routine testing. The
second replays the fixture using a local copy of the original distribution.

```bash
python -m unittest -v tests.test_mhg_rsw_original_fortran
python tests/verify_polyrate17_mhg_rsw.py /path/to/polyrate17
```

The hydrated chloride-exchange CWMC model remains a candidate. The POLYRATE
migration records a disagreement between the released gradient and finite
differences for carbon and both chlorine atoms. Resolving it would establish
which derivatives to expose. The CHIPR-4.0 acetylene example ships four-body
fitting inputs and a lower-body evaluator. It still needs a verified final
four-body fit for independent comparison. [POLYRATE migration notes](https://github.com/rmeanapa/Polyrate/blob/462a1e75e2fdb28189d01a36c2df40d56b5fc5d5/potential/MIGRATION.md) · [CHIPR distribution](https://doi.org/10.17632/8wdv87gt5x.2)

### Ground-state water dissociation, Partridge–Schwenke (1997)

`H2O_PS_1997` evaluates the empirical ground-state monomer fit for H₂O ⇌ OH + H.
It uses the complete 245-term coefficient set from the released `pot_nasa` routine,
including the two-body terms and its additive energy correction. The public atom
order is O,H,H. The Fortran release takes Å and returns kcal/mol and kcal/mol/Å.
C. J. Burnham supplied its analytic Cartesian energy derivatives. The import
preserves the released zero and kcal/mol scale and uses the core conversion to eV.
The dipole surface and isotope-dependent mass corrections are outside this entry.
[Partridge and Schwenke](https://doi.org/10.1063/1.473987) ·
[Versioned Fortran reference](https://github.com/i-pi/i-pi/blob/a7c092008cf06581ec0ea6305b90519dd9913721/drivers/f90/pes/pswater.f90)

The independent fixture comes from compiling the unmodified reference with GNU
Fortran, `-O0 -fcheck=all`. It covers nine catalog geometries and nine additional
points including compression of the bond angle, linear water, symmetric and
asymmetric stretches, and both choices of departing H at 5.5 Å. The largest
absolute differences on macOS ARM64 were 8.89e-16 eV for 18 energies and
4.45e-15 eV/Å for 162 derivative components. Tests use an absolute tolerance of
2e-12 to accommodate compiler rounding in the cancelling polynomial terms.
The Python check permutes the labeled atoms and verifies the corresponding
gradient rows. Replay the reference or run the offline fixture checks with

```bash
python tests/verify_water_ps.py /path/to/pswater.f90
python -m unittest tests.test_water_ps
```

Two other full-dimensional water fits remain candidates. For the 2009
Grechko et al. dissociation fit, the paper identifies a Fortran supplement, but
the original source was unavailable in the deposit checked. For POKAZATEL,
the authors’ public line-list deposit contains spectroscopic data and the
publisher’s supplement returned HTTP 403. HOT_WAT uses a POKAZATEL continuation
internally. Registering a separate 2018 evaluator requires an independent
check against that specific release, including its energy convention.
[2009 dissociation fit](https://doi.org/10.1063/1.3273207) ·
[2018 POKAZATEL paper](https://doi.org/10.1093/mnras/sty1877) ·
[POKAZATEL deposit](https://zenodo.org/records/5722861)

## HeH₂⁺ proton exchange and excited-state water photodissociation

The comparisons below ran with GNU Fortran 16.2 on macOS ARM64 and Linux x86-64. The table gives the larger error across the two platforms.

| Model | Original Fortran comparison | Largest absolute difference |
| --- | --- | --- |
| `HeH2p_AP_LR_2024` | 18 energies and 162 analytic Cartesian gradient components for H + HeH⁺ ⇌ H₂⁺ + He | 1.16 × 10⁻¹³ eV and 4.63 × 10⁻¹³ eV/Å |
| `H2O_ESA_1988` | 19 energies on the first excited singlet surface leading to H + OH | 1.24 × 10⁻¹³ eV. The release provides energies only. |

The 2024 HeH₂⁺ fit uses Cartesian atoms H, H, He. The reference driver passes the two He–H lengths followed by H–H in bohr, then converts the released hartree energy and three radial derivatives to eV and Cartesian eV/Å. The geometries include the authors’ collinear example, the two fragment channels and exchanged H atoms. The unmodified original at `-O0` agrees with a bounds-checked copy that defines the unused power at index −1 in the zero-exponent derivative terms. A five-point difference of the original energies checks the analytic gradients independently. [Sahoo et al. paper](https://doi.org/10.1063/5.0233558) · [Original Fortran archive](https://doi.org/10.60893/figshare.jcp.27092059.v1)

The water reference takes H–H, O–H and O–H in bohr. Its public initialization stub is empty. The driver calls the released `POTI` entry once to initialize the five-angle interpolation before evaluating energies. MERIT embeds that interpolation and preserves the fit’s published internal scale factors. The geometries include the Franck–Condon region, both sides of the switching interval and either H atom separating. [Engel, Schinke and Staemmler paper](https://doi.org/10.1063/1.454645) · [Original Fortran file](https://home.iitk.ac.in/~nsath/potentials/HHO_ESA.f)

To reproduce both comparisons, run the following from the repository root with GNU Fortran and NumPy installed. For optional reference replay, pass the original downloads linked above directly to the verification script. The offline tests use an absolute tolerance of 2 × 10⁻¹¹ in the stated units to allow for compiler rounding in polynomial evaluation. Each model also has nine catalog regression geometries.

```bash
python tests/verify_sahoo_esa.py /tmp/merit-authors/HeH2p-2024.tar /tmp/merit-authors/HHO_ESA.f
python -m unittest tests.test_sahoo_esa -v
```

The CO₂²⁺ dissociation surface remains a candidate. Its authors offer their Fortran subroutine on request. An original evaluator is needed for a numerical comparison. [Sharma et al. paper](https://doi.org/10.1021/jp070257k)

### Deferred CHIPR fits for NH₂ and Si₂C

For NH₂(X²A″), the [author release at revision f52a87b](https://github.com/dr-zhi-qin/Resource/tree/f52a87be1df338b2e8b0d1c80d0449d172fed6d1/NH2) supplies the ten switching parameters in Table 1 and the 247 coefficients in `CHIPR_TRIAT`. The Fortran evaluates the three-body contribution and its derivatives with respect to the three distances (H–H, N–H, N–H). The total energy in the paper also includes the switched nitrogen excitation energy and the experimentally refined H₂ and NH pair potentials. The archive contains no coefficient tables or evaluators for those two pair fits. [Li et al., sections 3.1–3.3](https://doi.org/10.1039/D2CP01961B)

Compiled with GNU Fortran at `-O2`, the released three-body routine gave the following component energies. A five-point difference of the energy with step 0.00002 bohr checked all three radial derivatives at each point.

| Distances (bohr) | Three-body energy (hartree) | Largest absolute derivative discrepancy (hartree/bohr) |
|---|---:|---:|
| 1.40, 10.00, 10.00 | −0.00074610805689 | 1.4 × 10⁻⁹ |
| 2.80, 1.95, 2.15 | 0.05361041553083 | 1.7 × 10⁻⁷ |
| 9.00, 1.96, 9.50 | 0.00123881670054 | 7.6 × 10⁻¹⁰ |

For Si₂C(X¹A₁), the authors identify MNRAS supplementary data as the source of the Fortran evaluator. The publisher download could not be retrieved during this audit. The reported 4,080 electronic energies are the training set size. Verification requires the fitted model and its reference evaluator. [Li et al., data availability](https://doi.org/10.1093/mnras/stad1109)

### Ar₂H⁺ proton exchange

`Ar2Hp_Koner_PIP` uses the [Koner Fortran release](https://github.com/dkoner/Ar2HplusPES/tree/c325a6b977d9543a85b7acefdc5dc79f10e719ae). Preparation embeds the 255-term polynomial and pair fits. Cartesian input is H, Ar, Ar. The release specifies the ArH⁺ + Ar asymptote as its energy zero. Below an Ar–Ar distance of four bohr it clamps the energy to 50 kcal/mol and returns derivatives of the underlying unclamped fit. A trajectory requiring a conservative force should stay above this cutoff.

The independent fixture uses `gfortran -O2` on the unmodified release. Call `triatomic_coeff` once in the directory containing `coeff.dat`; pass the H–Ar, H–Ar, Ar–Ar distances in bohr to `ar2hpes`. Project each returned slope onto the corresponding Cartesian unit displacement with opposite signs on the two atoms. Nine geometries include both arrangements, the linear configuration, a distant fragment and both sides of the cutoff. Run `python -m unittest tests.test_ar2hp_koner` after model preparation.

### PSB3 photoisomerization

`PSB3_Marsili_2020_DPEM` implements [QuantumModelLib option 1](https://github.com/lauvergn/QuantumModelLib/blob/64d14d724dc5c5fc6350c837d93c3b2c35bca4ee/SRC/QML/PSB3_m.f90) in its native three coordinates: bond-length alternation (bohr), torsion and hydrogen out-of-plane angle (radians). It returns the signed symmetric diabatic matrix (hartree) and its first internal-coordinate derivatives. At the [released reference point](https://github.com/lauvergn/QuantumModelLib/blob/64d14d724dc5c5fc6350c837d93c3b2c35bca4ee/Tests/RES_old/psb3.txt) the matrix agrees to printed precision and all twelve derivative entries agree within 7e-20 hartree per coordinate unit. The registered Cartesian interface accepts 14 atoms. Within each element, preserve the sequence C1 through C5 and H1, H2, H3, H4, H5a, H5b, HNa, HNb, with C1 adjacent to nitrogen. The repeated hydrogen and carbon labels alone cannot identify these sites.

Following [Figure SI1](https://cris.unibo.it/retrieve/handle/11585/1028813/9a5b21c5-1cde-4ebb-b113-3769f9ca2019/jz5c01957_si_001.pdf), the bond-length alternation is the mean of C1–C2 and C3–C4 minus the mean of N–C1, C2–C3 and C4–C5. The signed C1–C2–C3–C4 torsion minus the H2–C2–C3–H3 torsion gives HOOP. Cartesian positions select the principal HOOP sheet (−π to π); a single geometry cannot encode winding onto the second sheet of the 4π-periodic model. Matrix derivatives at that sheet boundary are undefined.

The independent fixture covers nine planar, twisted, and hydrogen-wagged geometries, including torsions of opposite sign near ±π. It uses QuantumModelLib revision 64d14d724dc5c5fc6350c837d93c3b2c35bca4ee compiled with GNU Fortran and `OMP=0 LAPACK=0`. The reference runs option 1 in atomic units and the diabatic basis. A five-point Cartesian difference of the original matrix with a 0.00003 Å step checks all entries of the analytic Cartesian derivative, including the signed off-diagonal. Largest differences were 3.2e-15 eV and 1.9e-10 eV/Å. A second check projected the original analytic internal-coordinate derivatives through an independently differenced coordinate Jacobian and agreed within 1.8e-10 eV/Å. Run `python -m unittest tests.test_psb3_qml` to compare against the frozen values.

### Excited H + O₂ and the fixed-radius F + H₂ ADT grid

`HOO_Xie_Guo_1Delta` uses the [Smite symmetrized excited-state fit](https://github.com/peter88szabo/Smite/tree/cce2d547e7ebe2a4d5f547a16ce1517d1c0fcf3a/peslib/HO2_1Deltag). Preparation embeds the ragged angular knots, capped energies, clamped angular spline curvatures and long-range coefficients as immutable Fortran parameters. The public input is H, O, O in Å, with energy in eV relative to H + O₂. The original returns without assigning derivatives at its short-OH constant-energy guard; the adapter uses zero there. Elsewhere it preserves the released derivative conventions, including radial extrapolation and clipping.

The reference driver compiled the unmodified `ho2expesfast_own_switch_2015_10_19_okk.f` with GNU Fortran, `-O0 -std=legacy -ffixed-line-length-none`. In the directory with the two original tables, call `ho2excsmooth(1,r,drv)` with O–O and the two O–H distances in Å. Project each slope along its bond onto the two Cartesian atoms with opposite signs. The fixture covers ten geometries in both oxygen orders, including bent, linear, smoothed, stretched and long-range configurations. Run `python -m unittest tests.test_hoo_excited`.

The [Adhikari Path-6 F + H₂ release](https://github.com/AdhikariLAB/ADT-Program/tree/7cb550c4087a7bcfd516d8bc323871b31b8bd50c/test_runs/numerical_calculations/F%2BH2) tabulates a real three-state matrix at fixed hyperradius 10 bohr. Load the downloaded `ADT_numeric_6` directory with `from merit.FH2.adt_fixed_radius import FixedRadiusADT`, then call `FixedRadiusADT(directory).evaluate(theta, phi)` using radians. The implementation interpolates the signed matrix entries bilinearly on the closed angular rectangle. The release's two phi endpoints differ for some matrix elements; each endpoint retains its own value. This reduced-coordinate interface supplies neither a radial derivative nor a full Cartesian PES. To verify the independent reconstruction, run `python tests/verify_adt_grid.py Adiabatic_PES.dat ADT_numeric_6` in the appropriate paths.

### Fulvene and retinal photoexcitation models in native coordinates

Both Python and Fortran return the real symmetric two-state diabatic matrix in eV
and its first derivatives, indexed by state, state, coordinate. Fulvene uses
30 signed, dimensionless normal-mode displacements in the order of the published
linear vibronic coupling Hamiltonian. The zero-displacement diagonal is
(0, 4.16142) eV. Retinal uses the two-mode Hahn–Stock photoisomerization
Hamiltonian with no bath modes. Its inputs are the torsion in radians and the
dimensionless coupling coordinate. At (0, 0) the diagonal is (0, 2.48) eV.
[Sources for fulvene](https://github.com/lauvergn/QuantumModelLib/blob/64d14d724dc5c5fc6350c837d93c3b2c35bca4ee/SRC/QML/fulvene_m.f90)
and [retinal](https://github.com/lauvergn/QuantumModelLib/blob/64d14d724dc5c5fc6350c837d93c3b2c35bca4ee/SRC/QML/Retinal_JPCB2000_m.f90)
implement the [fulvene fit](https://doi.org/10.1039/D3CP03964A) and
[Hahn–Stock retinal model](https://doi.org/10.1016/S0301-0104(00)00201-9).

```python
from merit.Fulvene.lvc_2024 import evaluate as fulvene
from merit.Retinal.hahn_stock_2000 import evaluate as retinal

matrix, dmatrix = fulvene([0.0] * 30)
matrix, dmatrix = retinal([1.57, -0.25])
```

For Fortran, compile `src/core/merit_kinds.f90` and either
`src/Fulvene/merit_fulvene_vibronic.f90` or `src/Retinal/merit_retinal_vibronic.f90`.
Import `evaluate` from the corresponding module and call `evaluate(q, h, dh)`.
These entry points are separate from the Cartesian catalog. A Cartesian adapter
for fulvene requires the equilibrium geometry and the signed, ordered,
mass-normalized mode transformation. The retinal adapter requires a calibrated
mapping to the effective coupling coordinate and torsion. Neither adapter has
been verified.

The archived original-Fortran comparisons cover nine points per model, all
four matrix entries, and every native-coordinate derivative. They include
the origin and mixed displacements for fulvene and signed twists through ±π
for retinal. Run `python -m unittest tests.test_qml_vibronic` for both public
implementations. To regenerate the fixture, build QuantumModelLib at the linked
revision with `make lib FC=gfortran OPT=0 OMP=0 LAPACK=0` in a fresh checkout.
Run `python tests/verify_qml_vibronic.py /path/to/QuantumModelLib` and compare its
JSON output to `tests/data/qml_vibronic_reference.json`. The reference driver
requests the diabatic basis and first automatic derivatives in published units.

The formic-acid lead remains open. The released FormicAcid_m.f90 uses nine
coordinates internally, but its printed coordinate map and reference values
describe six coordinates of HONO. A verified nine-coordinate specification
and the corresponding formic-acid reference are needed before a Cartesian
implementation can be compared. [Released source](https://github.com/lauvergn/QuantumModelLib/blob/64d14d724dc5c5fc6350c837d93c3b2c35bca4ee/SRC/QML/FormicAcid_m.f90)

### Deferred coupled models for acetaldehyde and H₂O + Kr⁺

Fu, Han and Bowman treated CH₃CHO → CH₃ + HCO on S₀, S₁ and T₁ with
geometry-dependent spin–orbit couplings. At QM-22 revision
`d05fa944864334fcc305b23e70bac7d6cbb55875`, the two acetaldehyde ZIP files
each contain one XYZ dataset. Reproducing the published dynamics requires
the three fitted evaluators, the spin–orbit routines and their state/basis
conventions. An original Fortran comparison remains pending.
[Three-state paper](https://pubmed.ncbi.nlm.nih.gov/23230762/) ·
[QM-22 release](https://github.com/jmbowma/QM-22/tree/d05fa944864334fcc305b23e70bac7d6cbb55875)

The Smite H₂O + Kr⁺ release provides two state-specific TorchScript
Gaussian-process fits. Each takes twelve Cartesian components in bohr ordered
O, H, H, Kr and returns energy in eV. Its Python wrapper converts to hartree
and differentiates using PyTorch. The upstream test checks forces on both states
against finite differences at a Kr distance of 2.6 Å. The release directory
contains the two models and the wrapper. An original Fortran evaluator and
a reference for an inter-state coupling were not located. Spin–orbit effects
in the fitted energies do not specify a coupling matrix element.
[Model directory](https://github.com/peter88szabo/Smite/tree/cce2d547e7ebe2a4d5f547a16ce1517d1c0fcf3a/peslib/H2O%2BKr%2B) ·
[Upstream tests](https://github.com/peter88szabo/Smite/blob/cce2d547e7ebe2a4d5f547a16ce1517d1c0fcf3a/src/tests/test_h2okr_ml_pes.py)

## q-AQUA flexible water clusters and the POKAZATEL source search

`WaterCluster_qAQUA_2022` evaluates the flexible monomer and the two-, three-,
and four-water contributions in q-AQUA v1. The April 2022 author ZIP at
revision `91c90d264eee1a7ba9b5de36f6dd7228c0080a02` contains four coefficient
tables, the Fortran evaluator, a Linux executable and three Cartesian examples.
Preparation verifies the archive SHA-256 and embeds the coefficients. The
import retains the authors' Cartesian conversion (0.5291772083 Å/bohr) so the
released geometries evaluate at the same internal coordinates. MERIT accepts
O,H,H triples and returns eV and eV/Å. The adapter supports 2–32 intact
monomers to bound the upstream four-body work arrays. The backend retains
process-local mutable workspace and requires serialized calls in each process.

The independent Linux executable printed eight decimal places in hartree and
hartree/bohr. The comparison covers the dimer, trimer and prism hexamer, then
repeats the trimer after resizing the workspace. Across four energies and 126
Cartesian derivative components, the maximum differences were 2.077e-9 hartree
and 8.733e-9 hartree/Å. On the nine MERIT regression geometries, the largest
energy difference from the released executable was 1.280e-7 eV, within its
eight-decimal output precision. The analytic many-body
derivatives are combined with the original finite differences for the monomer
and charges. Replay the raw comparison with the commands below. The original
Linux executable must have execute permission on an executable filesystem.

```bash
python scripts/import_qaqua.py qAQUA_v1.zip qaqua.f90
gfortran -O0 -std=legacy src/core/merit_kinds.f90 qaqua.f90 tests/qaqua_driver.f90 -o qaqua_driver
python tests/verify_qaqua.py /path/to/qAQUA_v1 ./qaqua_driver
```

[Yu et al., q-AQUA](https://doi.org/10.1021/acs.jpclett.2c00966) ·
[Original Fortran and MIT license](https://github.com/jmbowma/q-AQUA/tree/91c90d264eee1a7ba9b5de36f6dd7228c0080a02)

For POKAZATEL, the manuscript identifies the fitted Fortran evaluator as
supplementary material. The arXiv source archive contains the manuscript and
four PDF figures. The Zenodo release distributes spectroscopic products.
The original complete 2018 evaluator is still needed for a pointwise comparison.
[Manuscript source](https://arxiv.org/src/1807.04529) ·
[Publisher](https://doi.org/10.1093/mnras/sty1877) ·
[ExoMol deposit](https://zenodo.org/records/5722861)

## Provisional POKAZATEL evaluator for H₂¹⁶O

`H2O_POKAZATEL_2018` evaluates the two POKAZATEL polynomial branches and
their 35,000 cm⁻¹ switching function as distributed in the HOT_WAT Fortran
supplement. Both MERIT water models use the same coefficient arrays. The
provisional entry returns the component's fitted energy zero in eV and
centered finite-difference Cartesian gradients in eV/Å. It omits the separate
HOT_WAT local fit, its outer switch and its added relativistic corrections.

**The original 2018 Fortran evaluator is unavailable for independent comparison.**
The nine regression geometries track changes to this transcription; they do
not establish agreement with the original 2018 implementation. Absolute
energy offsets and correction conventions remain unverified. [Original POKAZATEL
paper](https://doi.org/10.1093/mnras/sty1877) ·
[Fortran coefficient source](https://doi.org/10.5194/acp-20-10015-2020-supplement)

## Ammonia photodissociation without experimental shifts

`NH3_ANT_NOC_2023` and `NH3_ANT_NOC_2023_DPEM` expose one two-state singlet
model from [ANT 2023.B](https://doi.org/10.5281/zenodo.10011563). The year
identifies the release. The underlying fit is due to Li, Valero and Truhlar
(Theor. Chem. Acc. 118, 9–24, 2007). Both catalog FFW implementations
include experimental shifts. The ANT variant omits those shifts on both
diagonals and keeps the fitted energy origin. Use N,H,H,H in Å for the
native interface. Use this variant to reproduce uncorrected NH₃ → NH₂ + H
calculations. Its asymptotes differ from the corrected model.

To reproduce tests/data/nh3_ant_noc.json compile pot/nh3potnocg.f with
GNU Fortran -O0 -std=legacy -ffixed-line-length-none. Check the source
SHA-256 against the fixture. Call prepot once, then pot with atom-major
xyz in bohr and output arguments U11, U22, U12, V1, V2 followed by their
five 12-component analytic gradients in the same order. The fixture retains
hartree and hartree/bohr. Run `python -m unittest tests.test_nh3_ant_noc`.
The nine catalog points and six N–H stretches through 6 Å gave maximum
native differences of 1.46e-11 eV and 5.23e-12 eV/Å (rounded up).
The 1e-9 absolute tolerance allows for compiler-dependent cancellation
in the polynomial. The original routine supplies no derivative couplings.
MERIT derives them from the matrix gradient away from degeneracies.

Other leads reviewed in this batch include ANT oh3.f (Schatz–Elgersma,
already represented by OH3_LEPS_SE_1986) and QuantumModelLib CH5_m.f90
(the released reaction coordinates need a verified Cartesian mapping).

## ArH₂⁺ hydrogen exchange and ArH⁺ formation

`ArH2p_Konings_GPR` exposes the single [Smite Fortran evaluator](https://github.com/peter88szabo/Smite/blob/cce2d547e7ebe2a4d5f547a16ce1517d1c0fcf3a/peslib/ArH2%2B/ArH2p_PES.f90)
by M. Konings. The [paper](https://doi.org/10.1021/acs.jpca.3c04015)
discusses three states. This file returns one scalar and supplies no coupling
or gradient routine. The source SHA-256 is
`092555db6d071249808e9e3394ad853ce37e78472c1ac926f850c5e020ba832e`.
Native order is H,H,Ar. Both H labels retain input order because the fit
has a small residual exchange asymmetry. The energy zero is ArH⁺ + H.
The tests sample both arrangements, including stretched and linear structures.
No hard validity cutoff is specified in the source.

The 5,852 coefficients and training geometries use unsuffixed literals.
GNU Fortran's default build gives −38.77 eV at distances (5,1.28,6.28) Å.
Compile the unmodified file with `-O0 -fdefault-real-8 -fdefault-double-8`
to preserve the printed data. Call init_pes once and pes_gpr with H–H,
H₁–Ar and H₂–Ar distances in Å. Convert returned hartree to eV.
This gives −0.004 eV at the same point. The fixture's original field records
this build. Across 13 geometries the maximum discrepancy was 2.21e-6 eV
(rounded up). Large terms cancel in the original dot product.

For the fixture's energy and gradient fields, retain those literal flags,
replace real*8, real(c_double) and double precision declarations with real(16),
remove the pes_gpr C binding and use generic exp and sqrt. Compile with -O1.
Differentiate each distance with a five-point centered stencil of step
0.0001 Å and project the slopes onto Cartesian pair unit vectors.
MERIT separates the constant 308² times the accurately summed weights plus
1.9985, expands the remaining Matérn difference near zero and compensates
the energy sum. Its analytic gradient differentiates the smooth kernel.
At exact training matches the original adds a discrete noise term, where
a derivative of the full prediction is undefined.

Run `python -m unittest tests.test_arh2p_konings`. The native and reordered
Python comparisons against the extended precision evaluation gave maximum
differences below 3.28e-10 eV and 2.83e-9 eV/Å. The catalog uses a local
1e-8 absolute tolerance for cancellation in this model alone.

## H + O₂ ⇌ O + OH on the Xie–Guo ground-state spline

`HOO_Xie_Guo_Ground_2007` evaluates the ground doublet X²A″ surface.
The [2005 spline paper](https://doi.org/10.1063/1.1944290) describes the
fit family. The identifier dates the October 2007 grid revision.
The [Smite release](https://github.com/peter88szabo/Smite/tree/cce2d547e7ebe2a4d5f547a16ce1517d1c0fcf3a/peslib/HO2_3Sigma_negative)
uses hoopasc_embedded.f in its Makefile. The directory's triplet label
describes the entrance-channel O₂. This grid differs from the Melius–Blint,
DMBE-IV and excited singlet-oxygen channel models.

Native atom order is H,O,O in Å. The energy zero is H + O₂. The fit uses
the shorter OH distance, the OO distance and their enclosed angle. The
18,629 knots span 31 OH distances and 19 angles, with a separate OO grid
for each pair. MERIT preserves the original conversion and energy shift,
including the default-real rounding of 0.0196725923. The evaluator clips
OH to 0.95–15 bohr and limits OO below 1.3 bohr and above each row's
last knot. The reported endpoint slopes follow the release even where
they differ from derivatives of the clipped function. Where both OH
distances fall below 0.85 bohr the release returns a constant without
assigning derivatives. MERIT gives zero gradient there.

To reproduce the comparison, compile the original with GNU Fortran
`-O0 -std=legacy -ffixed-line-length-none`. Run beside ho2pes2007-10-29.txt.
Call ho2gxpot(1,ra,drv) with OO, HO₁, HO₂ distances in Å. Convert hartree
and hartree/Å to eV and eV/Å and project the radial derivatives along
the pair unit vectors. After the first call the original /pes/ block
contains the knots, capped energies and natural OO spline curvatures.
Store each row through ind(i,j), varying OH index i fastest, then angle j.

| Input | SHA-256 |
|---|---|
| hoopasc_embedded.f | d9e355105b2759c9f58ed48f6fa0d38fbfe070d3aa1e6b935d09d0f6a9cf57ee |
| ho2pes2007-10-29.txt | 421bd3ed148a6e3d83eec6cef1e4184e0b7a699c681a5a640c9e94fe2736c5d1 |

Run `python -m unittest tests.test_hoo_ground` for the nine catalog points
and eight additional configurations covering both channels, exchanged
oxygen sites, linearity, grid interpolation and distant fragments.
The largest differences across native and reordered Python checks were
5.33e-15 eV and 1.39e-13 eV/Å. Absolute tolerances of 2e-11 eV and
2e-10 eV/Å allow for rounding in the angular transformation near linearity.

## Yuan reactive LiH₂ and H₂S networks

The [authors' Fortran release](https://github.com/Jiuchuang/Potential-energy-surfaces/tree/337f09c3aa0aa02937ec21db2e5dda970cd71d6b)
provides two neutral ground-state fits. Preserve the original energy offset
and use positive, distinct pair distances. The pair terms approach their
released large-distance limits, with no additional zero-point energy shift.

| Entry | Native order and reaction | Maximum energy difference (eV) | Maximum Cartesian gradient difference (eV/Å) |
|---|---|---:|---:|
| [LiH2_Yuan_2015](https://doi.org/10.1039/C4CP05352D) | Li,H,H · H + LiH → Li + H₂, doublet A′ | 3.97e-13 | 1.01e-7 |
| [H2S_Yuan_2015](https://doi.org/10.1038/srep14594) | S,H,H · S(¹D) + H₂ → SH + H, singlet A′ | 3.02e-13 | 4.98e-8 |

The bundled parameters retain the default-real rounding of the authors' DATA literals. H₂S uses inner networks 1, 2, 4, 5,
6, 7 and 9 and all four outer networks. The two omitted inner networks are
disabled in the original. LiH₂ uses the QZ and extrapolation networks and
two diatomic fits. The compiled evaluators require no parameter files.

Run `python -m unittest tests.test_yuan` to replay 19 geometries per fit
from tests/data/yuan_original.json, including nine catalog points, both
channels, exchanged hydrogen labels and switching regions. The table reports
upper bounds across the native and reordered Python comparisons.

For independent reproduction compile each original separately with GNU
Fortran `-O0 -std=legacy -ffixed-line-length-none`. For X = Li or S, pass
X–H₁, H₁–H₂, X–H₂ in bohr. Convert the returned hartree using MERIT units.
For LiH2PES use iD=1 and project the released radial derivatives onto
Cartesian pair directions with opposite signs. The original uses a five-point
step of 1e-5 bohr. SH2_PES supplies only energy. Its reference gradients
use five-point differences of that energy along each Cartesian axis with
a 1e-5 Å step. MERIT exposes numerical gradients for both via a five-point
radial stencil of 1e-4 bohr and the pair Jacobian. The test allows 2e-11 eV
and 3e-7 eV/Å to accommodate differences in activation evaluation amplified
by finite differences. Avoid interpreting derivatives across piecewise
branch boundaries as smooth physical forces.

## Reactive bromine abstraction audit

Two author releases match existing catalog entries. No additional fit is counted.
The independent fixtures in tests/data/{hobr,h2obr}_original.json contain
Cartesian positions in Å, energies in eV and gradients in eV/Å. Each starts
with the nine catalog geometries (numerical probes, not a claim of fit accuracy).
Run `python -m unittest tests.test_bromine_abstraction` with both Python
extensions built for the additional atom-order checks.

* [O + HBr](https://github.com/antoniogsof/O_HBr_PES/tree/49ff849a0ea9133d17f412120f1be4d9e9892df4)
  is the triplet A″ RKHS model of de Oliveira-Filho, Ornellas and Peterson
  (JCP 136, 174316). Retain the historical HOBr_3App_PIP identifier.
  The embedded o_hbr_a_pp.par matches the release byte for byte at source.
  Compile o_hbr_pes.f90 with gfortran -O0 -std=legacy, call myprepot in
  the release directory and pass OH, HBr and OBr distances in bohr to mypot.
  Convert the three hartree/bohr derivatives separately by multiplying each
  by its bond unit vector and adding opposite contributions to the endpoints
  (H,O,Br order). The six additional cases include the reported saddle,
  both wells and channel geometries. The fit excludes H + BrO and angles
  below 60 degrees. The old adapter passed Å directly and omitted the
  inverse length conversion for gradients. Baseline 6 replaces only these
  nine energies. The largest native discrepancies across 15 cases were
  1.21e-8 eV and 1.17e-8 eV/Å for the cancellation-sensitive RKHS sum.
* [OH + HBr](https://github.com/antoniogsof/OH_HBr_PES/tree/d18b19aada468c0f42e7b6fd61cf6a32f6a04c0a)
  is H2OBr_PIP (DOI 10.1021/jz5000325). Compile h2obr_fit.f90 with
  the same flags, call prepot, then pot and potder with H,H,O,Br in Å.
  Multiply both results by the hartree-to-eV factor. The gradient is the
  authors' centered difference, not analytic. Additional cases cover the
  authors' example, abstraction geometries and hydrogen exchange. Maximum
  native differences were 5.46e-12 eV and 2.05e-9 eV/Å. Catalog energies
  are unchanged.

The Br + NH3 release (Zenodo 23302402) duplicates BrNH3_VBMM_2026.
The [H3 fitting example](https://github.com/berylra/pes_chipr_h/tree/06ffbd9)
lacks a documented complete energy convention and independent reference
geometries. Defer it until the complete evaluator can be identified.

## HCN ⇌ HNC analytic gradient audit

The [QuantumModelLib CNH source](https://github.com/lauvergn/QuantumModelLib/blob/64d14d724dc5c5fc6350c837d93c3b2c35bca4ee/SRC/QML/CNH_Murrell_m.f90)
implements the Murrell, Carter and Halonen 1982 fit already registered as
CNH_Murrell_1982. Options 1 and 11 change coordinates, not coefficients.
The 3D H3 LSTH and HOO DMBE IV options also correspond to existing fits.
The ClH2+ B3LYP v2 expansion lacks demonstrated reaction-channel coverage.

MERIT now differentiates the bond terms, symmetry polynomial and switching
functions analytically. The original energy convention and fit-specific
conversion factors are retained. No catalog reference energies changed.

Reproduce the independent comparison with QuantumModelLib at the linked
revision using `make lib FC=gfortran OPT=0 OMP=0`. Link a real(8) Fortran
driver with libQMLFull.a and LAPACK (Accelerate on macOS). Initialize
`n=3`, `m=1` and call `sub_Init_Qmodel(n,m,'CNH_Murrell',.false.,0)`.
For each C,N,H geometry in tests/data/cnh_murrell_qml.json, pass the CH,
CN and NH distances in bohr to `sub_Qmodel_VG(v,g,q)` with v(1,1) and
g(1,1,3). Multiply each radial derivative by its pair unit vector, adding
the result to the first atom and subtracting it from the second. Convert
hartree and hartree/bohr to eV and eV/Å with MERIT's public constants.

Nine catalog probes, two linear isomers and four bent structures gave
maximum native errors of 1.60e-14 eV and 2.85e-14 eV/Å. Reordered H,C,N
Python calls gave 1.25e-14 eV and 3.20e-14 eV/Å. Run
`python -m unittest tests.test_qml_analytic_import` for the native check.

## H3_MADWAVE3_FI_NN_2024

Pablo del Mazo-Sevillano's [H + HD collision example](https://github.com/qmolastro/madwave3/tree/6089693be5588f1e37080f9f715aa1304c761ece/EXAMPLES/HD+H_collision/pes)
ships with [MADWAVE3](https://doi.org/10.1016/j.cpc.2024.109471). The DOI
identifies the dynamics software. The model identifier refers to the 2024
example. This single ground-state doublet surface describes neutral H + H₂
exchange. Use three H atoms in any order. Isotope masses enter the dynamics,
not the electronic fit. The distribution does not specify fit uncertainty.

The 3–20–20–1 logistic network takes three power sums of exponential distances.
MERIT embeds the values of xstandard, ylinear, w, b, w1, b1, w2 and b2 in
Fortran array order after the original default-real literal rounding, including
the same rounding for alpha. The MADWAVE3 collision zero is the network at
(100,100,1.4) bohr. The 0.25 bohr distance floor makes the corresponding
radial derivative zero below the floor. At the kink MERIT uses the derivative
from above. This short-range safeguard is not a physical extrapolation.

Reproduce the comparison in the pinned pes directory with a real(8) driver
and the unmodified author files:

```sh
gfortran -O0 -std=legacy -ffixed-line-length-none FFmodules.f90 FFpots.f90 FFroutines.f pothead.f driver.f90 -o reference
```

For each Cartesian x in tests/data/h3_madwave3_original.json (Å), calculate
r1, r2, r3 for pairs 12, 23, 13 in bohr. Call
`potelebond(r1,r2,(r1**2+r2**2-r3**2)/(2*r1*r2),p,1,1)` with a 1×1 matrix
and copies of the distances since the wrapper clamps them in place. For
derivatives use H3_pot and call `NN_VH3(r3,r2,r1,v,d)` at clamped distances.
Reverse d, apply the floor rule and add each radial derivative times the
pair unit vector to its first atom and subtract it from its second. Convert
p and the projected derivatives from hartree and hartree/bohr to eV and eV/Å.
The generic startup message about unavailable derivatives is stale.

The nine catalog geometries, five linear exchange geometries, equilateral
triangle and short-range probe gave maximum native differences of 3.56e-14 eV
and 8.18e-14 eV/Å. Permuted Python calls agreed within 2.85e-14 eV and
8.00e-15 eV/Å. Run `python -m unittest tests.test_h3_madwave3` to check
the archived values, cyclic permutations, energy zero and all 144 Cartesian
components against centered differences at a step of 2e-6 Å.

The separate MADWAVE3 H3+ 3×3 example contains a wrapper and shell script
but lacks the underlying coupled evaluator in that directory. It is deferred.

## H3_GFIT3C_1998

The [GFIT3C release](https://doi.org/10.17632/tc4gzz6brk.1) by Aguado,
Tablero and Paniagua supplies a distinct neutral doublet H + H₂ exchange
fit. The [source archive](https://github.com/qmolastro/Representation-Functional-of-Potential-Energy-Surfaces-for-triatomic-systems/tree/1560ba5779b320bea63f2eac5e48822bcf7381ed)
identifies the ground-state Siegbahn–Liu data in gfit3c.doc. The 22-point
H₂ pair fit and 56-term symmetrized three-body polynomial differ from LSTH.
The energy zero is three separated H atoms. The authors caution that the
underlying electronic energies have about 1 kcal/mol accuracy. The numerical
checks below measure reproduction of the fit only.

The top-level fitout.f and Example-AAA/fitout.f are byte identical (SHA-256
1c8b48fc536243d747f3b24aea41b9ed3f05e4824e6e469b1164e47104becf8c).
Compile with `gfortran -O0 -std=legacy -shared -fPIC fitout.f -o libfit.so`.
For each x in tests/data/h3_gfit3c_original.json use the pair lengths in bohr
in `call fit3d(r12,r13,r23,e,der)`. Convert e from hartree to eV. Multiply
each component of der in hartree/bohr by the corresponding unit vector
(x_i−x_j)/r_ij in consistent length units, adding to i and subtracting from j,
then convert to eV/Å. The fixture contains nine catalog points, five linear
exchange points, one equilateral triangle and all 269 gfit3c.inp triples
in file order after line 25. For these triples place H1 at the origin,
H2 along positive x and H3 in the upper xy half-plane by the cosine law.

Maximum errors over 284 geometries were 2.59e-11 eV and 1.11e-10 eV/Å
(native), 1.44e-11 eV and 8.78e-11 eV/Å (cyclically reordered Python).
The polynomial contracts coefficients as large as 2.8 million. The test
allows 2e-10 eV and 6e-10 eV/Å for cancellation and permutation rounding.
Run `python -m unittest tests.test_h3_gfit3c` for the original comparisons,
permutations, dissociation limit and Cartesian finite differences.

GFIT3C's ABB archive and the GFIT4C symmetry examples remain unregistered
until their chemical assignments and electronic states can be confirmed.
The LYLCB formic acid dimer distribution contains a compiled libpes.a and
training parameters but no source for the evaluator. The MADWAVE3 H3+
colpot.sh script references a separate local crisSinglets directory.

## H4_GFIT4C_AAAA

The [GFIT4C software paper](https://doi.org/10.1016/S0010-4655(01)00289-2)
identifies ground-state H4 as the program test system. MERIT uses the
[authors' Example-AAAA.zip](https://github.com/qmolastro/Representation-Functional-of-Potential-Energy-Surfaces-for-tetraatomic-systems/tree/2fddaee112d2d813c37aae817ccc9b788d8ebcea)
with full four-H permutation symmetry. The DOI describes the fitting software.
The archive determines the coefficients and point counts (87 H₂, 762 H₃,
850 H₄). This neutral singlet H₂ + H₂ exchange and dissociation surface
uses zero at four separated atoms. The six pair curves, four trimer
corrections and 40 four-body coefficients differ from BMKP and PIPNN.
The other GFIT4C examples allow distinguishable nuclei and are not registered
as additional H₄ surfaces. The GFIT3C ABB electronic assignment remains open.

Unpack Example-AAAA.zip and compile its fitout.f (SHA-256
9e07bce093f494c1b753e5642e073324716ce82705e3d23cace6ec201035f4f0)
with `gfortran -std=legacy -O0 -fPIC -shared fitout.f -o libfit.so`.
For each x in tests/data/h4_gfit4c_original.json call
`fit6d(r12,r13,r14,r23,r24,r34,ener,der,1)` with real(8) distances in
bohr and six output derivatives. Convert hartree to eV and hartree/bohr
to eV/Å. For each pair add its derivative times the i-minus-j unit vector
to atom i and subtract it from atom j, independently of MERIT's Jacobian.

The first 15 Cartesian cases comprise nine catalog probes, five rectangular
exchange configurations and a twisted geometry. The last 850 reconstruct
the rounded gfit4c.inp distances after line 853. Double-center the squared
distance matrix, multiply by -0.5 and retain the three largest eigenvectors
scaled by the square roots of their nonnegative eigenvalues (clip negatives
to zero). Maximum distance change was 1.44e-5 bohr. Both evaluators used
the same reconstructed geometry. These comparisons test implementation
agreement, not accuracy against electronic structure calculations.

Native maximum errors were 1.77e-13 eV and 2.34e-13 eV/Å. Python maxima
were 2.38e-13 eV and 3.41e-13 eV/Å over all 24 permutations of the first
15 geometries and a reordered call for each remaining geometry. The tests
allow 2e-12 eV and 3e-12 eV/Å for roundoff in the symmetry sums. Run
`python -m unittest tests.test_h4_gfit4c` to verify both atom orders,
finite differences, the separated-atom limit and invalid requests.

## HeH2p_GFIT3C_ABB

This resolves the earlier ABB deferral. The [GFIT3C program](https://doi.org/10.17632/tc4gzz6brk.1)
and [Example-ABB archive](https://github.com/qmolastro/Representation-Functional-of-Potential-Energy-Surfaces-for-triatomic-systems/tree/1560ba5779b320bea63f2eac5e48822bcf7381ed)
supply distinct 10-point pair fits and a 55-term, hydrogen-symmetric
three-body expansion. The DOI identifies the software. The archive identifies
the fit. Its gfit3c.inp footer labels columns HeH(12), HH(23), HeH(13).
The ground doublet HeH₂⁺ assignment is inferred from the −3.3992 hartree
He + H + H⁺ asymptote and the pair wells. The H₂⁺ minimum is near 2 bohr
at −3.5015 hartree and the HeH⁺ minimum near 1.4 bohr at −3.4730 hartree.
The released fit3d returns energy relative to the separated atoms. Restoring
the input offset reproduces the published fit residuals on lines 25–579
(RMS 0.5362 and maximum 3.8464 kcal/mol). These errors against electronic
energies are separate from the implementation comparison.

Compile Example-ABB/fitout.f (SHA-256
245dd5d849cbde79e42e8ed28da0ad3c6705d2e4dfa31de17cdd4e78790e1004)
with `gfortran -O0 -std=legacy -shared -fPIC fitout.f -o libfit.so`.
Use `call fit3d(r12,r13,r23,e,der)` in **He,H,H** order with bohr inputs.
The input grid's second and third columns must therefore be swapped.
For tests/data/heh2p_gfit3c_original.json the MERIT order is **H,H,He** in Å.
Use pairs (3,1), (3,2), (1,2), multiply each radial derivative by its pair
unit vector and add opposite contributions to the endpoints. Convert hartree
and hartree/bohr to eV and eV/Å. Nine catalog probes and six transfer
geometries precede the 555 input triangles reconstructed by the cosine law.

Native maximum differences were 3.91e-13 eV and 1.01e-12 eV/Å. Python calls
with helium first and second gave 3.32e-13 eV and 1.13e-12 eV/Å. Absolute
tolerances of 3e-12 and 8e-12 allow for rounding of the polynomial sums.
Run `python -m unittest tests.test_heh2p_gfit3c` with the extension built
to include Python ordering, hydrogen exchange, dissociation, finite differences
and original Fortran comparisons.

The ABC original/pot.f candidates are already represented by H3_GEN_LSTH_1978,
FH2_SW_1996 and ClH2_BW4_ABC_2000.

## NO2_DiNT — ordered NO₂ dissociation

The [DiNT release](https://github.com/PACChem/DiNT/blob/9b788fa22233522920d809039e09ac55b3777d86/pot/no2.f)
by Jasper, Oana and Truhlar supplies a single neutral NO₂ dissociation
model with two modified Morse curves and 343 exponential polynomial terms.
[Steill, Jasper and Chandler](https://doi.org/10.1016/j.cplett.2015.06.035)
describe related NO₂ dissociation dynamics. The reference here is the
pinned code. The paper has not been established as the source of these
exact coefficients. No explicit coefficient redistribution terms were found.

Use this entry for comparison with DiNT on the bound NO₂ → NO + O channel.
Keep the two oxygen labels fixed throughout a trajectory. The released fit
is asymmetric, including a 0.000613 eV difference between the two long-range
orientations in the fixture. It is unsuitable for N + O₂ or trajectories
requiring oxygen permutation symmetry. The source labels the zero as NO₂.
Its calculated minimum geometry (1.19369055 Å, 133.2153283 degrees) returns
about 0.01554 eV with default-real constants. MERIT preserves that residual
and the original model's internal conversion factors.

Compile pot/no2.f (SHA-256
dff0cf9f6aeafbcee83f4ba1a1bf073087779cb0b7edfbd5b0190c69e3737f2e)
with `gfortran -O0 -std=legacy -shared -fPIC no2.f -o libno2.so`.
For each O,O,N geometry in tests/data/no2_dint_original.json pass atoms
1,3,2 to `pot(symb,x,y,z,v,dvdx,dvdy,dvdz,3,3)` in bohr, using two-character
symbols and separate coordinate vectors. Undo the permutation and convert
hartree and hartree/bohr to eV and eV/Å. The first nine cases are catalog
probes. Seven more cover the reference minimum and both assignments for
three stretches out to 10 Å.

The largest native differences were 5.27e-11 eV and 1.23e-6 eV/Å. Python
with N first or second gave 4.52e-16 eV and 1.45e-15 eV/Å. The original
alone changes by 3.17e-11 eV and 1.04e-6 eV/Å between -O0 and -O2.
Large cancelling polynomial terms and radial differences with a 1e-4 Å
step amplify roundoff. The regression limits are 5e-10 eV and 5e-6 eV/Å.
Run `python -m unittest tests.test_no2_dint` with the extension built.

Other DiNT leads remain unregistered. pot/h3o.f requests coefX.dat, absent
from the release. pot/nh2b.f describes N₂H interactions, not NH₂. The
fluoromethane direct dynamics routines require external electronic structure
calls. The NaFH fit B and CH4O-2014 models already have MERIT entries.

## DiNT hydroperoxyl and helium collisions

[PACChem DiNT pot directory](https://github.com/PACChem/DiNT/tree/9b788fa22233522920d809039e09ac55b3777d86/pot)
at 9b788fa22233522920d809039e09ac55b3777d86 supplies the reference implementations.
The source notices accompany the models. Redistribution terms for the fit
coefficients remain unconfirmed.

| MERIT model | DiNT source | SHA-256 |
|---|---|---|
| HOO_DiNT | ho2m.f, no bath | eada75aaf7d8170db26e9cee7dfa686a3a65288a444d1470f74956c4c209d1ff |
| HeHO2_DiNT_LS | ho2heLS.f | 14dd29082ad067d7b7b459f3cd3b5a59fc93c647b99b258bc59e0ed6037832c5 |
| HeHO2_DiNT_LS2 | ho2heLS2.f | 6baa742b838f86ab8a7e90de02e22c994e03e15482bed8843b40a338b7a8a132 |

The three models share the 343-coefficient HO₂ polynomial, including the
original default-real rounding. LS and LS2 add distinct He interactions.
LS2 uses the final 40 coefficients assigned by the release. These models
keep He as a collision partner. Preserve the two O labels in H,O,O or
He,H,O,O order. Swapping them changes the original HO₂ energy by about
0.0078 eV in the exchanged test pair. Avoid extrapolating the fit to
complete atomization or assuming zero interaction at infinite separation.

Compile each unmodified file separately with gfortran -O0 -std=legacy
-fPIC -shared. Call pot with two-character labels O,O,H and optional He,
separate Cartesian axes in bohr and both atom counts equal to the actual
size. Restore MERIT atom order and convert hartree and hartree/bohr to eV
and eV/Å. DiNT uses centered radial differences with steps of 0.0001 Å
for HO₂ and 0.0001 bohr for the He term. Keep the fit-specific length
scales 0.52917706 and 0.529177249 Å/bohr respectively.

Run `python -m unittest tests.test_hoo_dint` for the independent fixtures.
Each fit covers nine catalog points and eight other configurations spanning
the well, H + O₂ and OH + O channels and exchanged O labels. Maximum
native discrepancies across 51 comparisons were 6.28e-11 eV and
2.99e-7 eV/Å. The labelled Python comparisons agreed within 5.5e-15
eV/Å with identical energies.

### Further DiNT collision candidates

All ten original evaluators in the initial screening compiled and returned finite values at
one geometry each. None are registered by this batch. Centered Cartesian
differences at 0.0001 bohr agreed within 5.1e-8 hartree/bohr except for
ho2n2LSE.f (2.51e-6). The subsequent import below preserves its larger
radial difference step and checks the returned derivatives directly.

- NO₂ + Ar, three variants subsequently imported below.
- HO₂ + N₂, ho2n2LS.f and variants B, C, 3C, D and E use separate
  interaction tables. DiNT expects H,O,O,N2,N2.
- HO₂ + H₂O, ho2h2oLS2.f requires separate water labels Ow,Hw,Hw
  after H,O,O. Preserve the distinct target and bath roles.

## ArNO2 — DiNT argon collisions during NO₂ dissociation

The [DiNT release by Jasper, Oana and Truhlar](https://github.com/PACChem/DiNT/tree/9b788fa22233522920d809039e09ac55b3777d86/pot)
at 9b788fa22233522920d809039e09ac55b3777d86 defines three single-surface
neutral NO₂ + Ar fits. No model-specific DOI, explicit spin assignment or
redistribution terms for these coefficients were established. See each
adjacent license record. All parameters are embedded.

| MERIT name | Original | NO₂ polynomial | Ar interaction | Maximum ΔE (eV) | Maximum component Δg (eV/Å) |
|---|---|---|---|---:|---:|
| ArNO2_DiNT | no2ar.f | degree 6 | original | 9.21e-11 | 1.04e-6 |
| ArNO2_DiNT_B | no2arB.f | degree 5 | original | 4.98e-11 | 4.60e-7 |
| ArNO2_DiNT_C | no2arC.f | degree 6 | revised | 9.21e-11 | 1.04e-6 |

Argon is a collision partner for NO₂ → NO + O. Keep O labels fixed.
The N + O₂ channel is outside the target model. Preserve the DiNT NO₂
energy zero including the fitted residual. The Ar terms decay to zero.
B overwrites the first 216 polynomial coefficients and reduces all three
degrees. C overwrites the eight pair parameters. Both parameter sets retain
DiNT's default-real rounding. The inverse-sixth-power term has continuous
short-range damping, with no abrupt switch.

Compile each file separately with `gfortran -O0 -std=legacy -fPIC -shared`.
The original call passes an unused trailing argument to rgexp, which
gfortran warns about. Use unmodified pot with character*2 labels O,N,O,Ar,
separate x,y,z arrays in bohr, and natom=maxatom=4. Convert the returned
hartree and hartree/bohr values to eV and eV/Å and reorder to Ar,N,O,O.
Use MERIT's external conversion constants. Internally DiNT uses 0.52917706
Å/bohr for NO₂, 0.529177249 for Ar and 219474.63067 cm⁻¹/hartree.

Run `python -m unittest tests.test_arno2_dint tests.test_no2_dint` after
building the four extensions. The three arno2_dint*_original.json fixtures
each contain nine catalog geometries plus eight cases spanning Ar approach,
both damping scales, Ar at 15 Å, distorted NO₂ and exchanged NO + O limits.
Each comparison checks energy and all 12 derivatives. The table reports
upper bounds observed in optimized native builds. Subtraction in the
0.0001 Å centered radial stencil amplifies rounding in the NO₂ polynomial.
Use the isolated target's absolute tolerances of 5e-10 eV and 5e-6 eV/Å,
with 1e-12 eV/Å for the purely analytic Ar gradient. Reordered Python
calls differed by at most 8.89e-16 eV and 1.78e-15 eV/Å.

## DiNT collision, cluster and model potentials

This audit covers the 64 Fortran files in the [pinned DiNT pot directory](https://github.com/PACChem/DiNT/tree/9b788fa22233522920d809039e09ac55b3777d86/pot).
MERIT registers 34 additional fixed systems or model variants and exposes
Cartesian gradients on five existing aluminum surfaces. A driver that
accepts variable target sizes can describe more compositions than the
specific ones tested here. See the adjacent license notes before distribution.
The upstream tree does not specify redistribution terms for the coefficients.

| Original file(s) | MERIT entries and scope |
|---|---|
| ho2m.f | HeHO2 and ArHO2 DiNT Exp6. Pass O,O,H,He or O,O,H,Ar upstream. MERIT places the bath first, then H,O,O. |
| ho2n2LS.f and suffixes B, C, 3C, D, E | Six HO2N2 DiNT fits. Preserve H,O,O,N,N order and use N2 for both bath labels upstream. |
| ho2h2oLS2.f | H3O3_DiNT_LS2 in H,O,O,Ow,Hw,Hw order. Keep the water together. |
| BUCK.f, LJ.f | X2 two-site pair models. LJ uses methane and nitrogen sites. BUCK overwrites the energy for successive pairs, so only a single pair is exposed. |
| 1dso.f, 1dso2.f | X2 two-state diabatic matrices, including off-diagonal elements and their derivatives. |
| tb101AJ.f, tb101WM.f | Isolated ethane tight-binding variants. |
| tbplusexp6.f, tbplusexp6dt.f | Methane with He, Ne and Ar, Kr respectively. Preserve the methane minimum shift of 0.666297194 hartree. |
| tbplusexp6-2.f | Ethane with He, Ne, Ar, Kr, H₂, N₂, CO or O₂. Also vinyl with He (Hx), ethylene with Ar (Ae), C₃H₃ with He or Ar (Hp/Ap), and naphthyl with He or Ar (Ha/Aa). |
| tbplusexp6all.f | Naphthyl with N₂ (Na labels). |
| ER2d.f, HalPd.f, reGold.f, NP-Ad.f, NP-Bd.f | Analytic derivatives for Aln_ER2, Aln_HalP, Aln_reGol, Aln_NP_Ad and Aln_NP_Bd. |

The HO₂ target keeps the original radial stencil of 0.0001 fitted Å.
The nitrogen collision polynomials use the original coefficient count,
even when the basis enumerates additional terms. Interaction differences
use 0.0001 bohr or 0.001 for D and E. The nitrogen bond and noble-gas
interactions have analytic derivatives. Water uses the H₂O mass-corrected
Partridge–Schwenke coefficients captured after first-call conversion in
vibpot, the original 0.000052/27.211 shift and a 0.000001 bohr stencil.

Hydrocarbon targets use the occupied eigenspace of the tight-binding
Hamiltonian. Preserve carbon and hydrogen occurrence order, then append
bath atoms. The naphthyl He fit uses Ca for the first carbon. The diatomic
bath labels are H2/H2, N2/N2, C2/O2 and O3/O3. For the O₂ case the upstream
C–O₂ branch assigns rcc instead of rrc. Evaluate an H first, then the
carbons and remaining H atoms to initialize rrc via H–O₂. MERIT uses
that explicit value and ordering convention. C–H and H–C constants in the
original use different literal precisions. MERIT differentiates the matrix
triangle used for the energy. The short-bond vinyl test independently
checks every component against a five-point energy difference.

### Independent checks

Compile each original separately using gfortran -std=legacy -O0 -fPIC
-shared and link LAPACK for DSPEV (Accelerate on macOS). In 1dso2.f
declare a1 and a2 double precision under implicit none to compile. Keep
its extra length conversion. Use separate Cartesian columns in bohr,
convert hartree and hartree/bohr to eV and eV/Å, and undo atom permutations
on derivatives. The reference JSON files in tests/data are independent
of the generated catalog regression snapshots.

After building the extensions, run
`python -m unittest -v tests.test_dint_collisions tests.test_dint_clusters`.
There are 17 geometries per HO₂ or X2 entry, 13 per hydrocarbon case and
15 per aluminum fit, including nine catalog points per model. The largest
observed HO₂ differences were 2.25e-9 eV and 4.90e-6 eV/Å (LSE, cancellation
in the fitted polynomial). For the Python hydrocarbon checks the maxima
were below 5.71e-12 eV and 4.29e-6 eV/Å. The aluminum checks were within
3e-14 eV and 2.3e-13 eV/Å. X2 checks include both matrix triangles.

### Remaining files

* no2.f, no2ar.f and variants B/C, ho2heLS.f, ho2heLS2.f and isolated
  ho2m.f are covered above.
* Existing model families include c2h7 and c2h7aj (C2H7 VBMM), ch4hALL
  (CH5 CBG), ch4o and ch4oALL (CH4O LEP), ch4oh and ch4ohALL (CH4OH
  VBMM), LiFHJ and LiFHJx, MCH_SB, MCH_SBx and MCH_TL, nafh2d,
  nafh2d-2d and nafh2v, nh3, nh3aj, nh3b, nh3baj and nh3wrap, and
  yrh_0.2. Family matches alone do not establish numerical equivalence
  for every driver or coordinate restriction. In particular, nafh2d-2d
  enforces collinear Na–F–H by summing the two bond lengths before
  evaluating the same matrix elements as nafh2d.
* The seven ch3f-rv variants and ch3f-tmp invoke external electronic
  structure jobs. h2oM reads basis.dat and coef.dat. h3o needs basisX.dat
  and coefX.dat. The required complete fits are absent from this release.
* nh2b identifies N₂H but rejects the nitrogen target. ohm has conflicting
  ELSE branches, mismatched argument types and no reliable O interaction.
  Both require a corrected reference before registration.
* tester and utility are driver/support code.

## qmolastro representation-functional repositories

The triatomic repository
[`Representation-Functional-of-Potential-Energy-Surfaces-for-triatomic-systems`](https://github.com/qmolastro/Representation-Functional-of-Potential-Energy-Surfaces-for-triatomic-systems)
and the tetraatomic repository
[`Representation-Functional-of-Potential-Energy-Surfaces-for-tetraatomic-systems`](https://github.com/qmolastro/Representation-Functional-of-Potential-Energy-Surfaces-for-tetraatomic-systems)
were audited before importing them as PES entries.

Their primary programs are `gfit3c.f` and `gfit4c.f`. They are fitting
programs. They read user-provided training sets from standard input,
optimize representation-functional coefficients, and write generated
Fortran evaluators to `fitout.f`. Each example archive includes a generated evaluator with fitted coefficients.
MERIT already registers the triatomic AAA and ABB examples as
H3_GFIT3C_1998 and HeH2p_GFIT3C_ABB, and the tetraatomic AAAA example as
H4_GFIT4C_AAAA. The entries above document their assignments and original
Fortran comparisons. The remaining tetraatomic archives use reduced
permutation symmetry. Their symmetry labels alone do not establish
distinct chemical systems or electronic states.

## OCS⁺ ground-state RKHS candidate

The [OCS⁺ release](https://github.com/MMunibas/OCS/tree/1d2957c7ffbae58b7dd2736a25ddb1542c9197cc)
supplies a three-body kernel and nine-state MRCI+Q data. The existing
OCS_Ames1_2025 entry describes neutral carbonyl sulfide. With GNU Fortran,
`gfortran -O0 RKHS.f90 ocs.f90 pes_ocs.f90 -o original` builds the authors'
driver. Running it exits at line 149 of ocs.f90 while opening co.coeff.
The total energy includes a CO pair potential evaluated from 118 rows of
that file. The driver also reads 42 rows from final_he_n2p_bohr.coeff,
although those pair terms drop out of the final sum. Both files are absent
from the pinned tree. The authors' tot_pes entry point returns energy only.
Reproducing its total energy requires the matching CO coefficients.

## Local quartic force fields for C₂N⁻

The [original Fortran release](https://github.com/Cmurilochem/PES_REPOSITORY/tree/ddbeb37666ba12e93c683b4a92fd78ec0544a141/QFF_C2N_MINUS_ground_state)
provides cyclic QFF and Morse–cosine models and linear QFF and Morse–sine
models. Each energy is relative to its own isomer minimum. MERIT evaluates
the original quartic contractions as polynomials with precomputed coefficients.
The cyclic fit uses the C–N–C angle. In the linear fit the first supplied
carbon is the central atom in N–C–C. These local models return energies
in eV for Cartesian geometries in angstroms.

Run `python -m unittest tests.test_c2nm_qff` after building the four C2Nm
extensions. Each comparison reconstructs Cartesian coordinates from the
original three pair distances and compares to the independently compiled
QFF routine's energy in hartree, with absolute tolerance 1e-13 hartree.

## Three-site water dimer interactions

The water dimer now has TIP3P and SPC/E interaction models in addition to
the existing ab initio PIP. Use consecutive O,H,H monomers in the public
Cartesian interface. Both models sum the nine intermolecular Coulomb pairs
and the oxygen–oxygen Lennard-Jones term. Their zero is two separated water
monomers. The caller supplies water geometries and applies any rigid
constraints. The gradients are Cartesian partial derivatives of the
interaction, before applying constraints. The SPC/E bulk self-polarization
correction is omitted from the dimer interaction energy.

Parameters come from the published models and the LAMMPS parameter tables.
[TIP3P paper](https://doi.org/10.1063/1.445869) ·
[TIP3P parameters](https://docs.lammps.org/latest/Howto_tip3p.html) ·
[SPC/E paper](https://doi.org/10.1021/j100308a038) ·
[SPC/E parameters](https://docs.lammps.org/stable/Howto_spc.html)

Run `python -m unittest tests.test_water_dimer_pair_models` for ten rigid
geometries per model, spanning two orientations and five separations.
The independent reference evaluates the published pair equations in Python
and differences them with a 0.00001 Å Cartesian step. No original Fortran
evaluator was used for these models. The energy tolerance is 2e-9 eV and the
gradient tolerance is 2e-8 eV/Å. If the Python extensions are built, the test
also exchanges the monomers and their hydrogen sites in the public interface.

The separate [Ar + H₂O candidate](https://github.com/noradarboux/ArgonWaterPES/blob/0a02e314aa9f42e4899d84cacba1d1ad539d5cee/pot_h2oar.f)
still needs its radial expansion table, `v_lm.txt`. The
[Br + HBr LEPS candidate](https://bromine.cchem.berkeley.edu/grppub/pes4.pdf)
remains unregistered because the preliminary reconstruction did not reproduce
the reported effective collinear barrier.

## Cl + acetylene addition and H abstraction

`C2H2Cl_FI_NN_2025` implements Bai et al.'s five-network ground-state fit for
Cl + C₂H₂ → HCl + C₂H, including the addition intermediate. The Fortran
atom order is Cl,H,H,C,C. Cartesian inputs are in angstrom. MERIT returns
the original absolute electronic energy converted from hartree to eV. The
released routine supplies energy only. Its Morse coordinates, cube-root
exponent and fitted energy offset retain the original single-precision
rounding. [Publication](https://doi.org/10.1038/s41467-025-58121-w)

[Original Fortran and parameters](https://static-content.springer.com/esm/art%3A10.1038%2Fs41467-025-58121-w/MediaObjects/41467_2025_58121_MOESM6_ESM.zip)

For the independent comparison, compile the released `pes_c2h2cl.f90` and
`fi_ab2c2.f90` with GNU Fortran 16.2, `-O0 -fcheck=all` and BLAS. In function
`f`, remove the duplicate declaration of `ev` and declare the array bound
`nr=10` as an integer parameter. Run the reference driver from the directory
containing `c2h2cl-pes/`. Pass each 5×3 Cartesian array in
`tests/data/c2h2cl_fi_nn_2025_original.json` to `f`. The fixture records its
hartree outputs at the published reactant and product arrangements, I1, TS1,
TS2 and nine distorted or interpolated entrance-channel geometries. The
maximum absolute difference across the 14 energies was below 2e-6 eV on
Apple Silicon and Linux after conversion to eV. The tolerance reflects the
released single-precision intermediate operations. Repeat the comparison with
`python -m unittest tests.test_c2h2cl_fi_nn -v`.
[Published stationary-point coordinates](https://doi.org/10.6084/m9.figshare.28510427)

## i-PI exchange benchmark and flexible water monomer

Both single-surface evaluators use analytic Cartesian gradients. The independent
reference build used GNU Fortran 16.2 with `-O0 -fcheck=all` on the original i-PI
sources at revision `a7c092008cf06581ec0ea6305b90519dd9913721`. Each block of
`tests/data/ipi_triatomics.txt` starts with nine catalog geometries and adds five
channel or deformation tests. Run `python -m unittest tests.test_ipi_triatomics -v`
to check the recorded energies and all nine derivatives per geometry.

### ABC_LEPS_IPI_M1

A, B and C label distinct sites in the exchange benchmark. The collinear
path places B between A and C. MERIT also evaluates the distance expression
for bent geometries. The model uses angstrom and eV with zero at complete
separation. The i-PI loop assigns the 0.30 parameter to AC, while the printed
appendix assigns it to BC. The catalog identifies the i-PI variant.
[Model I](https://doi.org/10.1142/9789812839664_0016) ·
[LEPS.f90](https://github.com/i-pi/i-pi/blob/a7c092008cf06581ec0ea6305b90519dd9913721/drivers/f90/pes/LEPS.f90)

Call `LEPS_M1(3, x, v, f)` with one site per row. Central differences of
`v` at ±10⁻⁵ Å give all nine reference derivatives. The last two columns
store the original Bx and Cx outputs, which divide the energy difference by
4h with h = 10⁻⁴ Å. Twice these outputs agree with the analytic derivatives
within 3.70 × 10⁻⁷ eV/Å. The two step sizes motivate the respective 10⁻⁸ and
10⁻⁶ eV/Å bounds. Across 14 points including both channels and symmetric
exchange, maximum energy and central-difference gradient errors were
2.67 × 10⁻¹⁵ eV and 3.66 × 10⁻⁹ eV/Å.

### H2O_qTIP4PF_2009

This entry covers the intramolecular term of one intact O,H,H monomer.
Its zero is at two 1.78 bohr bonds and 107.4°. The quartic stretch expansion
is intended for vibrations around equilibrium. Intermolecular electrostatics
and dispersion belong to the condensed-phase model.
[Paper](https://doi.org/10.1063/1.3167790) ·
[qtip4pf.f90](https://github.com/i-pi/i-pi/blob/a7c092008cf06581ec0ea6305b90519dd9913721/drivers/f90/pes/qtip4pf.f90)

Pass Cartesian columns in bohr and a zeroed derivative array to
`intra_morse_harm` with three atoms, the equilibrium angle in radians,
and parameters 1.78, 0.185, 0.07 and 1.21 in atomic units. Convert hartree
and hartree/bohr using 27.211386245981 eV per hartree and 0.529177210544 Å
per bohr. For 14 stretches and bends the maximum differences were
3.89 × 10⁻¹⁶ eV and 9.38 × 10⁻¹⁵ eV/Å. The 2 × 10⁻¹² absolute bounds allow
for double-precision rounding across compilers.

## Published LEPS Model I and original SPC water

`ABC_LEPS_JMJ_1998` uses the asymmetric A + BC ⇌ AB + C benchmark in
[Appendix A.1](https://hj.hi.is/papers/paperNEBleri.pdf). Use labels A,B,C
with B between the endpoints along the collinear reaction path. The Cartesian
extension evaluates the same pair functions off axis. Zero energy corresponds
to three separated sites. The published 0.30 parameter acts on BC, giving
different reactant and product limits. The i-PI wrapper applies it to AC.

For the independent calculation, compile the unmodified
[i-PI LEPS.f90](https://github.com/i-pi/i-pi/blob/a7c092008cf06581ec0ea6305b90519dd9913721/drivers/f90/pes/LEPS.f90)
with GNU Fortran and `-O0 -fcheck=all`. Call its general `V_LEPS` routine on
the 14 ABC geometries in `tests/data/ipi_triatomics.txt`, passing
`[0.05, 0.30, 0.05]` and `[4.746, 4.746, 3.445]` in AB,BC,AC order,
0.742 Å and 1.942 Å⁻¹, all in double precision. The reference file
`tests/data/abc_jmj_1998.txt` contains energies and central differences
at ±10⁻⁵ Å. Maximum differences were 8.89 × 10⁻¹⁶ eV and
3.45 × 10⁻⁹ eV/Å, within the existing exchange test tolerances.

`H4O2_SPC_1981` evaluates the isolated, untruncated pair interaction of two
rigid O,H,H monomers with zero at infinite separation. Original SPC assigns
+0.410 e to hydrogen and −0.820 e to oxygen. Use 1 Å bonds and a 109.47°
angle. The gradient acts on the six sites before rigid constraints are applied.
[Berendsen et al.](https://doi.org/10.1007/978-94-015-7658-1_21) ·
[SPC parameters](https://docs.lammps.org/Howto_spc.html)

The SPC reference uses independent NumPy equations and central differences
at ±10⁻⁵ Å. No original SPC Fortran evaluator was used. Across ten oriented
dimers and nine catalog points the maximum errors were 5.25 × 10⁻¹³ eV and
3.23 × 10⁻¹⁰ eV/Å. The shared dimer tolerances allow for conversion rounding
and finite-difference cancellation. Run both comparisons with
`python -m unittest tests.test_ipi_triatomics tests.test_water_dimer_pair_models -v`.

## Spring-coupled exchange and harmonic water

### ABCD_LEPS_IPI_M2

This is a reaction-path benchmark for A + BC ⇌ AB + C, with an auxiliary
site D, not a fit to a particular molecule. Use A,B,C,D in Å. In the
[i-PI Model II release](https://github.com/i-pi/i-pi/blob/a7c092008cf06581ec0ea6305b90519dd9913721/drivers/f90/pes/LEPS.f90)
A and C are fixed on the x axis, B lies between them and D moves in the xy
plane. The spring uses the laboratory-frame difference Bx − Dx. Rotating
the system changes the model. The zero corresponds to separated ABC sites
with an unstrained spring. The AC exchange divisor is 1.80 and the spring
uses the original default-real rounding of 1.154. See the
[NEB chapter](https://doi.org/10.1142/9789812839664_0016) for background.

The released force loop passes a four-row array to a three-row routine,
omits the spring and divides by 4h. Only its energy is a reliable reference.
We checked the analytic gradient against five-point differences of the
complete LEPS_M2 energy, including derivatives for the fixed endpoints.
The 14 points cover both channels, the midpoint, displaced D and small
off-axis perturbations. Maximum absolute differences were below
2.67 × 10⁻¹⁵ eV and 1.34 × 10⁻¹¹ eV/Å.

### H2O_QML_TIPS_2022

[QuantumModelLib H2O option 1](https://github.com/lauvergn/QuantumModelLib/blob/64d14d724dc5c5fc6350c837d93c3b2c35bca4ee/SRC/QML/H2O_m.f90)
uses [Dang and Pettitt TIPS force constants](https://doi.org/10.1021/j100296a048).
The year identifies the QML implementation. This local harmonic model
describes vibrations of one intact O,H,H monomer. The energy vanishes
at two 1.8107934895553828 bohr bonds and a 1.8230843491285216 radian
angle. Avoid linear geometries where the bend gradient is undefined.

At 14 geometries we projected QML's analytic internal derivatives through
a five-point Cartesian Jacobian and independently differenced the energy.
Conversions use 0.529177210544 Å/bohr and 27.211386245981 eV/hartree.
Maximum differences from the projected reference were below 3.89 × 10⁻¹⁶ eV
and 1.04 × 10⁻¹¹ eV/Å.

### Reproducing the comparisons

Build the pinned QuantumModelLib with GNU Fortran (tested with 16.2.0)
and `make OMP=0 LAPACK=0`. Download the linked LEPS.f90 unchanged.
The driver checks both source hashes, compiles with `-O0` and uses a
10⁻⁴ Å step. Absolute tolerances of 2 × 10⁻¹² eV and 2 × 10⁻¹⁰ eV/Å
allow for floating-point rounding and cancellation in the differences.
The first nine rows of each file are the catalog geometries.

```sh
mkdir -p build/originals
python -m tests.verify_leps_qml /path/to/QuantumModelLib /path/to/LEPS.f90 build/originals
python -m unittest tests.test_ipi_triatomics -v
```

Compare the regenerated leps_m2.txt and qml_tips.txt with their copies
under tests/data. The unit tests use the frozen copies without downloads.

## Linear proton transfer and bent chloronium

Both models use [QuantumModelLib revision 64d14d72](https://github.com/lauvergn/QuantumModelLib/tree/64d14d724dc5c5fc6350c837d93c3b2c35bca4ee).
The Fortran sources embed every parameter. Each surface has an adjacent
MIT license notice. Evaluation, export and regression tests need no downloads.

- `AHB_MGB_2006` implements [hbond option 1](https://github.com/lauvergn/QuantumModelLib/blob/64d14d724dc5c5fc6350c837d93c3b2c35bca4ee/SRC/QML/LinearHBond_m.f90)
  from [Marinica, Gaigeot and Borgis (2006)](https://doi.org/10.1016/j.cplett.2006.04.007).
  A and B label equivalent model sites. The two coordinates are the A–B
  distance and the signed projection of H from the midpoint toward B, in Å.
  Transverse H motion has no restoring force. Use this model for linear
  proton transfer only. The original kcal/mol energy includes the −60 kcal/mol
  shift that sets the separated, relaxed channel to zero.
- `ClH2p_B3LYP_V2_2023` implements [clh2p option 4](https://github.com/lauvergn/QuantumModelLib/blob/64d14d724dc5c5fc6350c837d93c3b2c35bca4ee/SRC/QML/ClH2p_m.f90)
  using all 80 terms from the [B3LYP/cc-pVTZ v2 table](https://github.com/lauvergn/QuantumModelLib/blob/64d14d724dc5c5fc6350c837d93c3b2c35bca4ee/InternalData/ClH2p/ClH2p_B3LYP_cc-pVTZ_v2.txt).
  This local vibrational fit uses two Cl–H distances in bohr and the H–Cl–H
  angle in radians. It retains the −461.06327752734671 hartree electronic
  offset. Use it near the bent minimum. The existing CCSD(T)-F12 fit
  has different coefficients.

For each model the first nine reference rows cover the catalog geometries.
Seven additional geometries sample rotated proton transfers and separated
channels for AHB, or exchanged H atoms, stretches and bends for chloronium.
The reference driver requests first derivatives from the original Fortran
and projects them using an independent five-point Cartesian Jacobian
with a 0.0001 Å step. It also checks the projection against five-point
differences of the original energies. MERIT uses analytic Cartesian gradients.

| Surface | Maximum absolute energy error (eV) | Maximum absolute component error (eV/Å) |
| --- | ---: | ---: |
| AHB_MGB_2006 | 4.45 × 10⁻¹⁶ | 1.16 × 10⁻¹¹ |
| ClH2p_B3LYP_V2_2023 | 9.10 × 10⁻¹² | 1.24 × 10⁻¹¹ |

The bounds round upward. Absolute energy tolerances of 2 × 10⁻¹² and
4 × 10⁻¹¹ eV account for rounding at the two energy scales. The gradient
tolerance of 2 × 10⁻¹⁰ eV/Å allows for numerical differentiation of the
coordinate transformation.

To reproduce the references, build the pinned QuantumModelLib with
`make OMP=0 LAPACK=0` (tested with GNU Fortran 16.2.0). From MERIT run

```sh
mkdir -p build/originals
python -m tests.verify_qml_transfer /path/to/QuantumModelLib build/originals
python -m unittest tests.test_ipi_triatomics -v
```

The replay checks the upstream source and table hashes before writing
`qml_hbond.txt` and `qml_clh2p.txt` to the destination. The unit tests
read the frozen copies under `tests/data`.

## Confined proton transfer and three H₂SiN / H₂NSi radical fits

The following four entries use [QuantumModelLib revision 64d14d72](https://github.com/lauvergn/QuantumModelLib/tree/64d14d724dc5c5fc6350c837d93c3b2c35bca4ee).
All fitted numbers ship in Fortran source with MIT notices alongside each
surface. The reference code and fit tables are only needed to regenerate
the frozen test data.

### AHB_QML_Confined

[LinearHBond option 2](https://github.com/lauvergn/QuantumModelLib/blob/64d14d724dc5c5fc6350c837d93c3b2c35bca4ee/SRC/QML/LinearHBond_m.f90)
adds two exponential walls to the [Marinica–Gaigeot–Borgis model](https://doi.org/10.1016/j.cplett.2006.04.007).
The two AHB entries share the same Morse and Buckingham implementation.
Use labels A,H,B with H between the equivalent sites. This reduced reactive
model describes axial proton transfer only. The walls depend on the A–B
distance in Å. Their locations are 3.1 and 6.5 times the release length
scale of 0.52917720835354106 Å. Both have amplitude 62.751 kcal/mol and
inverse range 8 divided by that length. These numbers define the fit.
The energy includes the original −60 kcal/mol shift. Confinement eliminates
the free dissociation limit. Tests include both proton arrangements,
the midpoint, rotated axes and both walls from 1.65 to 3.44 Å.

### Local six-coordinate radical potentials

[Lauvergnat et al. (2011)](https://doi.org/10.1063/1.3624563) describe
the radical spectroscopy. The precise polynomial definitions come from
the released [H2SiN](https://github.com/lauvergn/QuantumModelLib/blob/64d14d724dc5c5fc6350c837d93c3b2c35bca4ee/SRC/QML/H2SiN_m.f90)
and [H2NSi](https://github.com/lauvergn/QuantumModelLib/blob/64d14d724dc5c5fc6350c837d93c3b2c35bca4ee/SRC/QML/H2NSi_m.f90)
evaluators. Each fit represents local ground-state vibrations of one
neutral radical near its planar minimum. They do not connect the two isomers.

| MERIT entry | QML option and table | Atom order | Constant term (hartree) |
| --- | --- | --- | ---: |
| H2SiN_RCCSDT_F12b_2011 | 2, [h2sinf12b.pot](https://github.com/lauvergn/QuantumModelLib/blob/64d14d724dc5c5fc6350c837d93c3b2c35bca4ee/InternalData/H2SiN/h2sinf12b.pot) | Si,N,H,H | −344.84209978 |
| H2SiN_RCCSDT_AV5Z_2011 | 3, [h2sincc.pot](https://github.com/lauvergn/QuantumModelLib/blob/64d14d724dc5c5fc6350c837d93c3b2c35bca4ee/InternalData/H2SiN/h2sincc.pot) | Si,N,H,H | −344.84115204 |
| H2NSi_RCCSDT_AV5Z_2011 | 2, [h2nsicc.pot](https://github.com/lauvergn/QuantumModelLib/blob/64d14d724dc5c5fc6350c837d93c3b2c35bca4ee/InternalData/H2NSi/h2nsicc.pot) | N,Si,H,H | −344.92196350 |

F12b uses RCCSD(T)-F12b/cc-pVTZ-F12. AV5Z uses RCCSD(T)/aug-cc-pV5Z.
The existing F12a entries use different coefficients. Each new expansion
retains all 148 terms, including the absolute electronic energy. The first
atom is the center. The fit uses its two hydrogen distances, the Si–N
distance, both angles to the Si–N axis and a torsion referenced to π.
Lengths are in bohr and angles in radians. Additional points exercise
bond and angle changes, both signs of out-of-plane displacement, hydrogen
exchange and rigid motion.

### Independent replay

Use the build and replay commands in the preceding section. The script
checks source and table hashes and runs the original Fortran with analytic
internal derivatives. Each file contains nine catalog and seven extra
geometries. MERIT computes the Cartesian derivatives analytically. The
independent projection uses a five-point Jacobian at 0.0001 Å. A second
check differentiates the original energies directly. Its largest difference
from the projection was 1.50 × 10⁻⁷ eV/Å, consistent with cancellation
when differencing electronic energies near −9400 eV.

| Frozen reference | Max absolute energy difference (eV) | Max Cartesian component difference (eV/Å) |
| --- | ---: | ---: |
| qml_hbond_confined.txt | 1.16 × 10⁻¹⁴ | 1.26 × 10⁻¹⁰ |
| qml_h2sinf12b.txt | 0 | 4.19 × 10⁻¹² |
| qml_h2sincc.txt | 0 | 4.03 × 10⁻¹² |
| qml_h2nsicc.txt | 0 | 6.91 × 10⁻¹² |

These bounds round upward over the native and Python checks. The tests
allow 4 × 10⁻¹¹ eV for compiler rounding in the absolute energies and
2 × 10⁻¹⁰ eV/Å for error in the independent projection near the steep walls.

## Published LEPS Model II and four-site water dimers

### ABCD_LEPS_JMJ_1998

[Jónsson, Mills and Jacobsen, Appendix A.2, equation 18](https://hj.hi.is/papers/paperNEBleri.pdf)
gives a reduced exchange benchmark coupled to a harmonic oscillator
([chapter DOI](https://doi.org/10.1142/9789812839664_0016)). A and C are
fixed 3.742 Å apart on the x axis, with B between them. D represents the
oscillator, using Bx − Dx as in i-PI. The model describes A + BC ⇌ AB + C
in a medium. Its sites are abstract labels. No energy shift is applied.
The LEPS term vanishes for separated sites and the spring contributes
zero when relaxed.

The published b = 0.80 divides the BC terms by 1.80. The existing
`ABCD_LEPS_IPI_M2` applies it to AC. Both now use the same analytic
spring derivative. The published model uses 1.154 in working precision,
while the existing i-PI wrapper preserves its original rounding.

The independent driver calls the unmodified [i-PI V_LEPS Fortran routine](https://github.com/i-pi/i-pi/blob/a7c092008cf06581ec0ea6305b90519dd9913721/drivers/f90/pes/LEPS.f90)
with the published AB, BC, AC parameters and adds equation 18. The i-PI
Model II wrapper has different parameters and an incomplete force loop.
The gradient reference uses five-point differences of the combined
energy with a 0.0001 Å step. The driver differentiates all 12 components,
including the fixed endpoints of the two-coordinate scan. Tests cover
both exchange arrangements, the midpoint and both signs of oscillator
displacement. Tolerances are 2 × 10⁻¹² eV and 2 × 10⁻¹⁰ eV/Å to allow for
arithmetic rounding and cancellation in the differences.

### H4O2_TIP4P_Ew_2004 and H4O2_TIP4P_FB_2014

[Horn et al. (2004)](https://doi.org/10.1063/1.1683075) and
[Wang et al. (2014)](https://doi.org/10.1021/jz500737m) define two
distinct four-site rigid water models. These entries return the isolated
pair interaction at zero external field, with zero at infinite separation.
Supply two consecutive O,H,H groups in Å with 0.9572 Å bonds and a
104.52° angle. The code preserves the input geometry. It adds no internal
restraints, periodic images, cutoff or long-range corrections. Gradients
are unconstrained Cartesian derivatives of the pair energy. The negative
charge is a virtual site on each bisector. Its gradient is distributed
among the parent atoms while the Lennard-Jones interaction acts on O.

We used the OpenMM 8.6.1 Reference platform with [tip4pew.xml](https://github.com/openmm/openmm/blob/b399af4725573963b46d6c1083fdcf7a37615857/wrappers/python/openmm/app/data/tip4pew.xml)
and [tip4pfb.xml](https://github.com/openmm/openmm/blob/b399af4725573963b46d6c1083fdcf7a37615857/wrappers/python/openmm/app/data/tip4pfb.xml).
We found no original Fortran evaluator for these exact isolated pairs.
The replay evaluates only the nonbonded force, converts kJ/mol to eV
and negates the forces on the six physical atoms. It samples hydrogen
bonding, close contact, rotated configurations and long range.

Two unit charges 1 Å apart gave 14.399645478425668 eV in OpenMM versus
14.399645468683595 eV with MERIT's shared constants. In an isolated
diagnostic build matching the OpenMM prefactor reduced the differences
to at most 4.00 × 10⁻¹⁵ eV and 5.22 × 10⁻¹⁵ eV/Å. The shipped code retains
the shared constants. The limits of 10⁻⁹ eV and 3 × 10⁻⁹ eV/Å accommodate
the measured difference across these geometries.

### Replay and results

Each model has 15 points, including all nine catalog geometries.
The table gives maximum absolute errors over the Fortran and Python checks.

| Model | Energy (eV) | Cartesian component (eV/Å) |
| --- | ---: | ---: |
| ABCD_LEPS_JMJ_1998 | 8.89 × 10⁻¹⁶ | 1.03 × 10⁻¹¹ |
| H4O2_TIP4P_Ew_2004 | 4.92 × 10⁻¹⁰ | 1.84 × 10⁻⁹ |
| H4O2_TIP4P_FB_2014 | 5.22 × 10⁻¹⁰ | 1.87 × 10⁻⁹ |

Only reference regeneration needs the linked LEPS.f90 and OpenMM.
The replay checks the three input hashes. We used Python 3.11, NumPy,
OpenMM 8.6.1 and GNU Fortran with `-O0 -fcheck=all`.

```sh
mkdir -p build/originals
python -m tests.verify_jmj_water /path/to/LEPS.f90 build/originals
python -m unittest tests.test_ipi_triatomics tests.test_water_dimer_pair_models -v
```

Compare the regenerated jmj_m2.txt, tip4pew.txt and tip4pfb.txt with
the frozen files in tests/data. Evaluation, export and routine tests
use the embedded parameters and require no download.

## Collinear BeFH exchange and two rigid water dimers

### BeFH_LEPS_SCGZ_1978

This entry implements the **LEPS comparison model** in
[Table IV, page 3803](https://www-leland.stanford.edu/group/Zarelab/publinks/156.pdf#page=14)
of [Schor, Chapman, Green and Zare (1978)](https://doi.org/10.1063/1.437044).
The same paper reports a distinct configuration-interaction surface.
Use Be,F,H with F between Be and H. The model is intended for collinear
Be + FH ⇌ BeF + H. The Cartesian extension gives no independent evidence
for bent geometries. The zero is separated Be and equilibrium HF. The
BeF + H limit is −0.5 kcal/mol. The saddle at approximately 1.60964 Å
for Be–F and 1.10629 Å for F–H gives 28.49 kcal/mol above reactants,
consistent with the reported 28 kcal/mol barrier.

We did not locate the authors' 1978 implementation. The independent test
loads the published dissociation energies, lengths, inverse lengths and
Sato parameters into the unmodified general extended LEPS routines in
[BrHCl_LEPS1.f](../src/BeFH/BeFH_LEPS_SCGZ_1978.license).
The driver supplies BeF,FH,BeH parameters before PREPOT and calls POT
directly. It compensates for PREPOT's length conversion so the table's
bohr and inverse bohr values pass through unchanged. It reverses the
routine's kcal/mol conversion before converting energies and analytic
gradients to eV and eV/Å. The 15 points include the saddle, both channels,
rotated collinear approaches and separated fragments at 25 Å.

The original evaluator uses 1.41421356 for √2. A second replay changes
only that literal to sqrt(2.0D0) in a temporary copy. Keep both fixtures
to distinguish the rounding effect from a change to the surface. The
absolute test limits are 4 × 10⁻⁸ for the original and 2 × 10⁻¹² for
the full-precision replay in the public units.

### H4O2_TIP3P_FB_2014 and H4O2_TIP5P_2000

[Wang et al. (2014)](https://doi.org/10.1021/jz500737m) give the
three-site ForceBalance model. Its fitted geometry uses 1.01181082494 Å
O–H lengths and a 1.88754640288 radian H–O–H angle.
[Mahoney and Jorgensen (2000)](https://doi.org/10.1063/1.481505)
place two TIP5P charge sites on opposite sides of each water plane.
Use 0.9572 Å and 104.52° for TIP5P. MERIT constructs the lone pairs
from the O–H vectors and differentiates their cross product analytically.

Both entries use O,H,H,O,H,H labels. They return only the isolated
intermolecular interaction with zero at infinite separation. The input
geometry is preserved and the physical-atom gradients are unconstrained.
No original Fortran evaluator was found for these isolated dimers.
The independent reference uses OpenMM 8.6.1's Reference platform,
[tip3pfb.xml](https://github.com/openmm/openmm/blob/b399af4725573963b46d6c1083fdcf7a37615857/wrappers/python/openmm/app/data/tip3pfb.xml)
and [tip5p.xml](https://github.com/openmm/openmm/blob/b399af4725573963b46d6c1083fdcf7a37615857/wrappers/python/openmm/app/data/tip5p.xml).
It negates the forces after virtual-site redistribution. The 15 geometries
per model include close approaches, different orientations and long range.
The preceding four-site models' Coulomb-factor difference also applies
here. Matching that constant in a diagnostic build reduced the maximum
errors below 2 × 10⁻¹⁵ eV and 7 × 10⁻¹⁵ eV/Å. Tests retain the same
10⁻⁹ eV and 3 × 10⁻⁹ eV/Å limits with MERIT's shared constants.

### Validation and replay

| Independent reference | Max absolute energy error (eV) | Max Cartesian component error (eV/Å) |
| --- | ---: | ---: |
| BeFH, published table in original POTLIB evaluator | 1.40 × 10⁻⁸ | 2.64 × 10⁻⁸ |
| BeFH, full-precision √2 diagnostic | 2.03 × 10⁻¹⁵ | 6.67 × 10⁻¹⁵ |
| TIP3P-FB, OpenMM | 3.84 × 10⁻¹⁰ | 1.49 × 10⁻⁹ |
| TIP5P, OpenMM | 2.89 × 10⁻¹⁰ | 6.12 × 10⁻¹⁰ |

The release files are only needed to reproduce the frozen references.
Use GNU Fortran with the driver's `-O0 -std=legacy` options, NumPy and
the OpenMM environment described above. The water replay also regenerates
the previous batch's fixtures, so it takes the same i-PI source as before.

```sh
mkdir -p build/originals
python -m tests.verify_befh /path/to/BrHCl_LEPS1.f build/originals
python -m tests.verify_jmj_water /path/to/LEPS.f90 build/originals
python -m unittest tests.test_ipi_triatomics tests.test_water_dimer_pair_models -v
```

Compare befh_leps.txt, befh_leps_refined.txt, tip3pfb.txt and tip5p.txt
with their copies in tests/data. Routine tests read only the frozen data.
All parameters are embedded in the individual surfaces.

## Original TIP4P and TIP4P/2005 isolated water dimers

`H4O2_TIP4P_Original_1983` and `H4O2_TIP4P_2005` expose the
intermolecular interaction of two water molecules in O,H,H,O,H,H order.
The pair energy is zero at infinite separation. Their three charge sites
per monomer are two hydrogens and a virtual M site on the H–O–H bisector;
the oxygen carries the Lennard-Jones term. The O–H bonds and H–O–H angle
used to locate M are 0.9572 Å and 104.52°. Geometry is supplied in Å,
and the results are eV and analytic Cartesian gradients in eV/Å. These
are isolated molecular pair energies with unrestricted input coordinates;
there are no intramolecular force terms or periodic electrostatics.

The original [TIP4P paper](https://doi.org/10.1063/1.445869) and
[TIP4P/2005 paper](https://doi.org/10.1063/1.1931662) define the models.
The [LAMMPS TIP4P parameter table](https://docs.lammps.org/Howto_tip4p.html)
provides the released scalar parameters. Original TIP4P has hydrogen
charge 0.5200 e, oxygen σ 3.1536 Å, oxygen ε 0.1550 kcal/mol and O–M
0.1500 Å. TIP4P/2005 has 0.5564 e, 3.1589 Å, 0.1852 kcal/mol and
0.1546 Å respectively. All of these parameters are in the Fortran
modules; normal use needs no parameter files or downloads.

No original Fortran evaluator for these isolated dimer versions was
located. The independent calculation is the OpenMM Reference platform,
using the pinned `tip4pew.xml` layout with its numerical values replaced
by the published table. `tests.verify_jmj_water.tip4p_variants` regenerates
the two 15-point fixtures; it checks the installed XML digest before
constructing each model. The points include the nine catalog geometries,
close approaches, changed relative orientations and long range. OpenMM
returns physical-atom forces after virtual-site redistribution, which the
test negates to compare Cartesian gradients. The small differences below
come from the Coulomb prefactor in MERIT's shared physical constants.

| Model | Max energy error (eV) | Max gradient component error (eV/Å) |
| --- | ---: | ---: |
| Original TIP4P | 4.52 × 10⁻¹⁰ | 1.80 × 10⁻⁹ |
| TIP4P/2005 | 5.11 × 10⁻¹⁰ | 2.05 × 10⁻⁹ |

The routine test also checks Python atom reordering and the energy-only
path. Reproduce the frozen references in an environment with OpenMM and
NumPy, then run the comparison:

```sh
mkdir -p build/originals
python -c 'from pathlib import Path; from tests.verify_jmj_water import tip4p_variants; tip4p_variants(Path("build/originals"))'
python -m unittest tests.test_ipi_triatomics.TriatomicTests.test_four_site_water
```

### Candidate audit for this batch

The [H4 2024 reactive PIP-NN release](https://doi.org/10.1021/acs.jctc.3c01379)
is already represented by `H4_PIPNN_2024` with its fitted coefficients.
The [MMunibas CO2 triplet Fortran release](https://github.com/MMunibas/CO2-PESs)
is already represented by the five `CO2_*_RKHS` entries. The
[QuantumModelLib release](https://github.com/lauvergn/QuantumModelLib)
was also checked for additional complete Cartesian reactive fits. The
reactive fits confirmed in that audit are already in the catalog; other
entries include reduced-coordinate or illustrative models that require
additional contract work. No further reactive model was added without a
distinct fit and reproducible original comparison.
## CO2 singlet ground-state RKHS from co2.asw

`CO2_Ground_CCSDTF12_RKHS` implements the distinct singlet ground-state
[CCSD(T)-F12 release](https://github.com/MMunibas/co2.asw/tree/a83f1e45e013185c28c027b023653f0d94114784)
at revision `a83f1e45e013185c28c027b023653f0d94114784` (MIT). The model
uses O,C,O atom order, the released absolute energy zero, and Cartesian
coordinates in Å. The original `pesCO2.f90` and RKHS toolkit were compiled
with GNU Fortran and evaluated at nine off-grid geometries spanning bent,
near-linear, short-range, and long-range arrangements, plus one fast-cache
grid node. The original analytic
distance gradients were transformed to Cartesian eV/Å for comparison. The
largest observed differences were 1.9e-9 hartree in energy and 2.4e-8
hartree/bohr in a Cartesian gradient component at the grid node. The archived original outputs
and geometries are in `tests/data/co2_ground_asw_original.json`; run
`python -m unittest tests.test_co2_ground_asw` to replay the comparison.

The original evaluator uses precomputed fast RKHS lookup sums. MERIT embeds
those sums as immutable Fortran source, together with the released grid and
asymptotic coefficients; it performs no runtime file read or download.
`scripts/generate_co2_ground_lookup.py` documents the conversion from the
original `pes11_ht.kernel` file (SHA-256
`8e1851736d7a1fc31a0675c0800721827816945d19bd5e7866690363f4aa1d99`).
The new first-derivative path in `merit_rkhs` differentiates the same fast
interpolation used for energy. This fit is separate from the five existing
CO2 triplet-state entries.

## CHFClBr QML bound quartic force field

`src/CHFClBr/CHFClBr_QML_bQFF.f90` implements the default bounded quartic
force field from [QuantumModelLib revision
`32f646a`](https://github.com/lauvergn/QuantumModelLib/tree/32f646a55d557c55c51c8a572c6d9dd5d0550203).
Its 9 quadratic, 151 cubic, and 301 quartic coefficients and index tables
are embedded in `merit_chfclbr_qff_parameters.f90`. The release is MIT.
At nine Q vectors, the native Fortran evaluator agrees with the unmodified
QML `sub_Qmodel_VGH` to 4.2e-17 hartree in energy, 2.5e-17 hartree per Q
unit in all nine gradients, and 1.8e-12 hartree per Q unit squared in all
81 Hessian entries. Reproduce the archived comparison with
`python -m unittest tests.test_chfclbr_qml_native`.

QML exposes nine normal coordinates but does not provide an equilibrium
Cartesian structure and transformation matrix for this model. Accordingly
MERIT exposes `evaluate_native(q, energy, gradient, hessian)` as a Fortran
module interface with Q in the original bohr convention and energy in
hartree. This source is not counted as a Cartesian PES in the provider
catalog. Assigning those nine modes to Cartesian atom positions would
misrepresent the published model.

## QuantumModelLib remaining-system audit

The [QML source tree](https://github.com/lauvergn/QuantumModelLib/tree/32f646a55d557c55c51c8a572c6d9dd5d0550203/SRC/QML)
at revision `32f646a55d557c55c51c8a572c6d9dd5d0550203` contains several
models that are not yet general Cartesian MERIT PES entries:

| Model | Released coordinate contract | Import assessment |
| --- | --- | --- |
| CHFClBr | Nine QML Q coordinates; energy, gradient, Hessian | Native Fortran module imported and independently checked; Cartesian mapping absent |
| FormicAcid | Nine internal coordinates, trans and cis options | Candidate for a Cartesian adapter after deriving and checking QML's geometry map |
| HNO3 | One- or nine-dimensional reaction-path model with `InternalData/HNO3` tables | Candidate native-coordinate model; embed all tables and verify QML path derivatives |
| CH5 | One-, two-, or twelve-dimensional reaction-path model with `InternalData/CH5` tables | Candidate native-coordinate model, separate from existing global CH5 fits |
| DMABN | 57 vibrational coordinates and three electronic states | Candidate native three-state DPEM; needs coordinate and phase documentation |
| PH4 and PH4Jo | One- or two-dimensional reaction-path Hamiltonians with external fit tables | Candidate native-coordinate Hamiltonians; not full Cartesian PH4 PESs |

For follow-up imports, FormicAcid is the smallest self-contained molecular
model to check next in its native coordinates. HNO3, CH5 and PH4 have their
fit tables in the pinned release (75, 92 and 46 files respectively); an
offline conversion must embed the selected option's tables before a MERIT
evaluator can be built. DMABN requires a three-state matrix comparison and
an explicit normal-mode convention. These are source-complete leads, not
yet registered Cartesian surfaces.

The QML HOO DMBE, CNH Murrell, ClH2+, H2SiN, H2NSi, HNNH+, HONO,
H2O, NO3, phenol, PSB3, uracil, fulvene and retinal fits have already
been imported or matched to existing MERIT entries in the earlier QML
audit. The remaining generic DoubleWell, Tully, Henon–Heiles and related
test functions are mathematical benchmarks rather than molecular systems.

## Hydrogen-oxalate CCSD(T) PhysNet

`HC2O4m_PhysNet_CCSDT_2025` ports the separate [Andreichev et al.
hydrogen-oxalate model](https://github.com/MMunibas/oxalate/tree/2f954881fee7d07226e509f22fee8d6bcfdf9bac)
at revision `2f954881fee7d07226e509f22fee8d6bcfdf9bac` (MIT). It is
different from MERIT's existing `HC2O4m_PIP_2026` fit. Its full
double-precision CCSD(T) transfer-learning checkpoint is embedded in
surface-owned Fortran modules with only the H, C and O portions of the
released D3 tables. The generic PhysNet message-passing code is in the
core. No checkpoint, TensorFlow installation, parameter file or network
request is needed to build or evaluate the installed PES.

The native atom order is C,C,O,O,O,O,H. The original evaluator reports eV
and eV/Å. We use the author's 10 Å short-range cutoff and a total charge
of −1. Although `predict_mol.py` specifies 6 Å, the other released scripts
use 10 Å; a direct comparison with three deposited CCSD(T) points found
10 Å errors of 0.000055–0.000241 eV and 6 Å errors of 0.0699–0.399 eV.
The fitted checkpoint SHA-256 is
`959c120c13829bf1e8419a08f47d49bf92f6f4c1582d569695571176428489c6`.

At eleven released reference geometries, the self-contained evaluator
agrees with the original TensorFlow double-precision checkpoint to
2.9e-14 eV. Its centered numerical gradients agree with the original
analytic TensorFlow gradients to 1.1e-8 eV/Å across all 231 Cartesian
components. The fixture includes the released minimum and transition
state plus nine deposited CCSD(T) geometries. Run
`python -m unittest tests.test_hc2o4m_physnet` for the independent
comparison. `scripts/generate_hc2o4m_physnet_parameters.py` records the
offline checkpoint-to-Fortran conversion.

## MB-nrg halide–water dimers

The gas-phase ground-state models `ClH2Om_MBnrg`, `FH2Om_MBnrg`, `BrH2Om_MBnrg` and `IH2Om_MBnrg` use flexible water. Each returns the total energy relative to the MBX isolated monomer zeros in eV. The optional final argument of the Fortran module procedure `evaluate` returns the interaction energy after subtracting the water deformation energy at the supplied geometry. The isolated halide contributes zero. Input order is O, H, H, X in Å. The water gradient is analytic. The interaction gradient uses a five-point Cartesian stencil with a displacement of 0.0002 Å. Each standalone export embeds its coefficients and polarizabilities. [MBX source and halide model references](https://github.com/paesanilab/MBX/tree/0e01b75b47611d7d51f27a34b112bdc5e2090a50)

The independent fixture in `tests/data/mbx_halide_water.json` records MBX output at five geometries per ion, including a distorted water, the polynomial switching region and a separation beyond every polynomial cutoff. To reproduce it, build MBX at the linked revision (Apple Clang, C++17, -O0, one OpenMP thread). For each geometry, add the h2o monomer first, then f-, cl-, br- or i-, and initialize the nonperiodic system. Record Energy(true) and GetRealGrads() before calling OneBodyEnergy(false). Subtract the latter from the total for the frozen-monomer interaction. The fixture retains the native kcal/mol and kcal/mol/Å units. Run `python -m unittest tests.test_mbx_halide_water` to compare the four Fortran module interfaces against it.

Maximum absolute deviations across the 20 MBX comparisons were 1.26 × 10⁻⁹ eV for both total and interaction energies and 7.75 × 10⁻⁹ eV/Å for the 240 Cartesian components. The regression allows 2 × 10⁻⁹ eV and 1.5 × 10⁻⁸ eV/Å to accommodate roundoff in the polarization solve and numerical differentiation.

## MB-nrg alkali-metal cation–water dimers

`LiH2Op_MBnrg`, `NaH2Op_MBnrg`, `KH2Op_MBnrg`, `RbH2Op_MBnrg` and `CsH2Op_MBnrg` describe isolated, nonreactive, singly charged complexes of flexible water with Li⁺, Na⁺, K⁺, Rb⁺ and Cs⁺. Each uses its own 429 polynomial coefficients, radial parameters, ion polarizability and dispersion parameters. The two-body polynomial differs from the halide family. Both families share the water monomer, charge redistribution, polarization solve and Cartesian differentiation. All coefficients are bundled in Fortran. [Riera et al., J. Chem. Phys. 147, 161715 (2017)](https://doi.org/10.1063/1.4993213) · [Pinned MBX evaluator and fitted parameters](https://github.com/paesanilab/MBX/blob/0e01b75b47611d7d51f27a34b112bdc5e2090a50/src/potential/2b/x2b-A1B2Z2_C-v1x.cpp)

The Fortran module accepts O, H, H, ion coordinates in Å and returns total energy in eV and its Cartesian gradient in eV/Å. The optional final output of `evaluate` gives the frozen-monomer interaction energy. The monomer gradient is analytic and the interaction gradient uses a five-point stencil. The fixture in `tests/data/mbx_alkali_water.json` uses the same MBX build and energy convention as the halide comparison above. Its six geometries per ion include short-range binding, reorientation, stretched water, a point inside the ion-specific switching interval and a point beyond the cutoff. Reproduce the references by using MBX monomer identifiers h2o and li+, na+, k+, rb+ or cs+. Run `python -m unittest tests.test_mbx_halide_water.AlkaliWaterTests` for the comparison.

Across the 30 configurations the largest deviations were 2.05 × 10⁻⁹ eV for total and interaction energies and 2.55 × 10⁻⁸ eV/Å across the 360 Cartesian gradient components. Regression tolerances are 3 × 10⁻⁹ eV and 4 × 10⁻⁸ eV/Å, allowing for the independent polarization solve and the finite-difference derivative of the interaction.

## MB-nrg neutral gas-phase dimers

| MERIT evaluator | MBX monomers in Fortran input order | Reference |
| --- | --- | --- |
| `CH2O3_MBnrg` | water, carbon dioxide | [CO₂ and water](https://doi.org/10.1021/acs.jctc.9b01175) |
| `C2O4_MBnrg` | carbon dioxide, carbon dioxide | [CO₂](https://doi.org/10.1021/acs.jctc.9b01175) |
| `CH6O_MBnrg` | water, methane | [methane and water](https://doi.org/10.1021/acs.jpcb.0c08728) |
| `C2H8_MBnrg` | methane, methane | [methane](https://doi.org/10.1021/acs.jpcb.0c08728) |
| `H6N2_MBnrg` | ammonia, ammonia | [ammonia](https://doi.org/10.1063/5.0063198) |

These single-state nonreactive surfaces describe two intact, flexible monomers in vacuum. In each monomer place the central atom first. Supply coordinates in Å. The Python adapter groups labeled atoms into intact monomers by minimizing the total squared bond lengths. The Fortran module procedure `evaluate` returns the total energy in eV and optionally the frozen-monomer interaction energy in eV. Their difference is the sum of the two monomer deformation energies. Cartesian gradients of the total use a fourth-order central difference with a displacement of 0.0002 Å.

The two-body term combines a switched invariant polynomial, damped dispersion and polarizable electrostatics. Each standalone file embeds its fitted coefficients and polynomial operations. MBX parameter identifiers are `h2o`, `co2`, `ch4` and `nh3`. [Pinned MBX release](https://github.com/paesanilab/MBX/tree/0e01b75b47611d7d51f27a34b112bdc5e2090a50)

The independent fixture `tests/data/mbx_neutral_dimers.json` contains nine configurations per dimer with varied monomer deformation, orientation and separation, including points inside and beyond the polynomial switch. To reproduce it, build the linked MBX release as for the ion–water tests above. For each listed geometry call `AddMonomer` twice in table order, then `Initialize` and `Energy(true)`. Save `GetRealGrads()` before requesting `OneBodyEnergy(false)`. Record the total, the total minus the one-body energy, and every gradient component in the original kcal/mol and Å units. Run `python -m unittest tests.test_mbx_neutral_dimers` for the Fortran and labeled Python comparisons. Across 45 geometries, maximum absolute differences were 2.97 × 10⁻¹⁰ eV for either energy and 2.62 × 10⁻⁸ eV/Å for the gradient.

## MB-nrg alkali-metal dihydrates

The five gas-phase ground-state surfaces describe an alkali cation bound to two intact, flexible water molecules. Their total energy includes both water deformation energies, the water–water and ion–water pair fits, damped dispersion, a single polarization solve for the whole cluster, and the ion-specific switched three-body polynomial. The model parameters are embedded in the Fortran sources. [Riera, Brown and Paesani (2018)](https://doi.org/10.1021/acs.jpca.8b04106) · [MBX three-body coefficients](https://github.com/paesanilab/MBX/blob/0e01b75b47611d7d51f27a34b112bdc5e2090a50/src/potential/3b/x3b-h2o-ion-v1x-deg4-filtered.cpp)

| Surface | Maximum total energy error (eV) | Maximum explicit three-body error (eV) | Maximum Cartesian gradient error (eV/Å) |
| --- | ---: | ---: | ---: |
| `LiH4O2p_MBnrg` | 1.79 × 10⁻⁹ | 4.13 × 10⁻¹³ | 1.29 × 10⁻⁸ |
| `NaH4O2p_MBnrg` | 2.26 × 10⁻⁹ | 1.95 × 10⁻¹³ | 1.01 × 10⁻⁸ |
| `KH4O2p_MBnrg` | 2.66 × 10⁻⁹ | 1.33 × 10⁻¹³ | 1.03 × 10⁻⁸ |
| `RbH4O2p_MBnrg` | 1.72 × 10⁻⁹ | 2.24 × 10⁻¹³ | 8.84 × 10⁻⁹ |
| `CsH4O2p_MBnrg` | 2.68 × 10⁻⁹ | 9.06 × 10⁻¹⁴ | 1.42 × 10⁻⁸ |

Fortran input order is O,H,H,O,H,H,ion in Å. The module procedure `evaluate(x, igrad, p, g, d, explicit_three_body)` returns the total in `p(1)` and the optional MBX `ThreeBodyEnergy(false)` contribution in eV. The latter is the explicit short-range polynomial. Nonadditive induction is included in the total through the coupled dipoles. With `igrad=1`, `g(1,:,:)` gives the total Cartesian gradient in eV/Å from a fourth-order central difference with a displacement of 0.0002 Å. The Python entry point `merit.pg` accepts labeled atoms and restores gradients to input order.

The comparison uses nine geometries per ion. They include the released dihydrate coordinates, distorted and rotated waters, compact and switching-region structures, water separation and exchange. The reference fixture contains 45 total energies, 45 explicit three-body terms and 945 analytic MBX gradient components. The tolerances in the test allow for the reference polarization solver and Cartesian differentiation. Run the comparison with `python -m unittest tests.test_mbx_alkali_dihydrates` after building the extensions.

To reproduce the fixture, build MBX revision `0e01b75b47611d7d51f27a34b112bdc5e2090a50` separately. The reference driver used Apple Clang, C++17, and one OpenMP thread. For each geometry in `tests/data/mbx_alkali_dihydrates.json`, add two `h2o` monomers and the appropriate `li+`, `na+`, `k+`, `rb+` or `cs+` in that order. Call `Initialize()`, record `Energy(true)` and copy `GetRealGrads()`, then record `ThreeBodyEnergy(false)`. MBX outputs kcal/mol and kcal/mol/Å. To regenerate the embedded polynomial modules from that local checkout, run `python scripts/import_mbx_dihydrate_parameters.py /path/to/MBX`. [MBX reference examples 012–016](https://github.com/paesanilab/MBX/tree/0e01b75b47611d7d51f27a34b112bdc5e2090a50/examples/PEFs)

## MB-nrg halide dihydrates

The four gas-phase ground-state fits describe F⁻, Cl⁻, Br⁻ and I⁻ bound to two flexible water molecules. In addition to both ion–water pairs, the water–water interaction and joint polarization, each includes 3,173 fitted coefficients for the short-range ion–water–water energy. Its 41 radial variables include four virtual water sites. The halide-specific switch uses all three intermonomer distances and vanishes when either water is fully separated. [MBX halide three-body evaluator and coefficients](https://github.com/paesanilab/MBX/blob/0e01b75b47611d7d51f27a34b112bdc5e2090a50/src/potential/3b/mbnrg_3b_A1_B1C2X2_B1C2X2_deg4_v1.cpp) · [Chloride hydration](https://doi.org/10.1063/5.0059445) · [Bromide and iodide hydration](https://doi.org/10.1021/acs.jpcb.2c04698)

| Surface | Outer switch radius (Å) | Max total error (eV) | Max explicit three-body error (eV) | Max Cartesian gradient error (eV/Å) |
| --- | ---: | ---: | ---: | ---: |
| `FH4O2m_MBnrg` | 5.8 | 8.93 × 10⁻¹⁰ | 3.26 × 10⁻¹⁵ | 4.26 × 10⁻⁹ |
| `ClH4O2m_MBnrg` | 5.8 | 1.38 × 10⁻⁹ | 6.32 × 10⁻¹⁵ | 6.72 × 10⁻⁹ |
| `BrH4O2m_MBnrg` | 5.9 | 1.89 × 10⁻⁹ | 5.90 × 10⁻¹⁵ | 7.35 × 10⁻⁹ |
| `IH4O2m_MBnrg` | 6.0 | 7.19 × 10⁻¹⁰ | 9.83 × 10⁻¹⁵ | 7.08 × 10⁻⁹ |

The Fortran interface and output units follow the alkali dihydrates above. The optional `explicit_three_body` output gives the fitted three-body contribution. The total Cartesian gradient uses a fourth-order central difference. All coefficients needed for standalone evaluation are embedded.

The fixture `tests/data/mbx_halide_dihydrates.json` contains nine seven-atom configurations per ion. Its first geometry uses the first two waters and the ion from the corresponding ten-atom MBX example (025–028). Every expected value was evaluated afresh for seven atoms. Other points exercise water distortion, reorientation, exchange, compact configurations, the inside and outside of the switching radius, and separated waters. [Released MBX examples](https://github.com/paesanilab/MBX/tree/0e01b75b47611d7d51f27a34b112bdc5e2090a50/examples/PEFs)

To reproduce the references, use the same pinned MBX build and procedure as for the alkali dihydrates, with monomer identifiers `h2o`, `h2o`, and `f-`, `cl-`, `br-` or `i-`. After initialization set the published gas-phase options: a 100 Å two-body cutoff, 7 Å three-body cutoff and conjugate-gradient dipole solve with a tolerance of 10⁻¹⁶. Record `Energy(true)` and `GetRealGrads()`, followed by `ThreeBodyEnergy(false)`. With the extensions built, run `python -m unittest tests.test_mbx_halide_dihydrates tests.test_mbx_alkali_dihydrates` to verify both families through Fortran and the labeled Python interface.
