# PyPES release inventory

The other 135 release options have standalone native-coordinate evaluators under
`src/pypes_native`. Each module exports `evaluate_native(q, energy, gradient)`.
For example, compile `src/core/merit_kinds.f90` and
`src/pypes_native/merit_pypes_hof_2.f90`, then import
`evaluate_native` from `merit_pypes_hof_2`. Pass the two dimensionless Morse
stretches and the cosine of the H–O–F angle in PyPES order. The energy is in
hartree and each derivative is with respect to the corresponding input coordinate.

Use `from merit.pypes_native import models` to inspect the system, option,
coordinate kind, atom order, equilibrium geometry, and source attribution.
The 80 internal-coordinate options use distances in bohr, angles in radians
and the release's definitions of Morse, SPF, Carter–Handy and other coordinates.
The 55 normal-mode options use displacements along the published mode vectors.
Their tables store Taylor derivatives. The generators apply the repeated-index
factorials when forming polynomial coefficients. Distinct options of a single
published fit can differ away from equilibrium after expansion and truncation.

To reproduce native validation, pass the extracted PyPES `code` directory
to `scripts/verify_pypes_normal_modes.py` with NumPy, SymPy and gfortran
installed. Each comparison compiles the embedded module independently.

HOF option 1 is available as `HOF_PyPES_QFF_1999`. Its nine distorted-geometry references come from the release's `pes_derivs.get_derivatives` and `coords_transform.to_cartesian` at first order. Reference energies and gradients use PyPES's own atomic-unit constants to recover aJ and angstrom before conversion to eV. The largest differences through MERIT's Python interface with reordered atoms were 9.8e-16 eV and 1.7e-14 eV/angstrom.

[Coefficient fingerprints](PYPES_COEFFICIENTS.tsv) record the number of terms and SHA-256 of the compact JSON serialization of each initialized `ff.ff` list. These fingerprints identify coefficient tables within this release. Coordinates, equilibrium values and supplementary expressions also affect the energy.

[Preliminary overlap screen](PYPES_MATCH_SCREEN.tsv) compares absolute decimal coefficient literals at ten significant digits across MERIT Fortran system directories. It uses PyPES coefficients with at least five mantissa digits after trimming outer zeros. Citation columns flag directories containing the first author's name and a citation year in their collected Fortran headers. Common literals, unrelated citations and shared authors can give hits. Different units, transformed coefficients and alternate representations can hide matches. The [representation audit](PYPES_REPRESENTATIONS.tsv) identifies explicit upstream parent options and the MERIT candidates sharing their elemental composition.

The [2015 source distribution](https://sourceforge.net/projects/pypes-lib/files/PyPES_Library.tgz/) stores numbered coordinate representations inside each molecular module. Rows identify release options, including transformed versions of earlier fits. The tutorial module EXAMPLE5 is excluded.

| Module | PESN | Release description | Source attribution |
| --- | --- | --- | --- |
| ALF3 | 1 | AlF3 molecule. Symmetry internal coordinates: BL-BA-SinOOP2. | Pak, Y.; Sibert, E.; Woods, R. J. Chem. Phys. 1997, 107(6), 1717-1724. |
| ALF3 | 2 | AlF3 molecule. Transformed to MORSE-COSBA-SINOOP2 coordinate system from PESN 1. | Pak, Y.; Sibert, E.; Woods, R. J. Chem. Phys. 1997, 107(6), 1717-1724. |
| ALF3 | 3 | AlF3 molecule. Saved in normal mode coordinates from PESN 2. | Pak, Y.; Sibert, E.; Woods, R. J. Chem. Phys. 1997, 107(6), 1717-1724. |
| BF3 | 1 | BF3 molecule. Symmetry internal coordinates:  BL-BA-SinOOP2. | Pak, Y.; Woods, R. C. J. Chem. Phys. 1997, 106(15), 6424. |
| BF3 | 2 | BF3 molecule. Transformed to MORSE-COSBA-SINOOP2 coordinate system from PESN 1. | Pak, Y.; Woods, R. C. J. Chem. Phys. 1997, 106(15), 6424. |
| BF3 | 3 | BF3 molecule. Saved in normal mode coordinates from PESN 2. | Pak, Y.; Woods, R. C. J. Chem. Phys. 1997, 106(15), 6424. |
| BIH3 | 1 | BiH3 molecule. Internal coordinates: Morse, functions of bend angles. | Yurchenko, S. N.; Thiel, W.; Jensen, P. J. Mol. Spec. 2006, 240(2), 174-187 |
| BIH3 | 2 | BiH3 molecule. Saved in normal mode coordinates from PESN 1. | Yurchenko, S. N.; Thiel, W.; Jensen, P. J. Mol. Spec. 2006, 240(2), 174-187 |
| BRO2 | 1 | BrO2 X2B1 Electronic ground state. Internal coordinates: Morse type, Carter-Handy coordinate. | Peterson, K. A. J. Chem. Phys. 1998, 109(20), 8864 |
| BRO2 | 2 | BrO2 C2A2 electronic first excited state. Internal coordinates: Morse type, Carter-Handy coordinate. | Peterson, K. A. J. Chem. Phys. 1998, 109(20), 8864 |
| BRO2 | 3 | BrO2 X2B1 Electronic ground state. Saved in normal mode coordinates from PESN 1. | Peterson, K. A. J. Chem. Phys. 1998, 109(20), 8864 |
| BRO2 | 4 | BrO2 C2A2 electronic first excited state. Saved in normal mode coordinates from PESN 2. | Peterson, K. A. J. Chem. Phys. 1998, 109(20), 8864 |
| C2H4 | 1 | C2H4 molecule. Symmetry internal coordinates: Morse-BA-DA. | Delahaye, T.; Nikitin, A.; Rey, M.; Szalay, P.; Tyuterev, V. J. Chem. Phys. 2014, 141(10), 104301. |
| C2H4 | 2 | C2H4 molecule. Transformed to MORSE-BA-DA coordinate system from PESN 1. | Delahaye, T.; Nikitin, A.; Rey, M.; Szalay, P.; Tyuterev, V. J. Chem. Phys. 2014, 141(10), 104301. |
| C2H4 | 3 | C2H4 molecule. Saved in normal mode coordinates from PESN 2. | Delahaye, T.; Nikitin, A.; Rey, M.; Szalay, P.; Tyuterev, V. J. Chem. Phys. 2014, 141(10), 104301. |
| C3H2 | 1 | C3H2 molecule. Symmetry internal coordinates: BL-BA-DA. | Lee, T. J.; Huang, X.; Dateo, C. E. Mol. Phys. 2009, 107(8-12), 1139-1152. |
| C3H2 | 2 | C3H2 molecule. Transformed to MORSE-BA-DA coordinate system from PESN 1. | Lee, T. J.; Huang, X.; Dateo, C. E. Mol. Phys. 2009, 107(8-12), 1139-1152. |
| C3H2 | 3 | C3H2 molecule. Saved in normal mode coordinates from PESN 2. | Lee, T. J.; Huang, X.; Dateo, C. E. Mol. Phys. 2009, 107(8-12), 1139-1152. |
| C3H3 | 1 | Cyclic C3H3+ ion. FF in symmetrised Morse-Cos(BA)-SinOOP2 coordinate system. | Huang, X.; Taylor, P. R.; Lee, T. J. J. Phys. Chem. A 2011, 115(19), 5005-5016. |
| C3H3 | 2 | Cyclic C3H3+ ion. Transformed to MORSE-COSBA-SINOOP2 coordinate system from PESN 1. | Huang, X.; Taylor, P. R.; Lee, T. J. J. Phys. Chem. A 2011, 115(19), 5005-5016. |
| C3H3 | 3 | Cyclic C3H3+ ion. Saved in normal mode coordinates from PESN 2. | Huang, X.; Taylor, P. R.; Lee, T. J. J. Phys. Chem. A 2011, 115(19), 5005-5016. |
| C4 | 1 | C4 molecule. Symmetry internal coordinates: BL-BA-DA. | Wang, X.; Huang, X.; Bowman, J. M.; Lee, T. J. J. Chem. Phys. 2013, 139(22), 224302. |
| C4 | 2 | C4 molecule. Transformed to MORSE-COSBA-SINDA coordinate system from PESN 1. | Wang, X.; Huang, X.; Bowman, J. M.; Lee, T. J. J. Chem. Phys. 2013, 139(22), 224302. |
| C4 | 3 | C4 molecule. Saved in normal mode coordinates from PESN 2. | Wang, X.; Huang, X.; Bowman, J. M.; Lee, T. J. J. Chem. Phys. 2013, 139(22), 224302. |
| CF3 | 1 | CF3+ ion. Symmetry internal coordinates: BL-BA-SinOOP2. | Pak, Y.; Woods, R. C. J. Chem. Phys. 1997, 106(15), 6424. |
| CF3 | 2 | CF3+ ion. Transformed to MORSE-COSBA-SINOOP2 coordinate system from PESN 1. | Pak, Y.; Woods, R. C. J. Chem. Phys. 1997, 106(15), 6424. |
| CF3 | 3 | CF3+ ion. Saved in normal mode coordinates from PESN 1. | Pak, Y.; Woods, R. C. J. Chem. Phys. 1997, 106(15), 6424. |
| CF4 | 1 | CF4 molecule. Symmetry internal coordinates: BL-BA. | Wang, X.-G.; Sibert, E. L.; Martin, J. M. L. J. Chem. Phys. 2000, 112(3), 1353-1366. |
| CF4 | 2 | CF4 molecule. Transformed to MORSE-COSBA coordinate system from PESN 1. | Wang, X.-G.; Sibert, E. L.; Martin, J. M. L. J. Chem. Phys. 2000, 112(3), 1353-1366. |
| CF4 | 3 | CF4 molecule. Saved in normal mode coordinates from PESN 2. | Wang, X.-G.; Sibert, E. L.; Martin, J. M. L. J. Chem. Phys. 2000, 112(3), 1353-1366. |
| CH4 | 1 | CH4 molecule. Symmetry internal coordinates: BL-BA. | Lee, T. J.; Martin, J. M. L.; Taylor, P. R. J. Chem. Phys. 1995, 102(1), 254-261. |
| CH4 | 2 | CH4 molecule. Transformed to MORSE-COSBA coordinate system from PESN 1. | Lee, T. J.; Martin, J. M. L.; Taylor, P. R. J. Chem. Phys. 1995, 102(1), 254-261. |
| CH4 | 3 | CH4 molecule. Saved in normal mode coordinates from PESN 2. | Lee, T. J.; Martin, J. M. L.; Taylor, P. R. J. Chem. Phys. 1995, 102(1), 254-261. |
| CLO2 | 1 | ClO2 X2B1 electronic ground state. Internal coordinates: Morse type, Carter-Handy coordinate. | Peterson, K. A. J. Chem. Phys. 1998, 109(20), 8864 |
| CLO2 | 2 | ClO2 A2A2 electronic first excited state. Internal coordinates: Morse type, Carter-Handy coordinate. | Peterson, K. A. J. Chem. Phys. 1998, 109(20), 8864 |
| CLO2 | 3 | ClO2+ ion. Internal coordinates: Bond lengths, Carter-Handy coordinate. | Pak, Y.; Woods, R. C. J. Chem. Phys. 1996, 104(14), 5547 |
| CLO2 | 4 | ClO2 X2B1 electronic ground state. Saved in normal mode coordinates from PESN 1. | Peterson, K. A. J. Chem. Phys. 1998, 109(20), 8864 |
| CLO2 | 5 | ClO2 A2A2 electronic first excited state. Saved in normal mode coordinates from PESN 2. | Peterson, K. A. J. Chem. Phys. 1998, 109(20), 8864 |
| CLO2 | 6 | ClO2+ ion. Saved in normal mode coordinates from PESN 3. | Pak, Y.; Woods, R. C. J. Chem. Phys. 1996, 104(14), 5547 |
| F2O | 1 | F2O molecule. Internal coordinates: BL-BA. | Breidung, J.; Thiel, W.; Gauss, J.; Stanton, J. F. J. Chem. Phys. 1999, 110(8), 3687 |
| F2O | 2 | F2O molecule. Transformed to MORSE-COSBA coordinate system from PESN 1. | Breidung, J.; Thiel, W.; Gauss, J.; Stanton, J. F. J. Chem. Phys. 1999, 110(8), 3687 |
| F2O | 3 | F2O molecule. Saved in normal mode coordinates from PESN 2. | Breidung, J.; Thiel, W.; Gauss, J.; Stanton, J. F. J. Chem. Phys. 1999, 110(8), 3687 |
| FCLO3 | 1 | FClO3 molecule. Symmetry internal coordinates: BL-BA. | Cane, E.; Fusina, L.; Lamarra, M.; Tarroni, R.; Burczyk, K. J. Phys. Chem. A 2008, 112(51), 13729-13736. |
| FCLO3 | 2 | FClO3 molecule. Transformed to MORSE-COSBA coordinate system from PESN 1. | Cane, E.; Fusina, L.; Lamarra, M.; Tarroni, R.; Burczyk, K. J. Phys. Chem. A 2008, 112(51), 13729-13736. |
| FCLO3 | 3 | FClO3 molecule. Saved in normal mode coordinates from PESN 2. | Cane, E.; Fusina, L.; Lamarra, M.; Tarroni, R.; Burczyk, K. J. Phys. Chem. A 2008, 112(51), 13729-13736. |
| H2CO | 1 | H2CO molecule. Complicated functional form based on BL-BA-DA internals. | Yachmenev, A.; Yurchenko, S. N.; Jensen, P.; Thiel, W. J. Chem. Phys. 2011, 134(24), 244307-244307-11 |
| H2CO | 2 | H2CO molecule. Saved in normal mode coordinates from PESN 1. | Yachmenev, A.; Yurchenko, S. N.; Jensen, P.; Thiel, W. J. Chem. Phys. 2011, 134(24), 244307-244307-11 |
| H2O | 1 | H2O molecule. Internal coordinates: BL-BA. | Huang, X.; Lee, T. J. J. Chem. Phys. 2008, 129(4), 044312-044312-14 |
| H2O | 2 | H2O molecule. Transformed to MORSE-COSBA coordinate system from PESN 1. | Huang, X.; Lee, T. J. J. Chem. Phys. 2008, 129(4), 044312-044312-14 |
| H2O | 3 | H2O molecule. Saved in normal mode coordinates from PESN 2. | Huang, X.; Lee, T. J. J. Chem. Phys. 2008, 129(4), 044312-044312-14 |
| H2O2 | 1 | H2O2 molecule. Complicated functional form, based on SPF-BA-DA internals. | Malyszek, P.; Koput, J. J. Comput. Chem. 2013, 34(5), 337-345. |
| H2O2 | 2 | H2O2 molecule. Saved in normal mode coordinates from PESN 1. | Malyszek, P.; Koput, J. J. Comput. Chem. 2013, 34(5), 337-345. |
| H2O2 | 3 | Deuterated H2O2 molecule. Saved in normal mode coordinates from PESN 1. | Malyszek, P.; Koput, J. J. Comput. Chem. 2013, 34(5), 337-345. |
| H2SIO | 1 | H2SiO molecule. Internal coordinates: SPF-BA-DA. | Koput, J.; Carter, S.; Handy, N. C. Chem. Phys. Lett. 1999, 301(1), 1-9. |
| H2SIO | 2 | H2SiO molecule. Saved in normal mode coordinates from PESN 1. | Koput, J.; Carter, S.; Handy, N. C. Chem. Phys. Lett. 1999, 301(1), 1-9. |
| HO2 | 1 | HO2+ 3A" electronic ground state. Internal coordinates: BL-BA. | Huang, X.; Lee, T. J. J. Chem. Phys. 2008, 129(4), 044312-044312-14 |
| HO2 | 2 | HO2+ 1A' electronic excited state. Internal coordinates: BL-BA. | Huang, X.; Lee, T. J. J. Chem. Phys. 2008, 129(4), 044312-044312-14 |
| HO2 | 3 | HO2+ 3A" electronic ground state. Transformed to MORSE-COSBA coordinate system from PESN 1. | Huang, X.; Lee, T. J. J. Chem. Phys. 2008, 129(4), 044312-044312-14 |
| HO2 | 4 | HO2+ 3A" electronic ground state. Saved in normal mode coordinates from PESN 3. | Huang, X.; Lee, T. J. J. Chem. Phys. 2008, 129(4), 044312-044312-14 |
| HO2 | 5 | HO2+ 1A' electronic excited state. Transformed to MORSE-COSBA coordinate system from PESN 2. | Huang, X.; Lee, T. J. J. Chem. Phys. 2008, 129(4), 044312-044312-14 |
| HO2 | 6 | HO2+ 1A' electronic excited state. Saved in normal mode coordinates from PESN 5. | Huang, X.; Lee, T. J. J. Chem. Phys. 2008, 129(4), 044312-044312-14 |
| HOBR | 1 | HOBr molecule. Internal coordinates: BL-CH. | Peterson, K. A. Spectrochim. Acta Part A: Mol. Biomol. Spectrosc. 1997, 53(8), 1051-1064 |
| HOBR | 2 | HOBr molecule. Saved in normal mode coordinates from PESN 1. | Peterson, K. A. Spectrochim. Acta Part A: Mol. Biomol. Spectrosc. 1997, 53(8), 1051-1064 |
| HOCL | 1 | HOCl molecule. Internal coordinates: BL-CH. | Peterson, K. A. Spectrochim. Acta Part A: Mol. Biomol. Spectrosc. 1997, 53(8), 1051-1064 |
| HOCL | 2 | HOCl molecule. Saved in normal mode coordinates from PESN 1. | Peterson, K. A. Spectrochim. Acta Part A: Mol. Biomol. Spectrosc. 1997, 53(8), 1051-1064 |
| HOCO | 1 | cis-HOCO molecule. Internal coordinates: BL-BA-DA. | Fortenberry, R. C.; Huang, X.; Francisco, J. S.; Crawford, T. D.; Lee, T. J. J. Chem. Phys. 2011, 135(21), 214303-214303-10. |
| HOCO | 2 | trans-HOCO molecule. Internal coordinates: BL-BA-DA. | Fortenberry, R. C.; Huang, X.; Francisco, J. S.; Crawford, T. D.; Lee, T. J. J. Chem. Phys. 2011, 135(13), 134301-134301-8. |
| HOCO | 3 | cis-HOCO molecule. Transformed to MORSE-COSBA-SINDA coordinate system from PESN 1. | Fortenberry, R. C.; Huang, X.; Francisco, J. S.; Crawford, T. D.; Lee, T. J. J. Chem. Phys. 2011, 135(21), 214303-214303-10. |
| HOCO | 4 | cis-HOCO molecule. Saved in normal mode coordinates from PESN 3. | Fortenberry, R. C.; Huang, X.; Francisco, J. S.; Crawford, T. D.; Lee, T. J. J. Chem. Phys. 2011, 135(21), 214303-214303-10. |
| HOCO | 5 | Deuterated cis-HOCO molecule. Saved in normal mode coordinates from PESN 3. | Fortenberry, R. C.; Huang, X.; Francisco, J. S.; Crawford, T. D.; Lee, T. J. J. Chem. Phys. 2011, 135(21), 214303-214303-10. |
| HOCO | 6 | trans-HOCO molecule. Transformed to MORSE-COSBA-SINDA coordinate system from PESN 2. | Fortenberry, R. C.; Huang, X.; Francisco, J. S.; Crawford, T. D.; Lee, T. J. J. Chem. Phys. 2011, 135(13), 134301-134301-8. |
| HOCO | 7 | trans-HOCO molecule. Saved in normal mode coordinates from PESN 6. | Fortenberry, R. C.; Huang, X.; Francisco, J. S.; Crawford, T. D.; Lee, T. J. J. Chem. Phys. 2011, 135(13), 134301-134301-8. |
| HOCO | 8 | Deuterated trans-HOCO molecule. Saved in normal mode coordinates from PESN 6. | Fortenberry, R. C.; Huang, X.; Francisco, J. S.; Crawford, T. D.; Lee, T. J. J. Chem. Phys. 2011, 135(13), 134301-134301-8. |
| HOF | 1 | HOF molecule. Internal coordinates: BL-BA. | Breidung, J.; Thiel, W.; Gauss, J.; Stanton, J. F. J. Chem. Phys. 1999, 110(8), 3687 |
| HOF | 2 | HOF molecule. Transformed to MORSE-COSBA coordinate system from PESN 1. | Breidung, J.; Thiel, W.; Gauss, J.; Stanton, J. F. J. Chem. Phys. 1999, 110(8), 3687 |
| HOF | 3 | HOF molecule. Saved in normal mode coordinates from PESN 2. | Breidung, J.; Thiel, W.; Gauss, J.; Stanton, J. F. J. Chem. Phys. 1999, 110(8), 3687 |
| HSIOH | 1 | cis-HSiOH molecule. Internal coordinates: BL-BA-DA. | Martin, J. J. Phys. Chem. A 1998, 102(8), 1394-1404. |
| HSIOH | 2 | trans-HSiOH molecule. Internal coordinates: BL-BA-DA. | Martin, J. J. Phys. Chem. A 1998, 102(8), 1394-1404. |
| HSIOH | 3 | cis-HSiOH molecule. Transformed to MORSE-COSBA-SINDA coordinate system from PESN 1. | Martin, J. J. Phys. Chem. A 1998, 102(8), 1394-1404. |
| HSIOH | 4 | cis-HSiOH molecule. Saved in normal mode coordinates from PESN 3. | Martin, J. J. Phys. Chem. A 1998, 102(8), 1394-1404. |
| HSIOH | 5 | Deuterated cis-HSiOH molecule. Saved in normal mode coordinates from PESN 3. | Martin, J. J. Phys. Chem. A 1998, 102(8), 1394-1404. |
| HSIOH | 6 | trans-HSiOH molecule. Transformed to MORSE-COSBA-SINDA coordinate system from PESN 2. | Martin, J. J. Phys. Chem. A 1998, 102(8), 1394-1404. |
| HSIOH | 7 | trans-HSiOH molecule. Saved in normal mode coordinates from PESN 6. | Martin, J. J. Phys. Chem. A 1998, 102(8), 1394-1404. |
| HSIOH | 8 | Deuterated trans-HSiOH molecule. Saved in normal mode coordinates from PESN 6. | Martin, J. J. Phys. Chem. A 1998, 102(8), 1394-1404. |
| HSOH | 1 | HSOH molecule. Internal coordinates: Morse, BA, cosine of dihedral angle. | Yurchenko, S. N.; Yachmenev, A.; Thiel, W.; Baum, O.; Giesen, T. F.; Melnikov, V. V.; Jensen, P. J. Mol. Spec. 2009, 257(1), 57-65. |
| HSOH | 2 | HSOH molecule. Saved in normal mode coordinates from PESN 1. | Yurchenko, S. N.; Yachmenev, A.; Thiel, W.; Baum, O.; Giesen, T. F.; Melnikov, V. V.; Jensen, P. J. Mol. Spec. 2009, 257(1), 57-65. |
| N2H2 | 1 | trans-N2H2 molecule. Symmetry internal coordinates: BL-BA-DA. | Martin, J. M. L.; Taylor, P. R. Spectrochim. Acta Part A: Mol. Biomol. Spectrosc. 1997, 53(8), 1039-1050. |
| N2H2 | 2 | trans-N2H2 molecule. Transformed to MORSE-COSBA-SINDA coordinate system from PESN 1. | Martin, J. M. L.; Taylor, P. R. Spectrochim. Acta Part A: Mol. Biomol. Spectrosc. 1997, 53(8), 1039-1050. |
| N2H2 | 3 | trans-N2H2 molecule. Saved in normal mode coordinates from PESN 2. | Martin, J. M. L.; Taylor, P. R. Spectrochim. Acta Part A: Mol. Biomol. Spectrosc. 1997, 53(8), 1039-1050. |
| NF3 | 1 | NF3 molecule. Symmetry internal coordinates: BL-BA. | Tarroni, R.; Palmieri, P.; Senent, M. L.; Willetts, A. Chem. Phys. Lett. 1996, 257(1), 23-30. |
| NF3 | 2 | NF3 molecule. Transformed to MORSE-COSBA coordinate system from PESN 1. | Tarroni, R.; Palmieri, P.; Senent, M. L.; Willetts, A. Chem. Phys. Lett. 1996, 257(1), 23-30. |
| NF3 | 3 | NF3 molecule. Saved in normal mode coordinates from PESN 2. | Tarroni, R.; Palmieri, P.; Senent, M. L.; Willetts, A. Chem. Phys. Lett. 1996, 257(1), 23-30. |
| NH2 | 1 | NH2- ion. Internal coordinates: BL-BA. | Huang, X.; Lee, T. J. J. Chem. Phys. 2009, 131(10), 104301-104301-15. |
| NH2 | 2 | NH2- ion. Transformed to MORSE-COSBA coordinate system from PESN 1. | Huang, X.; Lee, T. J. J. Chem. Phys. 2009, 131(10), 104301-104301-15. |
| NH2 | 3 | NH2- ion. Saved in normal mode coordinates from PESN 2. | Huang, X.; Lee, T. J. J. Chem. Phys. 2009, 131(10), 104301-104301-15. |
| NH3 | 1 | NH3 molecule. Internal coordinates: Morse, functions of bend angles. | Yurchenko, S. N.; Zheng, J.; Lin, H.; Jensen, P.; Thiel, W. J. Chem. Phys. 2005, 123(13), 134308-134308-14. |
| NH3 | 2 | NH3 molecule. Saved in normal mode coordinates from PESN 1. | Yurchenko, S. N.; Zheng, J.; Lin, H.; Jensen, P.; Thiel, W. J. Chem. Phys. 2005, 123(13), 134308-134308-14. |
| NH4 | 1 | NH4+ ion. Symmetry internal coordinates: BL-BA. | Martin, J.; Lee, T. Chem. Phys. Lett. 1996, 258(1-2), 129-135. |
| NH4 | 2 | NH4+ ion. Transformed to MORSE-COSBA coordinate system from PESN 1. | Martin, J.; Lee, T. Chem. Phys. Lett. 1996, 258(1-2), 129-135. |
| NH4 | 3 | NH4+ ion. Saved in normal mode coordinates from PESN 2. | Martin, J.; Lee, T. Chem. Phys. Lett. 1996, 258(1-2), 129-135. |
| OPH3 | 1 | OPH3 molecule. Symmetry internal coordinates: BL-BA. | Lamarra, M.; Tarroni, R. Mol. Phys. 2011, 109(17-18), 2095-2104. |
| OPH3 | 2 | OPH3 molecule. Transformed to MORSE-COSBA coordinate system from PESN 1. | Lamarra, M.; Tarroni, R. Mol. Phys. 2011, 109(17-18), 2095-2104. |
| OPH3 | 3 | OPH3 molecule. Saved in normal mode coordinates from PESN 2. | Lamarra, M.; Tarroni, R. Mol. Phys. 2011, 109(17-18), 2095-2104. |
| PF2 | 1 | PF2+ ion. Internal coordinates: BL-CH. | Pak, Y.; Woods, R. C. J. Chem. Phys. 1996, 104(14), 5547. |
| PF2 | 2 | PF2+ ion. Saved in normal mode coordinates from PESN 1. | Pak, Y.; Woods, R. C. J. Chem. Phys. 1996, 104(14), 5547. |
| PH3 | 1 | PH3 molecule. Internal coordinates: Morse, functions of bend angles. | Ovsyannikov, R. I.; Thiel, W.; Yurchenko, S. N.; Carvajal, M.; Jensen, P. J. Chem. Phys. 2008, 129(4), 044309-044309-8 |
| PH3 | 2 | PH3 molecule. Saved in normal mode coordinates from PESN 1. | Ovsyannikov, R. I.; Thiel, W.; Yurchenko, S. N.; Carvajal, M.; Jensen, P. J. Chem. Phys. 2008, 129(4), 044309-044309-8 |
| PO2 | 1 | PO2- ion. Internal coordinates: BL-CH. | Pak, Y.; Woods, R. C. J. Chem. Phys. 1996, 104(14), 5547. |
| PO2 | 2 | PO2- ion. Saved in normal mode coordinates from PESN 1. | Pak, Y.; Woods, R. C. J. Chem. Phys. 1996, 104(14), 5547. |
| SBH3 | 1 | SbH3 molecule. Internal coordinates: Morse, functions of bend angles. | Yurchenko, S. N.; Thiel, W.; Jensen, P. J. Mol. Spec. 2006, 240(2), 174-187 |
| SBH3 | 2 | SbH3 molecule. Saved in normal mode coordinates from PESN 1. | Yurchenko, S. N.; Thiel, W.; Jensen, P. J. Mol. Spec. 2006, 240(2), 174-187 |
| SIF2 | 1 | SiF2 molecule. Internal coordinates: BL-CH. | Pak, Y.; Woods, R. C. J. Chem. Phys. 1996, 104(14), 5547. |
| SIF2 | 2 | SiF2 molecule. Saved in normal mode coordinates from PESN 1. | Pak, Y.; Woods, R. C. J. Chem. Phys. 1996, 104(14), 5547. |
| SIF3 | 1 | SiF3+ ion. Symmetry internal coordinates: BL-BA-SinOOP2. | Pak, Y.; Sibert, E.; Woods, R. J. Chem. Phys. 1997, 107(6), 1717-1724. |
| SIF3 | 2 | SiF3+ ion. Transformed to MORSE-COSBA-SINOOP2 coordinate system from PESN 1. | Pak, Y.; Sibert, E.; Woods, R. J. Chem. Phys. 1997, 107(6), 1717-1724. |
| SIF3 | 3 | SiF3+ ion. Saved in normal mode coordinates from PESN 2. | Pak, Y.; Sibert, E.; Woods, R. J. Chem. Phys. 1997, 107(6), 1717-1724. |
| SIF4 | 1 | SiF4 molecule. Symmetry internal coordinates: BL-BA. | Wang, X.-G.; Sibert, E. L.; Martin, J. M. L. J. Chem. Phys. 2000, 112(3), 1353-1366. |
| SIF4 | 2 | SiF4 molecule. Transformed to MORSE-COSBA coordinate system from PESN 1. | Wang, X.-G.; Sibert, E. L.; Martin, J. M. L. J. Chem. Phys. 2000, 112(3), 1353-1366. |
| SIF4 | 3 | SiF4 molecule. Saved in normal mode coordinates from PESN 2. | Wang, X.-G.; Sibert, E. L.; Martin, J. M. L. J. Chem. Phys. 2000, 112(3), 1353-1366. |
| SIH3 | 1 | SiH3- ion. Symmetry internal coordinates: BL-BA. | Aarset, K.; Csaszar, A. G.; Sibert III, E. L.; Allen, W. D.; Schaefer III, H. F.; Klopper,W.; Noga, J. J. Chem. Phys. 2000, 112(9), 4053-4063. |
| SIH3 | 2 | SIH3- ion. Transformed to MORSE-COSBA coordinate system from PESN 1. | Reference: Aarset, K.; Csaszar, A. G.; Sibert III, E. L.; Allen, W. D.; Schaefer III, H. F.; Klopper,W.; Noga, J. J. Chem. Phys. 2000, 112(9), 4053-4063. |
| SIH3 | 3 | SIH3- ion. Saved in normal mode coordinates from PESN 2. | Reference: Aarset, K.; Csaszar, A. G.; Sibert III, E. L.; Allen, W. D.; Schaefer III, H. F.; Klopper,W.; Noga, J. J. Chem. Phys. 2000, 112(9), 4053-4063. |
| SIH4 | 1 | SiH4 molecule. Symmetry internal coordinates: BL-BA. | Martin, J.; Baldridge, K.; Lee, T. Mol. Phys. 1999, 97(8), 945-953. |
| SIH4 | 2 | SiH4 molecule. Transformed to MORSE-COSBA coordinate system from PESN 1. | Martin, J.; Baldridge, K.; Lee, T. Mol. Phys. 1999, 97(8), 945-953. |
| SIH4 | 3 | SiH4 molecule. Saved in normal mode coordinates from PESN 2. | Martin, J.; Baldridge, K.; Lee, T. Mol. Phys. 1999, 97(8), 945-953. |
| SNH4 | 1 | SnH4 molecule. Symmetry internal coordinates: BL-BA. | Fusina, L.; Nivellini, G.; Salzillo, T.; Lamarra, M.; Tarroni, R. J. Chem. Phys. 2012, 137(20), 204316-204316-10 |
| SNH4 | 2 | SnH4 molecule. Transformed to MORSE-COSBA coordinate system from PESN 1. | Fusina, L.; Nivellini, G.; Salzillo, T.; Lamarra, M.; Tarroni, R. J. Chem. Phys. 2012, 137(20), 204316-204316-10 |
| SNH4 | 3 | SnH4 molecule. Saved in normal mode coordinates from PESN 2. | Fusina, L.; Nivellini, G.; Salzillo, T.; Lamarra, M.; Tarroni, R. J. Chem. Phys. 2012, 137(20), 204316-204316-10 |
| SO2 | 1 | SO2 molecule. Internal coordinates: BL-CH. | Pak, Y.; Woods, R. C. J. Chem. Phys. 1996, 104(14), 5547. |
| SO2 | 2 | SO2 molecule. Saved in normal mode coordinates from PESN 1. | Pak, Y.; Woods, R. C. J. Chem. Phys. 1996, 104(14), 5547. |
| SO3 | 1 | SO3 molecule. Symmetry internal coordinates: BL-BA-SinOOP1. | Martin, J. Spectrochim. Acta Part A: Mol. Biomol. Spectrosc. 1999, 55(3), 709-718. |
| SO3 | 2 | SO3 molecule. Transformed to MORSE-COSBA-SINOOP1 coordinate system from PESN 1. | Martin, J. Spectrochim. Acta Part A: Mol. Biomol. Spectrosc. 1999, 55(3), 709-718. |
| SO3 | 3 | SO3 molecule. Saved in normal mode coordinates from PESN 2. | Martin, J. Spectrochim. Acta Part A: Mol. Biomol. Spectrosc. 1999, 55(3), 709-718. |
| SPH3 | 1 | SPH3 molecule. Symmetry internal coordinates: BL-BA. | Lamarra, M.; Tarroni, R. Mol. Phys. 2011, 109(17-18), 2095-2104. |
| SPH3 | 2 | SPH3 molecule. Transformed to MORSE-COSBA coordinate system from PESN 1. | Lamarra, M.; Tarroni, R. Mol. Phys. 2011, 109(17-18), 2095-2104. |
| SPH3 | 3 | SPH3 molecule. Saved in normal mode coordinates from PESN 2. | Lamarra, M.; Tarroni, R. Mol. Phys. 2011, 109(17-18), 2095-2104. |
