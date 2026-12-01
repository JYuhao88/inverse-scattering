# Persistent native Danus search

The single project `single-wave-uniqueness` uses the full [root question](PROBLEM.md). The native main agent coordinates discovery, writes global strategy guidance and assigns worker tasks. The worker gateway submits proposed facts to the cold verifier. This project has its own fact graph. The separate proposal reviews in the parent directory remain available as earlier evidence.

The deployment is installed at `/Users/felixjjiang/code/dev-local/research/math/danus-single-wave`, checked out at upstream commit `6d92e8d415933ca2ef52fd1a4da73fdfcd418f1c`. The persistent project directory is `/Users/felixjjiang/code/dev-local/research/math/danus-single-wave/runtime/projects/single-wave-uniqueness`. The direct Codex provider uses the existing subscription. Both the execution loop and the verification service use the pinned Danus engine.

## First dispatch

At 2026-12-01 09:55 UTC, the native status command reported three living worker processes in round one. All three round logs identified the direct OpenAI provider and model `gpt-6-astra`. The main agent wrote native strategy record `8edc9c8d0b44d8e7` and the runtime problem statement matched the checked-in file byte for byte. The verifier's loopback health PID matched the deployment pidfile. The main agent has an active Codex Goal and runs in the detached `danus-single-wave-main` screen session.

| Worker | Initial assignment | First-round Codex session |
|---|---|---|
| high | Containment and touching, including the physical Neumann trace at arbitrary multiplicity. | 01a23106-f896-76e3-a9f6-6707a913e67c |
| high2 | Mutually noncontained smooth obstacles and accessible boundary patches. | 01a23106-f94f-7871-a1b7-6b4f13bb301a |
| xhigh | Exact equal-data counterexample or an independent general uniqueness argument. | 01a23106-fa3b-7a51-af86-ee0aff0d0c87 |

## First accepted results

These seven native verifier results were recorded on 2026-12-01. The archive includes exact native fact texts and the verdict fields of their [verification records](first-results/verification.jsonl). Each verdict is a model review of the submitted reasoning. The Lean modules identify separately what has been machine checked.

| Route | Mathematical result |
|---|---|
| Containment | [Exact weak shell condition](first-results/e377db8f0205219e.md) with finite witnesses, including boundary contact. A separate [concentric-sphere calculation](first-results/f4a09696b4476b92.md) obstructs a specified first-order construction based on a real standing wave. |
| Noncontainment | [Accessible transverse curves](first-results/50cd3dbf01d6f453.md) have a constant rational angle on each component. [Accessible tangency](first-results/bc4270826eed634a.md) forces equality for connected smooth domains. The [discrepancy chambers](first-results/c595d892f496fc9c.md) force a nonempty system of separating curves and two independent Dirichlet eigenfunctions in each chamber. |
| Counterexamples | [One finite multipole center](first-results/93144d3ab74708fa.md) cannot generate a smooth physical zero wall with plane-wave incidence. This recovers a subclass of the repository's earlier [finite-source obstruction](../../../notes/finite-point-sources.md). A separate [entire Helmholtz example](first-results/6507637d5ff713ea.md) realizes a closed right-angle nodal crossing with a varying complex phase; the required plane-wave-plus-outgoing condition remains decisive. |

## Review of the confocal-height transfer

The same pinned cold verifier reviewed the [polynomial-height transfer](../../../notes/confocal-polynomial-height-transfer.md) separately from the workers' native fact submissions. Its [verdict](confocal-height-review/verification.json) is `correct` **conditional on four reference inputs** and classical scattering theory. The [exact statement and proof fingerprint](confocal-height-review/input.json) specify the global confocal spectral estimates, one-sided confinement and contact, the reduced common-zero dimension, and the two focal-face properties. The reviewer checked the transfer from these hypotheses, including weighted inversion and the endpoints of the compactness argument. The further [open ball of analytic heights](../../../notes/analytic-confocal-height-neighborhood.md) extends the multiplier argument and received internal mathematical review. Neither result is a full Lean formalization.

## Inspecting this deployment

From `/Users/felixjjiang/code/dev-local/research/math/danus-single-wave`, run `bin/danus status single-wave-uniqueness --json` for current worker rounds and liveness. Project-relative paths `workers/<name>/TASK.md` and `workers/<name>/logs/round_1.log` identify assignments and actual first-round execution. Native strategy records live in `global_memory/master_guidance.jsonl`. A verified mathematical result must have its own fact and verification record. The launch records establish execution.

The resident main agent and verifier currently require this host to remain running. The runtime directory retains the project state on disk across process exits.
