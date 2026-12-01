# Archon handoff for Danus e377db8f0205219e

## Where to run follow-up work

Run Archon’s Lean compilation, heavy elaboration, cache preparation and numerical certificates on DevCloud `orbenchtest`. The existing Mac orchestration can continue to plan, edit, submit and review. For each proof worktree, use the repository launcher with `--source /absolute/proof/worktree` and the requested Lake arguments. For example, from the main repository:

    python3 experiments/run_remote.py --source /tmp/scattering-archon-shell-lean lake build InverseScattering.NativeWeakShellActualInner

A full Archon phase may also run on DevCloud when its harness is configured there. Keep each source snapshot under `~/research-compute/inverse-scattering/runs/<run-id>/src`, with build logs and exit status in its sibling `logs` directory. Keep Archon checkpoints with the corresponding run and retrieve the proof source and bounded evidence for review. If a remote compile fails, diagnose it in the existing remote run. The Mac remains available for edits and scheduling.

The handoff concerns the reverse implication in the weak interface fact. A shell Dirichlet energy mode is matched to the actual outer flux on every compact smooth test in the inner exterior. The two zero extensions should then yield a Dirichlet Helmholtz field for the inner obstacle, with the outer far field. The paper statement permits boundary contact.

Archon v0.3.3 was installed in an isolated Python 3.12 virtual environment from upstream revision `3fe2618870808d8c20912ab8b5aff80af275a1de`. The detached Lean worktree starts at `af82587`, uses the repository's pinned Lean 4.35.0 and mathlib, and has a separate Lake cache. The native semantic initialization used the documented headless Codex harness and wrote the precise single-module handoff objective. Baseline Lake build, dependency axioms, and Lean LSP checks are recorded in `init.log` and the full runtime directory.

The first native loop selected whole-stage serial proving. This runner always injects the stage default `formalize`, so it ignored the selected per-file `mathlib-build` mode and asked for a blueprint chapter. The prover stopped at that mismatch. See `first-prover-result.md`. Resume from the same plan and use the normal per-file runner with a concurrency cap of one.

```bash
cd "$HOME/research-compute/inverse-scattering/runs/<run-id>/src"
archon loop . --safe --stage autoformalize --from prover --parallel \
  --max-parallel 1 --max-objectives 1 --max-iterations 1 \
  --no-dashboard --no-finalize --no-review
```

The retry runner's dispatch record confirms the `mathlib-build` mode. See `retry-dispatch.json`.

## Native result and integration

The corrected native run wrote `InverseScattering/WeakShellGluing.lean`. Its main declaration `InverseScattering.WeakShellGluing.conditional_converse` takes the zero-inclusive shell energy core, the physical outer Green and normal-flux data, the weak-gradient identity of the outer zero extension, and the matching identity on actual Mathlib compact tests. It constructs the glued value and gradient, proves the weak gradient identity and the vanishing Helmholtz distribution, and carries the physical outer far field. The source also proves the conversion between bilinear and conjugated-test conventions.

Revision `270e011` saves the native module and `InverseScattering/NativeWeakShellActualInner.lean`. The integration theorem `actualInnerFarField_eq_of_nativeWeakShellInterface` consumes the native distributional result, derives zero Dirichlet trace and pointwise tail agreement from the supplied continuous classical representative, and compares it to the supplied physical inner solution under direct Dirichlet uniqueness. Its conclusion is equality of the independently supplied amplitudes. The walls may touch. Surface measure and exterior Green data, the zero-extension gradient of the physical outer field, weak boundary regularity, and direct exterior uniqueness remain explicit analytic inputs. The combined target built with 3,190 jobs and the independent audit found only standard axioms across all 44 native and integration declarations.

## Independently checked companion modules

- `039602d` proves isometric zero extension for the actual restricted L² classes, preserves compact-test graph closure on arbitrary measurable shells, and verifies the distributional first derivative identity for the resulting whole-space graph.
- `47be23c` proves compact-test energy cancellation in the inner exterior and preservation of the physical outer far field under `inner ⊆ outer`. Its exterior Green interface identity for the actual outer field, and its identification of the exterior gradient after zero extension, are analytical inputs.
- `daee56f` derives a physical sound-soft plane-wave solution if the weakly glued field has a continuous representative satisfying the classical interior equation. This checks the boundary value even at contact and upgrades almost-everywhere agreement in the far exterior to pointwise agreement by continuity. Existence of the representative from the weak PDE is still an analytical input.
- `7a69468` provides `actualInnerFarField_eq_of_contactShell_interface`. It starts with separately supplied actual outer and inner physical field records and ends with equality of those two amplitudes. The explicit caller-supplied steps are the physical exterior Green identity, existence of a continuous classical representative from the glued compact-test equation and shell closure, and direct outgoing Dirichlet uniqueness in the inner exterior. Amplitude uniqueness on a radial tail is proved in Lean.

The existing classical theorem `soundSoftPlaneWaveField_piecewise_of_shellNormalMatch` already constructs the physical result under strict separation `closure inner ⊆ outer`, pointwise actual Cauchy traces, and C² ambient representatives at the outer wall. The new compact-test proof uses `inner ⊆ outer` and does not derive the weak-to-classical analytic upgrade. Identification with a separately specified physical inner solution uses exterior Dirichlet uniqueness.

Targeted builds and axiom checks for the four companion commits were run independently of the native loop. The audited declarations depend only on `propext`, `Classical.choice`, and `Quot.sound`.

In the main research checkout, the native source and bridge were integrated at `60a15d7`. The umbrella Lake build completed all 4,011 jobs. Native Danus handoff `ba58bed5014d43e1` records the analytic assumptions returned to the discovery workflow.
