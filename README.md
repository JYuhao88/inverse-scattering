# Single-wave inverse obstacle scattering

[中文导读](README.zh-CN.md) · [Problem statement](experiments/danus/single-wave-uniqueness/PROBLEM.md) · [Proof guide](docs/proof-guide.md) · [Manuscripts](docs/papers.md) · [Research log](docs/history.md) · [Verification and recovery](docs/verification.md)

**Open problem · Research snapshot at round 821 · 18 December 2026**

Can one sound-soft obstacle be distinguished from every other by illuminating it with a single plane wave? In three dimensions, fix any positive wavenumber $k$ and unit direction $d$. The measurement is the **complex far-field pattern in every observation direction**. The obstacles are bounded, connected, smooth domains with connected exteriors.

$$
a_{D_1}(\omega;d,k)=a_{D_2}(\omega;d,k)\quad\text{for all }\omega\in S^2
\quad\Longrightarrow\quad D_1=D_2\;?
$$

The general implication remains unresolved. No exact physical counterexample is recorded. The manuscripts contain AI-assisted written arguments awaiting independent review. The Lean files verify selected steps.

## Where to start

| Question | Reading | Scope |
| --- | --- | --- |
| What does convexity buy? | [Convex manuscript](output/pdf/convex-single-wave.pdf) · [Proof dependencies](docs/proof-guide.md) | Both candidates are smooth and convex. The draft allows flat patches, arbitrary size and a prescribed incident wave. |
| Can a single pattern reveal symmetry? | [Oblique incidence](notes/reassessment-149/mixed-673.md) · [Angular growth](output/pdf/angular-growth.pdf) | The oblique comparison assumes one body of revolution and incidence not parallel to its axis. Axial tests have separate hypotheses. |
| How far do the estimates extend? | [Two radial walls](notes/reassessment-149/radial-777.md) · [Inward response](output/pdf/inward-response.pdf) | Check slope, separation and perturbation hypotheses before applying a bound. |
| What remains open? | [Round 820 review](notes/reassessment-149/strategy-820.md) · [Round 821 handoff](CURRENT_STATE.md) | A full argument must handle the prescribed complex phase and physical normal derivatives, including a possible isolated coincidence. |

## Navigate the repository

- [Manuscript catalog](docs/papers.md) pairs each of the 26 saved PDFs with a TeX entry point. Many are successive drafts of the same study.
- [Research history](docs/history.md) links the round indexes, dated handoffs, [literature map](notes/reassessment-149/literature/README.md) and [alternative models](notes/reassessment-149/models.md).
- [Lean modules](InverseScattering/) and [validation receipts](experiments/devcloud/README.md) distinguish algebraic checks from the remaining analytic arguments.
- [Recovery instructions](docs/verification.md) cover the original [working tree](https://github.com/JYuhao88/inverse-scattering/tree/snapshot-r821), [checkpoint archive](https://github.com/JYuhao88/inverse-scattering/tree/archive/checkpoints) and [Archon history](https://github.com/JYuhao88/inverse-scattering/tree/archive/archon-shell).

This is an independent backup. The research workspace may have advanced since the snapshot. The [original round 88 overview](https://github.com/JYuhao88/inverse-scattering/blob/snapshot-r821/README.md) is preserved verbatim in the tag.
