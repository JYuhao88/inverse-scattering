# Two preprints on single-wave scattering

**Yuhao Jiang** · Independent Researcher · 1 January 2027 · [Version 1.0](https://github.com/JYuhao88/inverse-scattering/releases/tag/v1.0)

[Individual citations](citations.bib) · [Verification code](../companions/directions-and-sources/README.md) · [SHA-256 manifest](SHA256SUMS)

These preprints await independent peer review. Each manuscript describes the role of OpenAI Codex in the mathematical work, writing and verification.

## 1. Exceptional directions for a single incident wave with a variable sound-soft competitor

[Paper · 10 pages](exceptional-directions/paper.pdf) · [LaTeX](exceptional-directions/main.tex) · [MovingDivisor](../companions/directions-and-sources/InverseScattering/MovingDivisor.lean)

Fix a positive wavenumber and a smooth, bounded, connected sound-soft obstacle in three dimensions with connected exterior. For which incident directions could **some other** obstacle of that class give the same full complex far field?

Theorem 1.1 bounds the Hausdorff dimension of that set by one. Section 5 allows each competing obstacle to have its own witnessing direction. The exceptional set may depend on the reference obstacle and may be nonempty. The result leaves uniqueness at an arbitrary prescribed direction open.

## 2. A support obstruction for modulated Helmholtz sources

[Paper · 4 pages](modulated-helmholtz/paper.pdf) · [LaTeX](modulated-helmholtz/main.tex) · [SpinTest](../companions/directions-and-sources/InverseScattering/SpinTest.lean)

Can an $H^2$ field vanish almost everywhere outside a bounded measurable set while its Helmholtz image equals a nonconstant exponential on that set and zero elsewhere? For sets of positive measure in dimension at least two, Theorem 1.1 rules this out. Theorem 3.1 bounds the volume residual for real modulations in a compact annulus and bounded wavenumbers, with a fixed enclosing ball.

The Fourier corollary assumes a null boundary and connected exterior. Section 4 explains why surface distributions in the sound-soft obstacle problem prevent direct application of the volume-source argument.

## Reproduce and cite

Each folder contains a self-contained LaTeX file with inline references. To rebuild a manuscript, run `tectonic main.tex` in its folder. The command writes `main.pdf`. The distributed PDF is named `paper.pdf`. PDF bytes may vary with the toolchain and build date.

From the top of the repository or the extracted release bundle, run `shasum -a 256 -c papers/SHA256SUMS`. For Linux, `sha256sum -c papers/SHA256SUMS` also works. Follow the [companion instructions](../companions/directions-and-sources/README.md) for Lean 4 and Arb. Lean checks 14 local declarations. Arb tests selected examples. The main theorems rely on the written proofs.

Use the corresponding entry in [citations.bib](citations.bib) for each paper. The top-level [CITATION.cff](../CITATION.cff) describes the verification code and references both preprints.
