# DevCloud validation receipts

These runs completed on `orbenchtest` (`VM-208-8-tencentos`, Linux x86-64) on 2026-12-01. The original snapshots and reports are under `~/research-compute/inverse-scattering/runs/<run-id>/src` and `logs`, respectively. The archived files were checked byte-for-byte by SHA-256 against the remote logs. To verify an archive copy, run `shasum -a 256 -c SHA256SUMS` from this directory.

| Check | Remote run | Outcome |
|---|---|---|
| Robin focal-trace certificate at \(k=6\), \(\alpha=7\) | `20261201-k6-2307` | [Log](20261201-k6-2307/python-k6-robin-alpha7.log) and [exit 0](20261201-k6-2307/python-k6-robin-alpha7.status). The upper matrix has largest eigenvalue below \(-668.248925\). |
| Morawetz shell mass at \(k=6\) | `20261201-k6-2307` | [Log](20261201-k6-2307/python-k6-morawetz-shell-mass.log) and [exit 0](20261201-k6-2307/python-k6-morawetz-shell-mass.status). The physical shell mass exceeds \(25.67424\). |
| Finite Morawetz wall stress at \(k=6\) | `20261201T151110Z-8ec62e2c` | [Log](20261201T151110Z-8ec62e2c/run.log) and [exit 0](20261201T151110Z-8ec62e2c/exit-code). The finite-mode pressure maximum over all core centers is below \(3333.438\). |
| First DevCloud Lean build and focused audit | `20261201-k6-2307` | [Focused build](20261201-k6-2307/lean-targets.log), [axiom audit](20261201-k6-2307/lean-target-axioms.log), and [umbrella build](20261201-k6-2307/lean-full.log). Lake reports successful completion of 2,910 and 4,013 jobs, respectively. |
| Improved `RationalLineWitness` snapshot | `20261201T152033Z-4c446d33` | [Focused build](20261201T152033Z-4c446d33/run.log), [exit 0](20261201T152033Z-4c446d33/exit-code), and [axiom audit](20261201T152033Z-4c446d33/lean-target-axioms.log). The subsequent [umbrella build](20261201T152033Z-4c446d33/lean-full.log) completed all 4,014 jobs with its own [exit 0](20261201T152033Z-4c446d33/lean-full-exit-code). |
| Regular wall projection and four-line handoff | `20261201T152948Z-15e9409f` | [Focused build](20261201T152948Z-15e9409f/run.log), [exit 0](20261201T152948Z-15e9409f/exit-code), and [axiom audit](20261201T152948Z-15e9409f/lean-target-axioms.log). The focused build completed 2,911 jobs. The [umbrella build](20261201T152948Z-15e9409f/lean-full.log) completed 4,016 jobs with [exit 0](20261201T152948Z-15e9409f/lean-full-exit-code). |
| Chamber scattered mass and explicit capacity bounds | `20261201T155148Z-2da210ba` | [Focused build](20261201T155148Z-2da210ba/run.log), [exit 0](20261201T155148Z-2da210ba/exit-code), and [axiom audit](20261201T155148Z-2da210ba/lean-target-axioms.log). The focused build completed 2,213 jobs. The [umbrella build](20261201T155148Z-2da210ba/lean-full.log) completed 4,017 jobs with [exit 0](20261201T155148Z-2da210ba/lean-full-exit-code). |

The Python runs used [Python 3.12.13+, python-flint 0.9.0, NumPy 2.5.5, and SciPy 1.18.1](20261201-k6-2307/python-environment.txt). Lean used release 4.35.0. The four declarations in the [first audit input](20261201-k6-2307/LeanAxiomAudit.lean) and the three `RationalLineWitness` declarations in the [second](20261201T152033Z-4c446d33/RationalLineAudit.lean) each report only `propext`, `Classical.choice`, and `Quot.sound`. The same holds for all four declarations in the [regular wall projection audit input](20261201T152948Z-15e9409f/RegularWallProjectionAudit.lean). The four declarations in the [chamber-mass audit input](20261201T155148Z-2da210ba/ChamberScatteredMassAudit.lean) also report only `propext`, `Classical.choice`, and `Quot.sound`.

Each dispatcher log records its starting revision plus the synchronized working tree. These entry-point hashes were checked against the remote source snapshots and the corresponding checkout files when the receipts were archived.

| Source | SHA-256 |
|---|---|
| [Robin driver](../certify_triaxial_core_k6_robin.py) | `b8719aad64a98f230397081791680f1b30bcf1732e5a6849df10019d46b29f14` |
| [Shell-mass driver](../certify_triaxial_k6_morawetz_mass.py) | `a2ef91e32bb425b1fe041da4fa6eaa8a5d8e0ae888f9367737ca92143e84a23c` |
| [Finite wall-stress driver](../certify_triaxial_k6_wall_stress.py) | `2bb7d50e1b4c4f1d9beb9d1fd47ce7a161753c22d7b78422f8edd5369ef49838` |
| [Rational line witness](../../InverseScattering/RationalLineWitness.lean) | `413f04e8ee938e13c868699d58f2c7b3379df57a2fa445c23b3373dbe7d942fa` |
| [Regular wall projection](../../InverseScattering/RegularWallProjection.lean) | `5784ba7b52093ab674e7e2b964e4f7b64e6eade7bf2f5dd727c2d239ef5b7e2b` |
| [Chamber scattered mass](../../InverseScattering/ChamberScatteredMass.lean) | `37ff9b3dcca11dbab74e55b1579b16d45f1279f94fa65207707dda5882cde50d` |
