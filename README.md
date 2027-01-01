# Single-wave inverse obstacle scattering

[中文导读](README.zh-CN.md) · [Problem statement](experiments/danus/single-wave-uniqueness/PROBLEM.md) · [Proof guide](docs/proof-guide.md) · [Manuscripts](docs/papers.md) · [Research log](docs/history.md) · [Verification and recovery](docs/verification.md)

## Preprints by Yuhao Jiang

**Independent Researcher** · 1 January 2027 · [Release v1.0](https://github.com/JYuhao88/inverse-scattering/releases/tag/v1.0) · [BibTeX](papers/citations.bib)

| Manuscript | Files | Main result |
| --- | --- | --- |
| **[Exceptional directions for a single incident wave with a variable sound-soft competitor](papers/exceptional-directions/paper.pdf)** | [TeX](papers/exceptional-directions/main.tex) · 10 pp. | For a fixed reference obstacle and wavenumber, the exceptional incident directions have Hausdorff dimension at most one. The competitor may vary with the direction. |
| **[A support obstruction for modulated Helmholtz sources](papers/modulated-helmholtz/paper.pdf)** | [TeX](papers/modulated-helmholtz/main.tex) · 4 pp. | A support obstruction for modulated volume sources in dimensions two and higher, with a uniform residual bound for real modulations in a compact annulus. |

[Reading guide](papers/README.md) · [Lean and Arb checks](companions/directions-and-sources/README.md) · [Checksums](papers/SHA256SUMS)

Both are AI-assisted preprints awaiting independent peer review. The first permits exceptional directions. The second concerns volume sources. The question below remains open.

## The problem and research archive

**Research snapshot through round 1541 · 24 December 2026**

Can one sound-soft obstacle be distinguished from every other by illuminating it with a single plane wave? In three dimensions, fix any positive wavenumber $`k`$ and unit direction $`d`$. The measurement is the **complex far-field pattern in every observation direction**. The obstacles are bounded, connected, smooth domains with connected exteriors.

```math
\begin{gathered}
a_{D_1}(\omega;d,k)=a_{D_2}(\omega;d,k)\quad\text{for all }\omega\in S^2\\[2pt]
\quad\Longrightarrow\quad D_1=D_2\;?
\end{gathered}
```

The connected case remains open. The AI-assisted manuscripts await independent review. Lean verifies selected steps.

[Latest registered round](notes/reassessment-149/decision-1541.md) · [Research map](RESEARCH_MAP.md) · [Key results](KEY_RESULTS.md) · [Open gaps](OPEN_GAPS.md)

## Results directory

[**44 results by topic with equations (中文)**](docs/results/README.md) · [**Rounds 1–1541**](docs/results/rounds.md) · [**Corrections and withdrawals**](docs/results/corrections.md)

| Topic | What to check |
| --- | --- |
| [A · Sufficient conditions](docs/results/README.md#a) | Convexity, rotational symmetry, high frequencies, density on bounded bands, capacity and overlap |
| [B · Fixed pairs](docs/results/README.md#b) | The unbounded common exterior, hidden fluid pockets, Dirichlet multiplicity and full Cauchy data |
| [C · Counterexamples with modified hypotheses](docs/results/README.md#c) | Which constructions change the illumination, connectedness or measurement |
| [D · Removing auxiliary waves](docs/results/README.md#d) | Small pressure, compactness, oscillating walls and loss of regularity |
| [E · Zero sets and pressure stability](docs/results/README.md#e) | Critical zeros, low-exponent countermodels and explicit separation from every shell mode |
| [Danus statements and reviews](docs/results/danus.md) | 1,583 early graph entries, 122 returned attempts and 1,405 later proposals, including revisions and retries |

### Latest candidate results

Newtonian capacity is normalized by $`\mathrm{cap}(\overline B_R)=R`$. These arguments use computer-assisted estimates and still need independent mathematical review.

- [1539](notes/reassessment-149/pair-1539.md) compares a single body satisfying $`k\mathrm{cap}(\overline I)\le41/50`$ with an arbitrary admissible competitor.
- [1540](notes/reassessment-149/pair-1540.md) gives an explicit pressure gap from the full shell eigenspace for strictly nested pairs under the same inner-body hypothesis.
- [1541](notes/reassessment-149/overlap-1541.md) covers non-containing pairs if $`k`$ times the capacity of the closed intersection together with the closure of all hidden fluid pockets is at most $`2/3`$. With no pockets the threshold is $`89/100`$.

## A common reflector and the connected case

The [two-component proof drafts](docs/two-components.md) propose identical complex far fields for two different pairs of solid tori under one prescribed plane wave. Each exterior is connected, but the two solid components remain separated. Start with the [construction](notes/reassessment-149/screen-1006.md), the [minimum component count for those data](notes/reassessment-149/gap-1036.md) and the [internal audit](notes/reassessment-149/restart-1068.md).

## Where to start

| Question | Reading | Scope |
| --- | --- | --- |
| What does convexity buy? | [Convex manuscript](output/pdf/convex-single-wave.pdf) · [Proof dependencies](docs/proof-guide.md) | Both candidates are smooth and convex. The draft allows flat patches, arbitrary size and a prescribed incident wave. |
| Can a single pattern reveal symmetry? | [Oblique incidence](notes/reassessment-149/mixed-673.md) · [Angular growth](output/pdf/angular-growth.pdf) | The oblique comparison assumes one body of revolution and incidence not parallel to its axis. Axial tests have separate hypotheses. |
| How far do the estimates extend? | [Two radial walls](notes/reassessment-149/radial-777.md) · [Inward response](output/pdf/inward-response.pdf) | Check slope, separation and perturbation hypotheses before applying a bound. |
| How much overlap is needed? | [Fixed pair](notes/reassessment-149/fold-1494.md) · [Review and calculations](notes/reassessment-149/decision-1494.md) | A computer-assisted argument uses a bound on the intersection together with all bounded components of the common exterior. |
| What remains open? | [Strategy review](notes/reassessment-149/strategy-1502.md) · [Current status](CURRENT_STATE.md) | A full argument must handle the prescribed complex phase and physical normal derivatives, including a possible isolated coincidence. |

## Navigate the repository

- [Manuscript catalog](docs/papers.md) lists the new Markdown manuscripts and pairs each of the 26 archived PDFs with a TeX entry point. Many are successive drafts of the same study.
- [Research history](docs/history.md) links the round indexes, dated handoffs, [literature map](notes/reassessment-149/literature/README.md) and [alternative models](notes/reassessment-149/models.md).
- [Lean modules](InverseScattering/) and [validation receipts](experiments/devcloud/README.md) distinguish algebraic checks from the remaining analytic arguments.
- [Recovery instructions](docs/verification.md) cover the [round 1538 manifest](docs/snapshot-20261224.sha256), the [round 1541 update](docs/delta-r1541.sha256), the original [working tree](https://github.com/JYuhao88/inverse-scattering/tree/snapshot-r821), [checkpoint archive](https://github.com/JYuhao88/inverse-scattering/tree/archive/checkpoints) and [Archon history](https://github.com/JYuhao88/inverse-scattering/tree/archive/archon-shell).

This public snapshot is independent of the live research workspace. The [original round 88 overview](https://github.com/JYuhao88/inverse-scattering/blob/snapshot-r821/README.md) is preserved verbatim in the tag.
