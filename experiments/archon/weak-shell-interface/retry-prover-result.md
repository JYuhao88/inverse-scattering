# InverseScattering/WeakShellGluing.lean

## Session summary
- Built a conditional distributional converse for the actual indicator sum, with proved integral cancellation and retained scattered far field.
- Reused the committed graph zero-extension infrastructure; did not reprove its closure argument.
- Proved continuity of the outer value zero extension, eliminating its local-integrability assumption.
- No blueprint exists for this project by directive. No other Lean file or Archon planning file was edited.

## Summary
- Added 52 axiom-clean source declarations: 43 public declarations and 9 private helpers. Names and final line numbers appear below.
- Four unresolved analytic bridge families: calibrated surface measure/outer Green realization; outer weak zero-trace derivative extension; inner boundary trace and weak-to-classical regularity; direct outgoing exterior Dirichlet uniqueness.
- Sorry count: 0 (assigned file absent) → 0. No admit, custom axiom, or unproved declaration remains.
- Checked endpoint: **conditional distributional converse**, not unconditional physical inner-solution identification.
- The theorem uses only contact-compatible nesting. Its Core includes zero, proved by `core_zero`.

## Verification
- `lake build InverseScattering.WeakShellGluing`: exit 0, “Build completed successfully (3187 jobs).”
- Final direct compilation and axiom transcript are appended below.
- Lean MCP search/diagnostic tools were not exposed. Scouting used pinned Mathlib source via rg and local Lean compilation.
- The distribution dependency initially lacked an olean; `lake build Mathlib.Analysis.Distribution.Distribution` succeeded (2892 jobs).
- Imported `all` for the two read-only graph modules solely to unfold non-exposed definitions in proofs. Ordinary public imports retain their public APIs.
- No matching DEEPSEEK/MOONSHOT/OPENROUTER/OPENAI/GEMINI environment variable was available; the informal agent was not called. Only variable names were checked.
- No initial target existed, hence no file-specific USER comment to apply.

## Needs blueprint entry
Blueprint creation is explicitly disabled. If enabled later, all following names need individual entries. Every name is prefixed by `InverseScattering.WeakShellGluing.` and lives in `InverseScattering/WeakShellGluing.lean`.

| Declaration | Line | Proof dependencies / defining data |
| --- | ---: | --- |
| `coordDeriv` | 25 | `fderiv` and `EuclideanSpace.basisFun`. |
| `density` | 29 | `coordDeriv`, the finite coordinate sum, and complex conjugation. |
| `residual` | 34 | `density` and the volume set integral. |
