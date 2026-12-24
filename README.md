# Single-wave inverse obstacle scattering

[中文导读](README.zh-CN.md) · [Problem statement](experiments/danus/single-wave-uniqueness/PROBLEM.md) · [Proof guide](docs/proof-guide.md) · [Manuscripts](docs/papers.md) · [Research log](docs/history.md) · [Verification and recovery](docs/verification.md)

**Open problem · Research snapshot through round 1537 · 24 December 2026**

Can one sound-soft obstacle be distinguished from every other by illuminating it with a single plane wave? In three dimensions, fix any positive wavenumber $k$ and unit direction $d$. The measurement is the **complex far-field pattern in every observation direction**. The obstacles are bounded, connected, smooth domains with connected exteriors.

$$
a_{D_1}(\omega;d,k)=a_{D_2}(\omega;d,k)\quad\text{for all }\omega\in S^2
\quad\Longrightarrow\quad D_1=D_2\;?
$$

The connected case remains open. The AI-assisted manuscripts await independent review. Lean verifies selected steps. Drafts beyond the registered round appear in [the snapshot record](docs/verification.md).

[Latest registered round](notes/reassessment-149/decision-1537.md) · [Research map](RESEARCH_MAP.md) · [Key results](KEY_RESULTS.md) · [Open gaps](OPEN_GAPS.md)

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

- [Manuscript catalog](docs/papers.md) lists the new Markdown manuscripts and pairs each of the 26 saved PDFs with a TeX entry point. Many are successive drafts of the same study.
- [Research history](docs/history.md) links the round indexes, dated handoffs, [literature map](notes/reassessment-149/literature/README.md) and [alternative models](notes/reassessment-149/models.md).
- [Lean modules](InverseScattering/) and [validation receipts](experiments/devcloud/README.md) distinguish algebraic checks from the remaining analytic arguments.
- [Recovery instructions](docs/verification.md) cover the [December 24 manifest](docs/snapshot-20261224.sha256), the original [working tree](https://github.com/JYuhao88/inverse-scattering/tree/snapshot-r821), [checkpoint archive](https://github.com/JYuhao88/inverse-scattering/tree/archive/checkpoints) and [Archon history](https://github.com/JYuhao88/inverse-scattering/tree/archive/archon-shell).

This public snapshot is independent of the live research workspace. The [original round 88 overview](https://github.com/JYuhao88/inverse-scattering/blob/snapshot-r821/README.md) is preserved verbatim in the tag.
