# MERIT project identity

MERIT is the independent, self-contained Python and modern Fortran
library of validated potential-energy surfaces and diabatic potential-energy
matrices developed in this repository. MERIT stands for Molecular Energy-Surface Repository, Interface and Toolkit. The previous project name was ChemPESLib.

## Public identity

- **Project name:** MERIT
- **Python distribution and import:** `merit`
- **Command-line programs:** `merit-provider` and
  `merit-socket-client`
- **Fortran module prefix:** `merit_`
- **Native socket identity:** `merit-pes`, protocol version 2
- **MDI engine name:** `MERIT`
- **Repository:** `https://github.com/rmeanapa/merit`

The active source tree provides only those names. It does not install an alias
package, deprecated command, Fortran facade, environment-variable alias, or
wire-protocol alias for the former project namespace.

## Scientific lineage

MERIT is an independently maintained successor to ChemPotPy. The original
authors, paper, Git history, and scientific provenance remain part of the
project record. Historical release notes and the exact title of the ChemPotPy
paper retain the name under which they were published. Users must cite that
paper and the original publication for every selected PES, as described in
`CITATION.cff`.

The identity change does not alter a PES functional form, fit coefficient, or
reference value. Scientific changes remain separate, evidence-backed changes.

## Library boundary

MERIT owns numerical kinds, mathematical and physical constants, unit
conversions, atomic-element data, geometry and coordinate transformations,
linear algebra, interpolation, neural-network and dispersion utilities,
finite differences, request/result/status types, the provider registry,
standalone export, and transport protocols.

Each PES provider owns its published functional form, coefficients, switching
parameters, neural-network weights, validity limits, electronic-state
definition, reference geometry, and scientific citation. Provider data are
immutable and self-contained; evaluation performs no runtime parameter-file
access or mutable first-call initialization.

## Clean-break migration

Applications move to MERIT by applying these direct substitutions:

| Former identifier | MERIT identifier |
|---|---|
| Python distribution/import | `merit` |
| Provider command | `merit-provider` |
| Socket-client command | `merit-socket-client` |
| Fortran module prefix | `merit_` |
| Native socket protocol | `merit-pes`, version 2 |
| MDI engine name | `MERIT` |
| Conda environment | `merit` |
| Build output directory | `merit` |

There is no deprecation window or compatibility shim. Downstream projects,
including POLYRATE adapters, must update their imports, `use` statements,
commands, and protocol handshakes explicitly.

## Validation criteria

The migration is complete only when:

- no tracked path contains the former namespace;
- no Python import, Fortran identifier, CLI, build variable, generated source,
  or transport token uses the former namespace;
- the built wheel contains `merit` and no alias package;
- every Fortran identifier remains within the standard 63-character limit;
- direct and socket-based Python/Fortran interoperability tests pass;
- standalone exports remain dependency-complete;
- all 502 catalog entries retain their checked numerical references; and
- Linux and macOS continuous-integration jobs pass.

Historical paper titles, archived release records, and factual provenance are
the only permitted uses of the former project name.
