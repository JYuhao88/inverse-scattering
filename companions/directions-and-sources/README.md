# Single-wave scattering · proof companions

This is a self-contained Lean project for two research manuscripts under review. Work in **this directory**. The parent project has its own build. The mathematical statements below identify what to check in each manuscript. Only the named algebraic steps have Lean proofs.

| Manuscript | Module and check | Mathematical boundary |
| --- | --- | --- |
| Exceptional directions for a single incident wave with a variable sound-soft competitor | [MovingDivisor](InverseScattering/MovingDivisor.lean) · [axioms](MovingDivisorAudit.lean) · [Arb example](check_moving_divisor_2466.py) | Identities for complex phases, the sign of the reciprocal-square numerator in a sector, and scalar cancellations used in area and volume estimates. The isolated-zero example tests why one must count only common divisors. |
| A support obstruction for modulated Helmholtz sources | [SpinTest](InverseScattering/SpinTest.lean) · [axioms](SpinTestAudit.lean) | Transfer of skew operators and their symmetrized product under explicit pairing hypotheses. The real scalar tests eliminate the spectral imaginary part and the modulation. |

The analytic arguments on divisors, continuation, Hausdorff dimension, Sobolev spaces, scattering and quantitative stability remain paper proofs. None of these files settles uniqueness at every prescribed wavenumber and direction.

## Reproduction

Use Lean and Mathlib v4.35.0 as pinned in this folder. With elan, Lake, Git and Python available, run the following from this folder.

```sh
lake exe cache get
lake build InverseScattering
lake env lean MovingDivisorAudit.lean
lake env lean SpinTestAudit.lean
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
.venv/bin/python check_moving_divisor_2466.py
```

The two audit files print the dependencies of ten and four declarations respectively. In the reference run each listed only `propext`, `Classical.choice` and `Quot.sound`. Axioms reports describe the formal statements as written, including their hypotheses. They do not establish that a PDE satisfies those hypotheses. For a comparison with the compiler output see [Lean output](lean-check.txt) and [Arb output](arb-check.txt).

The 256-bit Arb script checks nine explicit isolated common zeros, separation of their complex Jacobians from zero, a normalized sector inequality, and four auxiliary cyclic product identities. A ball containing zero is a consistency check. Exact vanishing in the example follows by substitution. The code refuses to run with Python assertions disabled.

## Integrity

Run `sha256sum -c SHA256SUMS` on Linux or `shasum -a 256 -c SHA256SUMS` on macOS. The source manifest excludes itself, build caches and virtual environments.

These research materials were prepared with AI assistance. The two manuscripts are subject to mathematical and author review. This directory contains no submission credentials, internal review conversations or raw remote job records.
