#!/usr/bin/env python3
"""Generate the compact system index and detailed PES catalog in README."""

from __future__ import annotations

import argparse
from functools import lru_cache
from html import escape
from collections import defaultdict
import json
from pathlib import Path
import re
import sys


REPOSITORY_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(REPOSITORY_ROOT))

from merit.core.catalog import surface_catalog
from merit.core.registry import SurfaceSource, discover_surface_sources


README = REPOSITORY_ROOT / "README.md"
FIXTURE = REPOSITORY_ROOT / "tests" / "data" / "all_surface_references.json"
SYSTEM_HEADING = "## Supported systems"
DETAIL_HEADING = "## Detailed potential energy surface catalog"
LEGACY_HEADING = "## Potential energy surface catalog"
SYSTEM_START_MARKER = "<!-- BEGIN GENERATED SYSTEM CATALOG -->"
SYSTEM_END_MARKER = "<!-- END GENERATED SYSTEM CATALOG -->"
DETAIL_START_MARKER = "<!-- BEGIN GENERATED PES CATALOG -->"
DETAIL_END_MARKER = "<!-- END GENERATED PES CATALOG -->"
SYSTEM_INDEX_GROUPS = (
    ("A–B", "AB"),
    ("C", "C"),
    ("D–G", "DEFG"),
    ("H", "H"),
    ("I–M", "IJKLM"),
    ("N", "N"),
    ("O–Z", "OPQRSTUVWXYZ"),
)
MODEL_FAMILIES = (
    (re.compile(r"CO2_Ground_CCSDTF12_RKHS"), "CO + O association and dissociation on the singlet ground-state CCSD(T)-F12 RKHS fit"),
    (re.compile(r"H2O_ESA_1988"), "First-band H₂O photodissociation to H + OH, Engel–Schinke–Staemmler A-state"),
    (re.compile(r"HeH2p_AP_LR_2024"), "H + HeH⁺ ⇌ H₂⁺ + He, long-range corrected Aguado–Paniagua"),
    (re.compile(r"H2O_PS_1997"), "H₂O ⇌ OH + H, Partridge–Schwenke empirical monomer"),
    (re.compile(r"CH2_3App_NN_2026"), "C(³P) + H₂ ⇌ CH + H, coupled first and second triplet A″ states"),
    (re.compile(r"CH2BrCl_VT_2012"), "Spin-coupled Valero–Truhlar bromochloromethane photodissociation"),
    (re.compile(r"HN2_KSW_1991"), "Diazenyl decay to H + N₂ on the Koizumi–Schatz–Walch"),
    (re.compile(r"HBr_VTJ_2008"), "HBr photodissociation on the spin-coupled Valero–Truhlar–Jasper"),
    (re.compile(r"LiFH_AP_IITK"), "Li + HF ⇌ LiF + H on the Aguado–Paniagua many-body"),
    (re.compile(r"CNH_Makhnev_2018"), "HCN ⇌ HNC isomerization on the corrected global MRCI"),
    (re.compile(r"H2Ni_LD_LEPS_1986"), "H₂ dissociative adsorption on rigid Ni(100), Lee–DePristo"),
    (re.compile(r"NH3_MBMW_1984"), "ammonia umbrella inversion, Maessen–Bopp–McLaughlin–Wolfsberg"),
    (re.compile(r"CH3_MHG_2006"), "CH + H₂ ⇌ CH₂ + H via the ground-state methyl radical"),
    (re.compile(r"OHCl_RSW_4C_1999"), "triplet O + HCl ⇌ OH + Cl, RSW 4C"),
    (re.compile(r"HC2O4m_PIP_2026"), "hydrogen oxalate intramolecular proton transfer"),
    (re.compile(r"HC2O4m_PhysNet_CCSDT_2025"), "hydrogen oxalate intramolecular proton transfer on CCSD(T) transfer-learning PhysNet"),
    (re.compile(r"CH5p_Qu_PIP_2024"), "fluxional methanium CCSD(T) PIP refit"),
    (re.compile(r"C2H6O_Ethanol_DeltaPIP_2022"), "Ethanol trans–gauche torsional isomerization CCSD(T) delta-PIP"),
    (re.compile(r"C3H7NO_NMA_DeltaPIP_2021"), "N-methylacetamide cis–trans amide isomerization CCSD(T) delta-PIP"),
    (re.compile(r"H2O2_APTY_2016"), "Hydrogen peroxide torsional isomerization (APTY)"),
    (re.compile(r"LiH2p_1_1Ap_2023"), "LiH₂⁺ hydrogen exchange, first singlet A prime"),
    (re.compile(r"LiH2p_2_1Ap_2023"), "LiH₂⁺ hydrogen exchange, second singlet A prime"),
    (re.compile(r"LiH2p_1_1App_2023"), "LiH₂⁺ hydrogen exchange, first singlet A double prime"),
    (re.compile(r"LiH2p_1_3Ap_2023"), "LiH₂⁺ hydrogen exchange, first triplet A prime"),
    (re.compile(r"LiH2p_2_3Ap_2023"), "LiH₂⁺ hydrogen exchange, second triplet A prime"),
    (re.compile(r"LiH2p_1_3App_2023"), "LiH₂⁺ hydrogen exchange, first triplet A double prime"),
    (re.compile(r"AsH3_AVQZ_DK_2019"), "Arsine umbrella inversion (AVQZ-DK ab initio fit)"),
    (re.compile(r"AsH3_VQZ_PP_F12_2019"), "Arsine umbrella inversion (VQZ-PP-F12 ab initio fit)"),
    (re.compile(r"AsH3_CYT18_2019"), "Arsine umbrella inversion (CYT18 spectroscopic fit)"),
    (re.compile(r"PH3_SAlTY_2015"), "Phosphine umbrella inversion (SAlTY spectroscopic fit)"),
    (re.compile(r"NH3_BYTe_2011"), "Ammonia umbrella inversion (BYTe spectroscopic fit)"),
    (re.compile(r"NH3_CoYuTe_2019"), "Ammonia umbrella inversion (CoYuTe spectroscopic fit)"),
    (re.compile(r"H3Op_eXeL_2020"), "Hydronium umbrella inversion (eXeL)"),
    (re.compile(r"H5O2p_PES110K"), "Zundel ion PES110K proton transfer and dissociation"),
    (re.compile(r"H5O2p_PES60K"), "Zundel ion PES60K proton transfer and dissociation"),
    (re.compile(r"N2Op_Quartet"), "quartet N₂O⁺ PIP neural network"),
    (re.compile(r"FHFm_CM"), "bifluoride proton-transfer and dissociation"),
    (re.compile(r"Na2Rb2_PIPNN"), "NaRb + NaRb ⇌ Na₂ + Rb₂ exchange"),
    (re.compile(r"HeH2p_ADT"), "four-state HeH₂⁺ diabatic matrix"),
    (re.compile(r"Li2H_Global_MSA"), "global Li + LiH and H + Li₂ reactive"),
    (re.compile(r"H3COp_LFC"), "H₃⁺ + CO proton-transfer"),
    (re.compile(r"CH3Cl2m_Tucker"), "chloride–methyl chloride identity substitution"),
    (re.compile(r"FNH3_FI_NN"), "fluorine–ammonia hydrogen abstraction"),
    (re.compile(r"HCO_Song"), "H + CO association and dissociation"),
    (re.compile(r"FH2_SW"), "Stark–Werner fluorine–hydrogen abstraction"),
    (re.compile(r"ClH2_BW4"), "spin-free Bian–Werner chlorine–hydrogen abstraction"),
    (re.compile(r"GRB_Singlet"), "singlet oxygen–acetylene reactive"),
    (re.compile(r"GRB_Triplet"), "triplet oxygen–acetylene reactive"),
    (re.compile(r"PPKT_Fit2"), "global H₃⁺ ground-state"),
    (re.compile(r"Koput|OY2T"), "ground-state spectroscopic"),
    (re.compile(r"HeH2O_SAPT"), "rigid-water–helium SAPT interaction"),
    (re.compile(r"qAQUA"), "flexible-water cluster, one- through four-body"),
    (re.compile(r"CCpol23"), "many-body rigid-water cluster interaction"),
    (re.compile(r"VQZANOplus"), "HCN–HNC isomerization"),
    (re.compile(r"PES15K|HOT_WAT|AYT2"), "spectroscopic"),
    (re.compile(r"HeCO_SAPT"), "flexible CO–helium interaction"),
    (re.compile(r"Botschwina", re.IGNORECASE), "spectroscopic polynomial"),
    (re.compile(r"Murrell", re.IGNORECASE), "extended-Rydberg many-body"),
    (re.compile(r"R?CCSDT_F12|CC5", re.IGNORECASE), "coupled-cluster polynomial"),
    (re.compile(r"3x3_DPEM", re.IGNORECASE), "neural-network coupled"),
    (re.compile(r"sGDML", re.IGNORECASE), "symmetric gradient-domain machine-learning"),
    (re.compile(r"FI_?NN", re.IGNORECASE), "fundamental-invariant neural-network"),
    (re.compile(r"CXZ", re.IGNORECASE), "segmented neural-network"),
    (re.compile(r"(?:^|_)NN(?:_|$)", re.IGNORECASE), "neural-network"),
    (re.compile(r"BMKP", re.IGNORECASE), "BMKP global analytic"),
    (re.compile(r"Klos", re.IGNORECASE), "rare-gas--diatom analytic"),
    (re.compile(r"PIPNN", re.IGNORECASE), "PIP neural-network"),
    (re.compile(r"APRP", re.IGNORECASE), "anchor-points reactive"),
    (re.compile(r"VBMM", re.IGNORECASE), "valence-bond molecular-mechanics"),
    (re.compile(r"LEPS|(?:^|_)LEP(?:_|$)", re.IGNORECASE), "LEPS reactive"),
    (re.compile(r"(?:^|_)PIP(?:_|$)", re.IGNORECASE), "permutationally invariant polynomial"),
    (re.compile(r"Surfgen", re.IGNORECASE), "Surfgen multistate"),
    (re.compile(r"(?:^|_)EAM\d*(?:_|$)", re.IGNORECASE), "embedded-atom"),
    (re.compile(r"(?:^|_)VBO\d*(?:_|$)", re.IGNORECASE), "valence-bond-order"),
    (re.compile(r"RKHS", re.IGNORECASE), "RKHS-fitted"),
    (re.compile(r"DMBE_ES_SS", re.IGNORECASE), "energy-switched DMBE/spectroscopic"),
    (re.compile(r"DMBE", re.IGNORECASE), "double many-body expansion"),
    (re.compile(r"(?:^|_)MBE(?:_|$)", re.IGNORECASE), "many-body expansion"),
    (re.compile(r"(?:^|_)MBP(?:_|$)", re.IGNORECASE), "many-body polynomial"),
    (re.compile(r"(?:^|_)ZV(?:_|$)", re.IGNORECASE), "ZV analytic"),
    (re.compile(r"(?:^|_)DIM(?:_|$)", re.IGNORECASE), "diatomics-in-molecules"),
    (re.compile(r"(?:^|_)GEN(?:_|$)", re.IGNORECASE), "general analytic"),
)

SPECIAL_COMPOSITIONS = {
    "PSB3": "C<sub>5</sub>H<sub>8</sub>N<sup>+</sup> (PSB3)",
    "WaterCluster": "(H<sub>2</sub>O)<sub>n</sub>",
    "AlmHn": "Al<sub>m</sub>H<sub>n</sub>",
    "CH4_H2O_H2O": "CH<sub>4</sub>·(H<sub>2</sub>O)<sub>2</sub>",
    "COCO": "C<sub>2</sub>O<sub>2</sub>",
    "D2CO_H2": "D<sub>2</sub>CO–H<sub>2</sub>",
    "H2_H2O20": "H<sub>2</sub>·(H<sub>2</sub>O)<sub>20</sub>",
    "HDCO_H2": "HDCO–H<sub>2</sub>",
    "HOCO_Ar": "HOCO·Ar",
    "malonaldehyde": "C<sub>3</sub>H<sub>4</sub>O<sub>2</sub> (malonaldehyde)",
}
GENERIC_SYSTEMS = {"ALC", "MCH", "MXH", "YRH"}
CHARGED_SUFFIXES = {"p": "+", "m": "−"}


def initial_capital(text: str) -> str:
    """Capitalize a sentence without lowercasing scientific acronyms."""

    return text[:1].upper()+text[1:]


def chemical_composition(system_name: str) -> str:
    """Render a system identifier as a compact HTML chemical composition."""

    if system_name in SPECIAL_COMPOSITIONS:
        return SPECIAL_COMPOSITIONS[system_name]
    if system_name in GENERIC_SYSTEMS:
        return system_name
    charge = ""
    formula = system_name
    if formula[-1:] in CHARGED_SUFFIXES:
        charge = "<sup>{}</sup>".format(CHARGED_SUFFIXES[formula[-1]])
        formula = formula[:-1]
    tokens = re.findall(r"[A-Z][a-z]?|\d+|[mn]", formula)
    if "".join(tokens) != formula:
        return system_name+charge
    rendered = "".join(
        "<sub>{}</sub>".format(token)
        if token.isdigit() or token in {"m", "n"}
        else token
        for token in tokens
    )
    return rendered+charge


HALIDE_WATER_MODELS = {ion + "H2Om_MBnrg" for ion in ("F", "Cl", "Br", "I")}


ALKALI_WATER_MODELS = {ion + "H2Op_MBnrg" for ion in ("Li", "Na", "K", "Rb", "Cs")}


ALKALI_DIHYDRATES = {ion + "H4O2p_MBnrg" for ion in ("Li", "Na", "K", "Rb", "Cs")}


HALIDE_DIHYDRATES = {ion + "H4O2m_MBnrg" for ion in ("F", "Cl", "Br", "I")}


NEUTRAL_DIMERS = {
    "CH2O3_MBnrg": "CO₂ and water",
    "C2O4_MBnrg": "two CO₂ molecules",
    "CH6O_MBnrg": "methane and water",
    "C2H8_MBnrg": "two methane molecules",
    "H6N2_MBnrg": "two ammonia molecules",
}


def surface_description(source: SurfaceSource) -> str:
    """Return a concise description for one callable PES or DPEM entry."""

    if source.surface_name in HALIDE_DIHYDRATES:
        return "Binding of two flexible waters to a halide anion with an explicit three-body fit (MB-nrg)"
    if source.surface_name in ALKALI_DIHYDRATES:
        return "Binding of two flexible waters to an alkali-metal cation with an explicit three-body fit (MB-nrg)"
    if source.surface_name in NEUTRAL_DIMERS:
        return "Gas-phase binding of " + NEUTRAL_DIMERS[source.surface_name] + " with flexible monomers (MB-nrg)"
    if source.surface_name in ALKALI_WATER_MODELS:
        return "Gas-phase binding of an alkali-metal cation to flexible water (MB-nrg)"
    if source.surface_name in HALIDE_WATER_MODELS:
        return "Gas-phase binding and dissociation of a halide ion and flexible water (MB-nrg)"
    if source.surface_name == "AHB_QML_Confined":
        return "Linear proton transfer with exponential confinement of the donor–acceptor distance (QML option 2)"
    if source.surface_name in ("H2SiN_RCCSDT_AV5Z_2011", "H2NSi_RCCSDT_AV5Z_2011"):
        return "Local vibrations around the planar minimum, RCCSD(T)/aug-cc-pV5Z"
    if source.surface_name == "H2SiN_RCCSDT_F12b_2011":
        return "Local vibrations around the planar minimum, RCCSD(T)-F12b/cc-pVTZ-F12"
    if source.surface_name == "AHB_MGB_2006":
        return "Proton transfer along a symmetric linear hydrogen bond with variable donor–acceptor distance"
    if source.surface_name == "ClH2p_B3LYP_V2_2023":
        return "Bending and stretching vibrations of chloronium near equilibrium, B3LYP/cc-pVTZ version 2"
    if source.surface_name == "BeFH_LEPS_SCGZ_1978":
        return "Collinear Be + HF ⇌ BeF + H exchange, Table IV LEPS comparison model"
    if source.surface_name == "H4O2_TIP3P_FB_2014":
        return "Three-site rigid water dimer with ForceBalance parameters (TIP3P-FB)"
    if source.surface_name == "H4O2_TIP5P_2000":
        return "Rigid water dimer with two out-of-plane lone-pair charge sites per monomer (TIP5P)"
    if source.surface_name == "ABCD_LEPS_JMJ_1998":
        return "A + BC ⇌ AB + C coupled to a harmonic oscillator, published LEPS Model II"
    if source.surface_name == "H4O2_TIP4P_Original_1983":
        return "Isolated rigid water dimer interaction with the TIP4P Original model"
    if source.surface_name == "H4O2_TIP4P_2005":
        return "Isolated rigid water dimer interaction with the TIP4P 2005 model"
    if source.surface_name == "H4O2_TIP4P_Ew_2004":
        return "Interaction of two rigid water molecules with off-oxygen charges (TIP4P-Ew)"
    if source.surface_name == "H4O2_TIP4P_FB_2014":
        return "Rigid water dimer interaction with ForceBalance parameters (TIP4P-FB)"
    if source.surface_name == "ABCD_LEPS_IPI_M2":
        return "A + BC ⇌ AB + C with a fourth site coupled along the x axis (i-PI Model II)"
    if source.surface_name == "H2O_QML_TIPS_2022":
        return "Harmonic OH stretches and HOH bend of an isolated water monomer (QuantumModelLib)"
    if source.surface_name == "ABC_LEPS_JMJ_1998":
        return "A + BC ⇌ AB + C, published LEPS Model I with asymmetric channels"
    if source.surface_name == "H4O2_SPC_1981":
        return "SPC rigid water dimer interaction with three charge sites per monomer"
    if source.surface_name == "ABC_LEPS_IPI_M1":
        return "A + BC ⇌ AB + C on the LEPS model I surface"
    if source.surface_name == "H2O_qTIP4PF_2009":
        return "q-TIP4P/F water monomer with anharmonic OH stretches and a harmonic bend"
    if source.surface_name == "HOO_Xie_Guo_Ground_2007":
        return "H + O₂ ⇌ O + OH on the ground-state HO₂ spline surface"
    if source.surface_name == "HOBr_3App_PIP":
        return "O(³P) + HBr → OH + Br on the triplet A″ RKHS surface"
    if source.surface_name == "H2OBr_PIP":
        return "OH + HBr → H₂O + Br hydrogen abstraction"
    if source.surface_name == "LiH2_Yuan_2015":
        return "H + LiH → Li + H₂ on the neutral doublet surface"
    if source.surface_name == "H2S_Yuan_2015":
        return "S(¹D) + H₂ → SH + H on the singlet surface"
    if source.surface_name == "ArH2p_Konings_GPR":
        return "Hydrogen exchange and ArH⁺ formation on the Konings Gaussian process fit"
    if source.surface_name.startswith("NH3_ANT_NOC_"):
        return "Ammonia photodissociation without empirical dissociation shifts"
    if source.system_name == "HX2":
        return "Two-state ANT dynamics benchmark (placeholder X atoms)"
    if source.surface_name == "H2O_POKAZATEL_2018":
        return "Spectroscopic water potential (original 2018 evaluator unavailable)"
    family = "analytic"
    for pattern, description in MODEL_FAMILIES:
        if pattern.search(source.surface_name):
            family = description
            break
    representation = (
        "diabatic representation"
        if source.entry_point == "dpem"
        else "potential"
    )
    return "{} {}".format(initial_capital(family), representation)


# Shared physical applications for families of fits to the same system.
SYSTEM_APPLICATIONS = {
    "H3": "Hydrogen atom exchange, H + H₂ → H₂ + H",
    "FH2": "Hydrogen abstraction, F + H₂ → HF + H",
    "ClH2": "Hydrogen abstraction, Cl + H₂ ⇌ HCl + H",
    "BrH2": "Hydrogen abstraction, Br + H₂ ⇌ HBr + H",
    "Aln": "Binding and structural energetics of aluminum clusters",
    "CH5": "Hydrogen abstraction, H + CH₄ ⇌ H₂ + CH₃",
    "CH2BrCl": "Photodissociation through C–Br and C–Cl bond cleavage",
    "H5O2p": "Proton sharing in the protonated water dimer",
    "PSB3": "Photoisomerization of a protonated Schiff base",
    "malonaldehyde": "Intramolecular proton transfer",
}
PROCESS_TERMS = re.compile(
    r"abstraction|dissociat|isomeri[sz]|fragmentation|exchange|transfer|"
    r"scattering|collision|adsorption|inversion|tunneling|spectroscop|"
    r"rearrangement|reaction|interconversion", re.I
)


@lru_cache(maxsize=None)
def detailed_entries(system_module):
    """Index exact surface identifiers from the system's numbered documentation."""
    entries = {}
    text = system_module.read_text().partition("def intro_detail(")[2]
    for block in re.split(r"(?m)^ *\d+\. *", text)[1:]:
        block = re.split(r'(?m)^ *={3,}|"""', block, maxsplit=1)[0]
        name, _, body = block.partition(":")
        if name.strip().isidentifier():
            entries[name.strip()] = body
    return entries


def scientific_details(source):
    """Read surface-specific applications and references from the shipped records."""
    entry = detailed_entries(source.path.parent / "__init__.py").get(source.surface_name, "")
    with source.path.open(errors="replace") as stream:
        header = []
        for line in stream:
            if line.strip() and not line.lstrip().startswith("!"):
                break
            header.append(line.strip().lstrip("!").strip())
    reference = re.search(r"(?im)^ *ref(?:erences?)? *: *(.*(?:\n[ \t]+[^\n]+)*)", entry)
    if reference:
        citation = " ".join(reference[1].split())
    else:
        citation = next((line.split(":", 1)[1].strip() for line in header
                         if re.match(r"references?\s*:", line, re.I)), "")
    process = SYSTEM_APPLICATIONS.get(source.system_name)
    if not process:
        for line in header:
            if re.match(r"(?:notes?|common name|reaction|@brief)\b", line, re.I) and PROCESS_TERMS.search(line):
                process = re.sub(r"^(?:notes?|common name|reaction)\s*:\s*|^@brief\s+", "", line, flags=re.I)
                break
    return process, citation


def surface_year(surface_name: str):
    """Return the newest four-digit year encoded in a surface name."""

    years = tuple(
        int(match.group(0))
        for match in re.finditer(r"(?<!\d)(?:19|20)\d{2}(?!\d)", surface_name)
    )
    return max(years) if years else None


def surface_sort_key(source: SurfaceSource):
    """Sort dated surfaces newest-first, then use a stable name fallback."""

    year = surface_year(source.surface_name)
    return (year is None, -(year or 0), source.surface_name.casefold())


def catalog_sources():
    """Return the callable catalog and its matching numerical records."""

    sources = tuple(
        source for source in discover_surface_sources() if source.is_surface
    )
    records = json.loads(FIXTURE.read_text())["surfaces"]
    keys = {
        "{}/{}".format(source.system_name, source.surface_name)
        for source in sources
    }
    if keys != set(records):
        raise ValueError("README catalog and numerical fixture differ")
    return sources, records


def generated_system_catalog() -> str:
    """Render a compact, grouped index of the supported compositions."""

    sources, _ = catalog_sources()
    surface_counts = defaultdict(int)
    for source in sources:
        surface_counts[source.system_name] += 1
    compositions = {
        system_name: chemical_composition(system_name)
        for system_name in surface_counts
    }
    plain_compositions = {
        system_name: re.sub(r"<[^>]+>", "", composition).lstrip("(")
        for system_name, composition in compositions.items()
    }
    system_names = sorted(
        surface_counts,
        key=lambda system_name: (
            plain_compositions[system_name].casefold(),
            system_name.casefold(),
        ),
    )
    lines = [
        "**{} supported systems · {} callable surfaces.** Each row shows a "
        "system composition and its surface count; exact Python "
        "keys and surface names are listed in the detailed catalog below.".format(
            len(system_names), len(sources)
        ),
    ]
    assigned_systems = []
    for label, initials in SYSTEM_INDEX_GROUPS:
        grouped_systems = [
            system_name
            for system_name in system_names
            if plain_compositions[system_name][:1].upper() in initials
        ]
        assigned_systems.extend(grouped_systems)
        lines.extend((
            "",
            "<details>",
            "<summary><strong>{}</strong> — {} systems</summary>".format(
                label, len(grouped_systems)
            ),
            "",
            "<table>",
            "<thead>",
            "<tr><th>System composition</th><th>Surfaces</th></tr>",
            "</thead>",
            "<tbody>",
        ))
        for system_name in grouped_systems:
            lines.append(
                '<tr><td>{}</td><td align="center">{}</td></tr>'.format(
                    compositions[system_name], surface_counts[system_name]
                )
            )
        lines.extend(("</tbody>", "</table>", "", "</details>"))
    if (
        len(assigned_systems) != len(system_names)
        or set(assigned_systems) != set(system_names)
    ):
        raise ValueError("system index groups do not cover each system exactly once")
    return "\n".join(lines)


def surface_name_label(name: str) -> str:
    """Wrap long identifiers at component boundaries in GitHub's HTML renderer."""
    lines = [""]
    for part in re.findall(r"[^_]+_*|_+", name):
        if lines[-1] and len(lines[-1]) + len(part) > 22:
            lines.append("")
        lines[-1] += part
    return "<br>".join(escape(line) for line in lines)


def generated_catalog() -> str:
    """Render the grouped detailed surface table."""

    sources, _ = catalog_sources()
    metadata = {record.key: record for record in surface_catalog()}
    systems = defaultdict(list)
    for source in sources:
        systems[source.system_name].append(source)
    lines = [
        "The catalog exposes **{} callable surfaces**. Within each system, "
        "surface names containing a four-digit year are listed newest to "
        "oldest, followed by undated entries. Select a surface name to open "
        "its Fortran evaluator. The outputs column lists the capabilities "
        "advertised by the provider. Select a description with a disclosure arrow to see its citation. NAC denotes nonadiabatic coupling.".format(len(sources)),
        "",
        "<table>",
        "<thead>",
        "<tr><th>System</th><th>Surface name</th>"
        "<th>Description and application</th><th>States</th><th>Outputs</th></tr>",
        "</thead>",
        "<tbody>",
    ]
    for system_name in sorted(systems, key=str.casefold):
        system_sources = sorted(
            systems[system_name], key=surface_sort_key
        )
        for source_index, source in enumerate(system_sources):
            key = "{}/{}".format(source.system_name, source.surface_name)
            cells = []
            if source_index == 0:
                cells.append(
                    '<td rowspan="{}" valign="top"><strong>{}</strong></td>'.format(
                        len(system_sources), chemical_composition(system_name)
                    )
                )
            record = metadata[key]
            path = source.path.relative_to(REPOSITORY_ROOT).as_posix()
            cells.append(f'<td><a href="{path}"><code>{surface_name_label(source.surface_name)}</code></a></td>')
            application, citation = scientific_details(source)
            description = surface_description(source)
            if application and source.surface_name not in (
                "H2OBr_PIP", "ABC_LEPS_JMJ_1998", "ABCD_LEPS_JMJ_1998", "ABCD_LEPS_IPI_M2",
                "AHB_MGB_2006", "AHB_QML_Confined",
            ):
                description += "<br>" + escape(application)
            if citation:
                # Long DOI strings and URLs can otherwise widen the whole table on expansion.
                reference = " ".join(
                    "<br>".join(escape(word[i:i+24]) for i in range(0, len(word), 24))
                    for word in citation.split()
                )
                description = f"<details><summary>{description}</summary>{reference}</details>"
            cells.append(f"<td>{description}</td>")
            cells.append(
                '<td align="center">{}</td>'.format(record.state_count)
            )
            matrix = record.entry_point == "dpem"
            outputs = ["Diabatic matrix" if matrix else "Energy"]
            if record.analytic_gradient:
                outputs.append("matrix gradient" if matrix else "energy gradient")
            if record.surface_name in (ALKALI_DIHYDRATES | HALIDE_DIHYDRATES) or record.surface_name in NEUTRAL_DIMERS or record.system_name in ("HO2N2", "H3O3") or record.surface_name in (
                "H2OBr_PIP", "NO2_DiNT", "HOO_DiNT", "HeHO2_DiNT_LS",
                "HeHO2_DiNT_LS2", "HC2O4m_PhysNet_CCSDT_2025",
            ):
                outputs.append("numerical gradient")
            if record.surface_name in (HALIDE_WATER_MODELS | ALKALI_WATER_MODELS) or record.surface_name in ("HeHO2_DiNT_Exp6", "ArHO2_DiNT_Exp6", "WaterCluster_qAQUA_2022", "ArNO2_DiNT", "ArNO2_DiNT_B", "ArNO2_DiNT_C"):
                outputs.append("mixed analytic/numerical gradient")
            if record.nonadiabatic_coupling:
                outputs.append("NAC")
            cells.append("<td>{}</td>".format(", ".join(outputs)))
            lines.append("<tr>{}</tr>".format("".join(cells)))
    lines.extend(("</tbody>", "</table>"))
    return "\n".join(lines)


def section_bounds(text: str, heading: str):
    """Return the half-open bounds of a top-level README section."""

    start = text.index(heading)
    next_heading = text.find("\n## ", start+len(heading))
    return start, len(text) if next_heading < 0 else next_heading+1


def generated_system_section() -> str:
    """Return the complete compact supported-systems section."""

    return "\n".join(
        (
            SYSTEM_HEADING,
            "",
            "This compact index shows the chemical systems available in the "
            "library. The complete surface-level catalog appears at the end "
            "of this README.",
            "",
            SYSTEM_START_MARKER,
            "",
            generated_system_catalog(),
            "",
            SYSTEM_END_MARKER,
        )
    )


def generated_detail_section() -> str:
    """Return the complete detailed surface-catalog section."""

    return "\n".join(
        (
            DETAIL_HEADING,
            "",
            "This table groups every callable PES and DPEM entry by chemical "
            "composition. Each row gives the exact surface name used by the "
            "Python and standalone-export interfaces.",
            "",
            DETAIL_START_MARKER,
            "",
            generated_catalog(),
            "",
            DETAIL_END_MARKER,
        )
    )


def updated_readme(original: str) -> str:
    """Return README text with both generated catalog sections normalized."""

    text = original
    if SYSTEM_HEADING in text:
        start, end = section_bounds(text, SYSTEM_HEADING)
    elif LEGACY_HEADING in text:
        start, end = section_bounds(text, LEGACY_HEADING)
    else:
        raise ValueError("README must contain a supported-systems section")
    text = text[:start]+generated_system_section()+"\n\n"+text[end:]
    if DETAIL_HEADING in text:
        start, end = section_bounds(text, DETAIL_HEADING)
        text = text[:start]+text[end:]
    return text.rstrip()+"\n\n"+generated_detail_section()+"\n"


def main() -> int:
    """Write or verify the README system and PES catalogs."""

    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    arguments = parser.parse_args()
    original = README.read_text()
    updated = updated_readme(original)
    if arguments.check:
        if original != updated:
            print("outdated: README.md system or PES catalog")
            return 1
    else:
        README.write_text(updated)
        print("README catalog surfaces: {}".format(
            len(json.loads(FIXTURE.read_text())["surfaces"])
        ))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
