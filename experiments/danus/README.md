# Submit a Danus proof proposal

As of 12 December, the isolated verifier receives a private copy of the project's fact Markdown files, project glossary and available global glossary at the paths used by its contract. This allows it to inspect predecessors without sharing a writable graph. Retained runs include the copied graph in the scratch verifier directory. The [bounded audit and direction change](../../notes/audit-20261212/round-one.md) link the receipts for both the reference failures and the repaired reviews.

This experiment uses a separate Python environment and supports the installed `codex -p lb` profile or the direct OpenAI Codex provider. It calls Danus's worker-role `fact_submit` over MCP, with a fresh loopback verifier for each invocation. Danus writes the accepted fact and verification trace into the supplied project.

The interior-pocket reviews cover [the two-phase aperture estimate](signed-runs/pocket-aperture-spectral-splitting/receipt.json), [penetrating material of small capacity](signed-runs/pocket-aperture-inward-material/receipt.json), and [generic splitting of all multiple cavity levels](signed-runs/generic-pocket-splitting-all-bands/receipt.json). The [surface mesh review](signed-runs/pocket-mesh-trace-gap/receipt.json) records the capacity and physical strip estimates, including the case of an entirely free nominal wall. The [triaxial gap calculation](signed-runs/triaxial-pocket-smallest-gap/verification.json) compares the leakage to the smallest actual axis difference, including differences smaller than every power of the displacement. The [aligned cyclic proof](signed-runs/aligned-axis-pocket-gap/corrected-full-cyclic/receipt.json) uses the complex-exponent Hermite–Lindemann theorem. Two earlier reviews in its archive identified the citation gap. The [fixed-center pressure example](signed-runs/airy-pressure-ellipsoid-limits/receipt.json) and [detuning-window model](signed-runs/pocket-nested-detuning-window/verification.json) show limitations of two necessary tests. The [physical branch review](signed-runs/pocket-branch-scattering-support/receipt.json) checks continuation from sealed pockets under an explicit choice of field on each component. The [two-completion review](signed-runs/crossing-completed-patch-spectra/receipt.json) checks the multiple-spectrum condition and the example with two nonquadric patches.

For an exact transverse dipole doublet the [single-reflection review](signed-runs/mirror-even-pocket-gap/receipt.json) checks the all-incidence measured separation when the mirror-invariant eigenspace has dimension at most one. The [two-opening review](signed-runs/two-opening-doublet-trace/receipt.json) checks the required sign cancellation in an aperture at exact tuning, including the proof that each real phase has nonzero total aperture mass.

The current research queue prioritizes the physical normal derivative on nested walls and continuation from the unbounded common exterior on crossing walls. The native reviews cover the [exactly resonant pressure test](signed-runs/asymmetric-round-shell-pressure/receipt.json), its [all-frequency fixed-pair bound](signed-runs/asymmetric-round-shell-all-frequency/receipt.json), [disjoint chamber count and analytic crossing](signed-runs/tenth-annular-incidence-and-inverted-rim/receipt.json), [joint detuning with pockets](signed-runs/discrepancy-joint-detuning/receipt.json), [thin-shell estimate](signed-runs/equatorial-screen-shell-gap/receipt.json), [pocket topology](signed-runs/half-turn-pocket-cohomology/receipt.json) and [transverse example](signed-runs/transverse-half-turn-pocket-example/receipt.json). The near-ball reviews cover the [strong star condition](signed-runs/near-ball-transverse-star-gap/receipt.json), [volume-source high-frequency estimate](signed-runs/weak-star-transverse-volume-gap/receipt.json), and [measured missing-cap gap](signed-runs/near-ball-missing-cap-gap/receipt.json). For the [half-radius collar implication](signed-runs/ball-dipole-collar-gap/receipt.json) the signed review treats the Bessel signs and angle enclosure as numerical hypotheses, and the [source-matched Arb run](../devcloud/20261201T214137Z-f78c71c3/run.log) verifies them. The pocket-limit reviews cover the [general finite-receiver gap on null carriers](signed-runs/near-ball-null-carrier-gap/verification.json), [two physical phases in off-center cavities](signed-runs/near-ball-off-center-pocket-resonance/receipt.json), and [the increased multiplicity required under comparison symmetries](signed-runs/off-center-pocket-orbit-gap/receipt.json). The [dipole capacity-density review](signed-runs/pocket-dipole-capacity-density/receipt.json) includes the first triply resonant case for asymmetric comparisons under a fixed-radius capacity deficit. See the [research priorities](single-wave-uniqueness/PROBLEM.md#current-proof-targets) for the unresolved cases.

The [protruding-pocket review](signed-runs/exact-protruding-pocket-exclusion/receipt.json) covers exact equality on bounded bands. For internal pockets the [core index](signed-runs/off-center-pocket-core-index-gap/verification.json) and the [Robin and Mosco review](signed-runs/off-center-dipole-robin-detuning/receipt.json) give measured separation in their stated classes. The [two-wall pressure review](signed-runs/conformal-pressure-centroid/receipt.json) checks a necessary physical condition at arbitrary multiplicity. The [penetration review](signed-runs/measured-inner-pocket-penetration/receipt.json) checks how the outgoing series constrains the location of every realization.

The [explicit oblate example](signed-runs/oblate-free-core-dipole-gap/verification.json) applies the free-core bound to penetrating internal comparisons. The [triaxial transfer](signed-runs/triaxial-protruding-pocket-exclusion/receipt.json) records its two earlier triaxial inputs. The [convex support review](signed-runs/measured-convex-pocket-support/receipt.json) records the exact-data continuation criterion and its source attribution.

## Compute placement for this project

The live single-wave discovery workers, direct Codex proof-text verifier, and existing fact graph continue in the current Danus project. They inspect mathematical arguments and completed evidence. Executable mathematics and computational validation run through a separate DevCloud handoff. Route Lean/Lake/LSP and kernel checks, Arb certificates, numerical sweeps, solvers, and Archon compute to `orbenchtest`, with source in `~/research-compute/inverse-scattering/runs/<run-id>/src` and logs, receipts, and returned artifacts beside `src`. Use the current repository dispatch instructions for source snapshots. Cite the remote source revision and evidence when a proof depends on a remote run, and distinguish its machine result from the native Danus model verdict. A failed remote run leaves the computational claim pending. There is no Mac compute fallback, including for retries and preliminary runs.

Four fixed-wall proof reviews cover the [finite coupling and trace distance](parity-generator/verification.jsonl), the [mixed angular moment coefficient](equatorial-cross-flux/verification.jsonl), the [one-derivative kernel at a double](axial-double-leakage/verification.jsonl), and the [first-lobe wall test](cone-wall/verification.jsonl). The one-derivative review takes layer intertwining and two-column angular independence as hypotheses. These are model reviews; Lean verification is reported in the [formalization roadmap](../../notes/lean-roadmap.md).

The [convex-shell review archive](convex-shell/reviews.jsonl) stores each submitted statement and proof together with the returned outcome. Three detailed Codex LB reviews passed the native Danus verifier: four-band isolation (fact `143dc399a97ae28c`), the uniform finite-dimensional tuning step given the boundary derivative hypothesis (`8316c580fa07c0b6`), and the explicit belt moment matrix given the radial and Legendre asymptotics (`d2c1458bbb1c5408`). Five shorter proposals received a negative verdict, including the short line and spheroid proofs. The expanded strip submission and the expanded spheroid submission and retry ended with gateway errors. The [spheroid certificate](../../notes/clear-line-spheroid-certificate.md) reports its separate Arb check. The individual model verdicts have narrower scope than the complete [PDE argument](../../notes/convex-shell-uniform-neumann-gap.md).

Install the [pinned Danus checkout](https://github.com/frenzymath/Danus/tree/6d92e8d415933ca2ef52fd1a4da73fdfcd418f1c) outside this repository. Set `DANUS_CHECKOUT` to its checkout path and `DANUS_PROJECT` to the project root you want to write.

```sh
git clone --branch codex https://github.com/frenzymath/Danus.git "$DANUS_CHECKOUT"
git -C "$DANUS_CHECKOUT" checkout --detach 6d92e8d415933ca2ef52fd1a4da73fdfcd418f1c
uv venv --python 3.12 "$DANUS_CHECKOUT/.venv"
(cd "$DANUS_CHECKOUT" && uv pip install --python .venv/bin/python -e '.[verify,gateway]')
```

From this repository, submit a JSON object with nonempty `statement` and `proof` strings. Optional fields such as `predecessors` and `external_refs` pass through to Danus. In this upstream version the cold verifier receives only the statement and proof. When using a predecessor, put its ID and the mathematical implication you need in the proof text as well as listing the ID in `predecessors`.

```sh
mkdir -p "$DANUS_PROJECT"
"$DANUS_CHECKOUT/.venv/bin/python" experiments/danus/submit.py \
  proposal.json --project-dir "$DANUS_PROJECT" --problem-id inverse-scattering \
  --timeout 240
```

The [included rank proposal](meridian-rank-proposal.json) uses a [retained predecessor](pilot/fact_graph/facts/a4d46d718648181f.md). To run this example against its original parent node, first copy the retained graph into a new working directory.

```sh
trial_dir=$(mktemp -d)
cp -R experiments/danus/pilot "$trial_dir/graph"
"$DANUS_CHECKOUT/.venv/bin/python" experiments/danus/submit.py \
  experiments/danus/meridian-rank-proposal.json --project-dir "$trial_dir/graph" \
  --problem-id single-ring-odd-response --timeout 240
```

To repeat a failed LB review through the default Codex provider, use the same proposal and add `--codex-route direct` to the submission or batch invocation. This selects the OpenAI provider for `codex exec`. If the local `codex` command is a shell shim that injects `-p lb`, pass the path to the actual binary via `--codex-bin`. The direct route preserves the native Danus verifier contract, its workspace sandbox and fact-storage checks. The existing default is `--codex-route lb`.

The supplied directory is an existing Danus project root, or an empty directory for a new graph. Use the same root and problem ID to resume. Status `0` means an accepted fact and its verification trace were found on disk. Status `1` means the verifier rejected the proof and the trace was recorded. Status `2` reports an input, verifier, or persistence error. Pass `--keep-under` with an existing scratch directory to retain per-run verifier logs.

For bounded parallel trials, launch one invocation per independent proposal. Independent submissions may share a project root if they have distinct facts and leave out `glossary_introduces`. Serialize glossary edits, revocations, or competing writes to the same fact because the pinned upstream store has no transaction across these writes. Submit predecessors first when later proposals depend on them. Use separate project roots for fully independent write runs.

Each verifier uses workspace-write and an ephemeral Codex session. The adapter disables personal hooks and Chronicle for that invocation. The runner copies the verifier contract and the three verification skills from the installed Danus checkout into the temporary verifier home. Its local `AGENTS.md` lists the exact `SKILL.md` paths in the required order. This makes the skills readable from the session workspace independently of how Codex discovers the upstream symlinks. Keep the `agents/` tree in the checkout. An accepted Danus review is a recorded model judgment. Lean checks run separately.

## Run a bounded parallel batch

Use the Python interpreter from the installed Danus environment. The batch runner calls the same native worker gateway once per proposal. A new batch directory under `--work-dir` contains indexed jobs with separate projects and logs. You can submit the same filename twice and replay a batch in the same work directory. Independent proposals can run concurrently. A proof that requires a stored predecessor can use the single-project command above.

```sh
"$DANUS_CHECKOUT/.venv/bin/python" experiments/danus/batch.py \
  experiments/danus/nodal-curve-maximum/proposal.json \
  experiments/danus/spheroidal-angular-coefficients/proposal.json \
  --work-dir /tmp/scattering-reviews --jobs 2 \
  --model gpt-6.2-sol --effort low --timeout 350
```

The result is printed and saved to `summary.json`. Each job reports the native gateway outcome, fact ID, verification record ID, and any local verifier report. The runner counts a fact as accepted only after the native process reports successful storage and verification. A local report can survive a gateway timeout. The batch exits with 0 when all facts are accepted, 1 when at least one was rejected with a recorded verdict and the rest were accepted or rejected, and 2 for incomplete or malformed submissions. Use `--codex-bin` to supply the HTTP wrapper below if needed.

[Batch runner](batch.py) · [Ball and spheroid review outcomes](../../notes/proof-search.md#ball-and-spheroid-projection-reviews)

## Retry one LB submission over HTTP

In the scale-finiteness trial, the default transport hit the 240-second verifier deadline before Codex made its first tool call. The same proposal with the HTTP override below read all three local skills and persisted the accepted fact and verification trace. The override applies only to the trial and keeps the LB profile and model.

```sh
trial_dir=$(mktemp -d)
mkdir "$trial_dir/project"
cat > "$trial_dir/codex-http" <<'SH'
#!/bin/sh
exec codex -c 'model_providers.codex-lb.supports_websockets=false' "$@"
SH
chmod u+x "$trial_dir/codex-http"
"$DANUS_CHECKOUT/.venv/bin/python" experiments/danus/submit.py \
  experiments/danus/scale-finiteness/proposal.json \
  --project-dir "$trial_dir/project" --problem-id homothetic-scale-finiteness \
  --codex-bin "$trial_dir/codex-http" --model gpt-6.2-sol --timeout 240 \
  --keep-under "$trial_dir"
```

To reuse this HTTP wrapper for the parallel submissions below, set `DANUS_TRIAL_CODEX="$trial_dir/codex-http"` before creating the next trial directory.

## Replay the two fixed-pair checks in parallel

The proof search on a doubly resonant shell produced two independent inputs. The jet test compares three ordinary meridional traces at one point. The parity test compares even and odd Dirichlet eigenvalues on the mirror-invariant shell. The following command starts one native verifier per proposal through the LB profile and prints each exit status. It keeps the projects separate so a timeout in one leaves the other available.

```sh
trial_dir=$(mktemp -d)
mkdir "$trial_dir/jet" "$trial_dir/parity"
check_claim() {
  "$DANUS_CHECKOUT/.venv/bin/python" experiments/danus/submit.py \
    "experiments/danus/double-resonance/$1/proposal.json" \
    --project-dir "$trial_dir/$1" --problem-id "single-wave-$1" \
    --codex-bin "${DANUS_TRIAL_CODEX:-codex}" --model gpt-6.2-sol --timeout 180 > "$trial_dir/$1.log" 2>&1
}
check_claim jet &
jet_pid=$!
check_claim parity &
parity_pid=$!
jet_status=0
parity_status=0
wait "$jet_pid" || jet_status=$?
wait "$parity_pid" || parity_status=$?
echo "jet exited $jet_status, parity exited $parity_status"
test "$jet_status" -eq 0 && test "$parity_status" -eq 0
```

[Observed proof-search outcomes](../../notes/proof-search.md#fixed-pairs-with-multiply-resonant-parity-sectors)

The [wall-compression proposal](wall-compression/proposal.json) isolates the finite-dimensional range argument in the [physical two-wall test](../../notes/compressed-wall-test.md). It can be passed to the same runner in its own project directory with problem ID `finite-shell-wall-compression`. [Observed outcomes](../../notes/proof-search.md#interior-trace-tests-and-the-ball-comparison)

The shape–frequency isolation and compressed-operator trials each produced an accepted fact, a native verification trace and a saved verdict. The parity trial retains two review reports and its revised proposal. Its final retries timed out. [Run outcomes and mathematical corrections](../../notes/proof-search.md#scale-frequency-and-complex-wall-sections)

## Replay the meromorphic-profile and periodic-error reviews

Set `DANUS_TRIAL_CODEX` to the path of the HTTP wrapper above and use a separate project for each proposal. The meromorphic-profile proposal starts from a signed bound for the continued scattered field. The periodic-error proposal starts from strip bounds for two holomorphic traces and a pointwise second-derivative bound. Its conclusion is the normalized RMS error estimate used on a parameter box.

```sh
trial_dir=$(mktemp -d)
for proposal in meromorphic-profile refined-trapezoid; do
  mkdir "$trial_dir/$proposal"
  "$DANUS_CHECKOUT/.venv/bin/python" experiments/danus/submit.py \
    "experiments/danus/$proposal/proposal.json" --project-dir "$trial_dir/$proposal" \
    --problem-id "$proposal" --codex-bin "$DANUS_TRIAL_CODEX" \
    --model gpt-6.2-sol --timeout 210 --keep-under "$trial_dir/$proposal"
done
```

[Run outcomes](../../notes/proof-search.md#complex-profile-and-periodic-error-reviews)

## Replay the reciprocal shell trace bound

The [proposal](reciprocal-trace-bound/proposal.json) checks the physical Green pairing and logarithmic probe bound in the [trace-distance argument](../../notes/refined-farfield-certificate.md#turning-the-observed-gap-into-a-shell-trace-distance). It uses no numerical inputs. With `DANUS_TRIAL_CODEX` set to the HTTP wrapper path, run it in a fresh project.

```sh
trial_dir=$(mktemp -d)
mkdir "$trial_dir/project"
"$DANUS_CHECKOUT/.venv/bin/python" experiments/danus/submit.py \
  experiments/danus/reciprocal-trace-bound/proposal.json \
  --project-dir "$trial_dir/project" --problem-id reciprocal-shell-trace-bound \
  --codex-bin "$DANUS_TRIAL_CODEX" --model gpt-6.2-sol --timeout 120 \
  --keep-under "$trial_dir"
```

[Run outcome](../../notes/proof-search.md#reciprocal-shell-trace-bound)

## Replay the returned-ray rigidity review

The [geometric proposal](returned-ray-rigidity/proposal.json) starts from two radial output diffeomorphisms with the same direction graph and pushforward area. It checks the planar and confocal paraboloid conclusions in the [returned-ray argument](../../notes/normal-ray-gap.md#rigidity-of-the-returned-rays-for-any-axial-pole-curvature). The geometric premises are supplied separately in the scattering proof. With `DANUS_TRIAL_CODEX` set to the HTTP wrapper path, submit it in a fresh project.

```sh
trial_dir=$(mktemp -d)
mkdir "$trial_dir/project"
"$DANUS_CHECKOUT/.venv/bin/python" experiments/danus/submit.py \
  experiments/danus/returned-ray-rigidity/proposal.json \
  --project-dir "$trial_dir/project" --problem-id coaxial-returned-ray-rigidity \
  --codex-bin "$DANUS_TRIAL_CODEX" --model gpt-6.2-sol --timeout 160 \
  --keep-under "$trial_dir"
```

[Run outcome](../../notes/proof-search.md#returned-ray-rigidity)

## Robust enclosure and odd standing-wave reviews

The frequency cover and split spectral bound were independent native submissions. Use the existing Codex LB HTTP wrapper and a fresh work directory for the two-job batch.

```sh
"$DANUS_CHECKOUT/.venv/bin/python" experiments/danus/batch.py \
  experiments/danus/robust-enclosure/frequency-cover.json \
  experiments/danus/robust-enclosure/shell-budget.json \
  --work-dir "$(mktemp -d)" --codex-bin "$DANUS_TRIAL_CODEX" \
  --model gpt-6.2-sol --effort medium --jobs 2 --timeout 125
```

The follow-up used the same batch runner with only `odd-nodal-shells.json`, the default Codex binary, model `gpt-5.6-sol`, low effort, one job and a 200-second deadline. All three native submissions timed out. [Recorded outcomes](robust-enclosure/outcomes.json)


## Polar continuation and thin-shell reviews

This round used the native Danus worker gateway and direct Codex CLI for every submission. Each JSON contains the submitted text, its SHA-256 and the persisted review. Accepted facts carry their fact-graph identifiers. These reviews evaluate written arguments; the Lean kernel checks the separate modules.

| Claim | Accepted review | Earlier submissions |
|---|---|---|
| Physical polar fold and displaced or dilated copies | [fold](polar-axis-trace/fold.json) | |
| Three-parameter returning-tail uniqueness under axial incidence | [rotated](polar-axis-trace/rotated-revised.json) | [An imported polynomial error bound exceeded the cutoff estimate](polar-axis-trace/rotated.json). The accepted proof uses the actual subexponential bound. |
| Infinite-dimensional analytic perturbations, given the returning-tail PDE lemma | [analytic](polar-axis-trace/analytic-revised.json) | [The shell-trace corollary lacked the gluing implication](polar-axis-trace/analytic.json). |
| Abel inversion and finite upper-axis contacts, given the measured fold | [Abel](polar-axis-trace/abel-revised.json) | [The first submission included unprovided lower-axis and local-tip prerequisites](polar-axis-trace/abel.json). |
| Four equatorial cross moments and the boundary mismatch bound | [determinant](polar-axis-trace/det.json) | |
| Cubic-scale variable thickness | [thin shell](polar-axis-trace/thin-final.json) | [Unrelated claims lacked supporting lemmas](polar-axis-trace/thin.json); [a full-collar formula used the nominal width for signed perturbations](polar-axis-trace/thin-revised.json). The corrected upper collar width is twice the nominal width. |
| Dirichlet effective spectrum on a single maximum-width plateau | [plateau](polar-axis-trace/plateau-revised.json) | [The original statement omitted its precise fiber hypotheses](polar-axis-trace/plateau.json). |

## Direct Codex reviews of the odd Neumann tests

The native worker gateway ran eleven reviews through the direct Codex CLI, using the OpenAI provider with no LB profile. Each row retains its proposal and receipt, checked against the native verification ledger. The two rejected versions and their repairs are included. The curvature statement needed its own hypotheses. The Reilly sector calculation needed its center on the mirror to guarantee that the mixed blocks vanish for an arbitrary candidate pair. These reviews concern the stated propositions. The unrestricted double-resonance problem remains open in this repository.

| Proposal | Verdict | Stored fact | Native receipt |
|---|---|---|---|
| [farthest-wall-curvature](farthest-wall-curvature/proposal.json) | correct | 05c4b34e72ad4a2b | [review](farthest-wall-curvature/verification.json) |
| [farthest-wall-curvature-quadratic](farthest-wall-curvature-quadratic/proposal.json) | wrong | — | [review](farthest-wall-curvature-quadratic/verification.json) |
| [farthest-wall-curvature-ellipse](farthest-wall-curvature-ellipse/proposal.json) | correct | 593cebbd0abc80a1 | [review](farthest-wall-curvature-ellipse/verification.json) |
| [mirrored-slab-chambers](mirrored-slab-chambers/proposal.json) | correct | 35c68dbcd7b155c0 | [review](mirrored-slab-chambers/verification.json) |
| [explicit-thin-mirror](explicit-thin-mirror/proposal.json) | correct | d9fd3bf21772bf04 | [review](explicit-thin-mirror/verification.json) |
| [nodal-screens-bridge](nodal-screens-bridge/proposal.json) | correct | e32550cfa0a6839d | [review](nodal-screens-bridge/verification.json) |
| [two-wall-reilly](two-wall-reilly/proposal.json) | wrong | — | [review](two-wall-reilly/verification.json) |
| [two-wall-reilly-revised](two-wall-reilly-revised/proposal.json) | correct | efa2ef44fcafc366 | [review](two-wall-reilly-revised/verification.json) |
| [odd-neumann-separation](odd-neumann-separation/proposal.json) | correct | d25a8fa8c92fd419 | [review](odd-neumann-separation/verification.json) |
| [axial-antinode-trace](axial-antinode-trace/proposal.json) | correct | e85e99df4a3781c3 | [review](axial-antinode-trace/verification.json) |
| [odd-weyl-antinode](odd-weyl-antinode/proposal.json) | correct | c7aafa3407ecd7ef | [review](odd-weyl-antinode/verification.json) |

## Cylindrical contacts and physical trace separation

The native worker gateway sent each proof to a direct Codex verifier. The revised cylindrical, shape-continuity, moment, and lift submissions include explicit hypotheses and the dependencies needed by the isolated reviewer. The quartic graph review assumes the numerical derivative bounds, which are independently checked by the Arb scripts. The resonance retuning review assumes the physical separated Fourier representation. The finite-azimuth review covers the traveling incident wave.

| Submitted proof | Native verdict | Stored fact | Verifier report |
|---|---|---|---|
| [cylindrical-all-orders](cylindrical-all-orders/proposal.json) | wrong | — | [review](cylindrical-all-orders/verification.json) |
| [cylindrical-all-orders-revised](cylindrical-all-orders-revised/proposal.json) | correct | 4696a925e41cc330 | [review](cylindrical-all-orders-revised/verification.json) |
| [cylindrical-curved-phase-test](cylindrical-curved-phase-test/proposal.json) | wrong | — | [review](cylindrical-curved-phase-test/verification.json) |
| [cylindrical-curved-phase-test-revised](cylindrical-curved-phase-test-revised/proposal.json) | correct | 0b9dbd8350aa9515 | [review](cylindrical-curved-phase-test-revised/verification.json) |
| [cylindrical-neumann-gap](cylindrical-neumann-gap/proposal.json) | wrong | — | [review](cylindrical-neumann-gap/verification.json) |
| [cylindrical-neumann-gap-revised](cylindrical-neumann-gap-revised/proposal.json) | correct | ae36cfc00cdb0c09 | [review](cylindrical-neumann-gap-revised/verification.json) |
| [cylindrical-polynomial-contact](cylindrical-polynomial-contact/proposal.json) | wrong | — | [review](cylindrical-polynomial-contact/verification.json) |
| [cylindrical-polynomial-contact-revised](cylindrical-polynomial-contact-revised/proposal.json) | correct | 1e01f3e2b4110c37 | [review](cylindrical-polynomial-contact-revised/verification.json) |
| [cylindrical-quartic-graph](cylindrical-quartic-graph/proposal.json) | correct | 15f82e567d33cebc | [review](cylindrical-quartic-graph/verification.json) |
| [cylindrical-resonance-retuning](cylindrical-resonance-retuning/proposal.json) | correct | b1b3cc9f5acaa763 | [review](cylindrical-resonance-retuning/verification.json) |
| [cylindrical-shape-stability](cylindrical-shape-stability/proposal.json) | wrong | — | [review](cylindrical-shape-stability/verification.json) |
| [cylindrical-shape-stability-revised](cylindrical-shape-stability-revised/proposal.json) | correct | d6f176a2934e6c35 | [review](cylindrical-shape-stability-revised/verification.json) |
| [cylindrical-tangent](cylindrical-tangent/proposal.json) | correct | 68f90599fecd1ba8 | [review](cylindrical-tangent/verification.json) |
| [finite-azimuth](finite-azimuth/proposal.json) | correct | 8680d8ba7c4534ef | [review](finite-azimuth/verification.json) |
| [lifted-odd-volume](lifted-odd-volume/proposal.json) | wrong | — | [review](lifted-odd-volume/verification.json) |
| [lifted-odd-volume-revised](lifted-odd-volume-revised/proposal.json) | correct | 1ae389232dc9e71e | [review](lifted-odd-volume-revised/verification.json) |
| [resonant-neumann-shape-slope](resonant-neumann-shape-slope/proposal.json) | correct | c3358ff939522854 | [review](resonant-neumann-shape-slope/verification.json) |

## Fixed-wall Neumann traces, standing-wave flux and the impedance cavity

The native Danus worker gateway used the direct Codex CLI, without an LB profile, with gpt-6-astra at high reasoning effort. Each linked receipt is matched to the native verification ledger and the SHA-256 of the submitted proposal; accepted claims and proofs are also checked against the stored fact. Two initial parallel batches of repairs received provider HTTP 429 responses before a verdict. A serial direct retry completed all five submissions.

The initial collar, clearance, Schur, passivity, bilinear and fitted-parity statements were rejected for missing definitions or assumptions in their standalone statements. Their revised submissions include those hypotheses. The two submitted high-order spherical numerical certificates were rejected because their numerical arithmetic was outside the native reviewer's written-proof checks. The local Arb and exact rational calculations give the degree-eight bound 0.01177698. A separate hand calculation for the same physical field received a correct verdict for the smaller bound 0.001. The tuned-ring implication explicitly assumes its convergence limits and numerical input inequalities. The proofs of those limits and the independently run interval checker are linked in the [physical result](../../notes/double-ring-quadrature-flux.md). These verdicts concern the individual claims listed here.

| Proposal | Native verdict | Stored fact | Receipt |
|---|---|---|---|
| [cavity-collar-gap](cavity-collar-gap/proposal.json) | wrong | — | [review](cavity-collar-gap/verification.json) |
| [cavity-collar-gap-revised](cavity-collar-gap-revised/proposal.json) | correct | 0c6bda775854e698 | [review](cavity-collar-gap-revised/verification.json) |
| [cavity-overhang-stability](cavity-overhang-stability/proposal.json) | correct | d17762af23bc5199 | [review](cavity-overhang-stability/verification.json) |
| [cavity-to-far-field](cavity-to-far-field/proposal.json) | correct | d2b1b1492f1cd438 | [review](cavity-to-far-field/verification.json) |
| [clearance-hit-gap](clearance-hit-gap/proposal.json) | wrong | — | [review](clearance-hit-gap/verification.json) |
| [clearance-hit-gap-revised](clearance-hit-gap-revised/proposal.json) | correct | 824550ed6ffdb13a | [review](clearance-hit-gap-revised/verification.json) |
| [cyclic-rank-frame](cyclic-rank-frame/proposal.json) | correct | 18aa93bd6205a835 | [review](cyclic-rank-frame/verification.json) |
| [fitted-parity-green-bound](fitted-parity-green-bound/proposal.json) | wrong | — | [review](fitted-parity-green-bound/verification.json) |
| [fitted-parity-green-bound-revised](fitted-parity-green-bound-revised/proposal.json) | correct | 00c82216c5aa2527 | [review](fitted-parity-green-bound-revised/verification.json) |
| [forward-passivity-real-zero](forward-passivity-real-zero/proposal.json) | wrong | — | [review](forward-passivity-real-zero/verification.json) |
| [forward-passivity-real-zero-revised](forward-passivity-real-zero-revised/proposal.json) | correct | 090956544100f510 | [review](forward-passivity-real-zero-revised/verification.json) |
| [forward-schur-budget](forward-schur-budget/proposal.json) | wrong | — | [review](forward-schur-budget/verification.json) |
| [forward-schur-budget-revised](forward-schur-budget-revised/proposal.json) | correct | 574c69b8a5f01c34 | [review](forward-schur-budget-revised/verification.json) |
| [low-frequency-parity-belt](low-frequency-parity-belt/proposal.json) | correct | f6a8568237945a44 | [review](low-frequency-parity-belt/verification.json) |
| [physical-bilinear-trace](physical-bilinear-trace/proposal.json) | wrong | — | [review](physical-bilinear-trace/verification.json) |
| [physical-bilinear-trace-revised](physical-bilinear-trace-revised/proposal.json) | correct | b7a518760f3f23e5 | [review](physical-bilinear-trace-revised/verification.json) |
| [shifted-cavity-channel](shifted-cavity-channel/proposal.json) | wrong | — | [review](shifted-cavity-channel/verification.json) |
| [shifted-cavity-channel-revised](shifted-cavity-channel-revised/proposal.json) | wrong | — | [review](shifted-cavity-channel-revised/verification.json) |
| [spherical-cavity-analytic-gap](spherical-cavity-analytic-gap/proposal.json) | correct | ee47ac7575cae2d9 | [review](spherical-cavity-analytic-gap/verification.json) |
| [standing-complex-flux](standing-complex-flux/proposal.json) | correct | 32873266b1d47149 | [review](standing-complex-flux/verification.json) |
| [standing-quadrature-flux](standing-quadrature-flux/proposal.json) | correct | c3211d4de94c8d19 | [review](standing-quadrature-flux/verification.json) |
| [star-cavity-resolvent](star-cavity-resolvent/proposal.json) | correct | 627c300d960f1246 | [review](star-cavity-resolvent/verification.json) |
| [tuned-ring-quadrature-gap](tuned-ring-quadrature-gap/proposal.json) | correct | a908cbc12f6418c9 | [review](tuned-ring-quadrature-gap/verification.json) |

## Smooth crossings and ellipsoid identifiability

Four standalone submissions passed the direct Codex native gateway. The centered classification concerns constant-angle geometry. The translated result assumes the smooth-wall angle theorem and its stated simple complex zeros. The complete centered scattering argument also uses the earlier axial spheroid continuation result.

| Submission | Stored fact | Native verdict |
|---|---|---|
| [centered-ellipsoid-crossing-classification](centered-ellipsoid-crossing-classification/proposal.json) | `3ff71273254f3806` | [correct](centered-ellipsoid-crossing-classification/verification.json) |
| [critical-contact-separator](critical-contact-separator/proposal.json) | `3f54a17b0b0b198b` | [correct](critical-contact-separator/verification.json) |
| [smooth-exposed-crossing-angle](smooth-exposed-crossing-angle/proposal.json) | `60d55acb78c90189` | [correct](smooth-exposed-crossing-angle/verification.json) |
| [translated-ellipsoid-angle](translated-ellipsoid-angle/proposal.json) | `a6a9f382c26c6cfa` | [correct](translated-ellipsoid-angle/verification.json) |

## Triaxial references and strictly contained thin obstacles

The complete triaxial-reference submission includes the angular separation derivation, the physical complex mode bounds, the moving meridian and the comparison with an unrestricted smooth body. Separate submissions address focal-disk identification, the exact-data criterion, and perturbations of the reference. The perforated-wall submission concerns approximation at one fixed wave. Each entry is a native Danus model review using direct Codex. The original and revised submissions are both retained for three drafts whose assumptions or supporting references were incomplete in the isolated reviewer workspace.

| Submission | Verdict | Stored fact | Report |
|---|---|---|---|
| [confocal-data-recognition](confocal-data-recognition/proposal.json) | wrong | — | [review](confocal-data-recognition/verification.json) |
| [confocal-data-recognition-revised](confocal-data-recognition-revised/proposal.json) | correct | d4f23747725c3dd0 | [review](confocal-data-recognition-revised/verification.json) |
| [perforated-inner-physical-traces](perforated-inner-physical-traces/proposal.json) | correct | 013c41b2e29b8172 | [review](perforated-inner-physical-traces/verification.json) |
| [triaxial-bilateral-focal-cut](triaxial-bilateral-focal-cut/proposal.json) | wrong | — | [review](triaxial-bilateral-focal-cut/verification.json) |
| [triaxial-bilateral-focal-cut-revised](triaxial-bilateral-focal-cut-revised/proposal.json) | correct | 3c86f7ed78950089 | [review](triaxial-bilateral-focal-cut-revised/verification.json) |
| [triaxial-complex-modes](triaxial-complex-modes/proposal.json) | correct | 8d02461e0af3eb78 | [review](triaxial-complex-modes/verification.json) |
| [triaxial-moving-meridian](triaxial-moving-meridian/proposal.json) | correct | 186b9cc4c3b95b02 | [review](triaxial-moving-meridian/verification.json) |
| [triaxial-nearby-boundary-reach](triaxial-nearby-boundary-reach/proposal.json) | wrong | — | [review](triaxial-nearby-boundary-reach/verification.json) |
| [triaxial-nearby-boundary-reach-revised](triaxial-nearby-boundary-reach-revised/proposal.json) | correct | 029855f69fce4524 | [review](triaxial-nearby-boundary-reach-revised/verification.json) |
| [triaxial-nearby-convex](triaxial-nearby-convex/proposal.json) | correct | 4c741de2b2abf8f8 | [review](triaxial-nearby-convex/verification.json) |
| [triaxial-nearby-spectral](triaxial-nearby-spectral/proposal.json) | correct | 21e54c1c70c3f249 | [review](triaxial-nearby-spectral/verification.json) |
| [triaxial-reference-uniqueness](triaxial-reference-uniqueness/proposal.json) | correct | ba561b8f503fea25 | [review](triaxial-reference-uniqueness/verification.json) |
| [triaxial-signed-continuation](triaxial-signed-continuation/proposal.json) | correct | 6c9911d28de6d573 | [review](triaxial-signed-continuation/verification.json) |

## Fixed-energy shell spectra and perforated collars

These submissions used the pinned native Danus worker gateway with direct Codex and no LB profile. Each archived receipt is checked against the proposal hash and the native ledger. Accepted entries also match their stored statement and proof. The first capacity submission combined the spectral estimate with exterior continuation assertions that lacked connected-exterior hypotheses and standalone support. The repaired submission isolates the scalar and symmetry-sector capacity theorem.

The original sphere-type appendix receipt concerns a shortened standalone extract. Its reviewer flagged the omitted affine transport setup and interpreted its inner tori as mutually nested across the sequence. The revised submission specifies the affine controls and requires strict containment separately for each inner–outer pair. It establishes the membrane and two-window spectral construction.

The nonanalytic triaxial review assumes the stated one-sided confinement theorem. The square-meridian review establishes the exact spectral multiplicities and simultaneous shape adjustment. The screen review separately establishes exterior and far-field convergence in its stated aperture limits, including at interior resonance. These spectral and convergence verdicts concern distinct propositions.

| Submission | Verdict | Stored fact | Native receipt |
|---|---|---|---|
| [capped-dtn-inertia](capped-dtn-inertia/proposal.json) | correct | 204f3d8a3b587f2e | [review](capped-dtn-inertia/verification.json) |
| [icosahedral-exact-parities](icosahedral-exact-parities/proposal.json) | correct | 7a912f9866fbb2b7 | [review](icosahedral-exact-parities/verification.json) |
| [interior-core-capacity](interior-core-capacity/proposal.json) | wrong | — | [review](interior-core-capacity/verification.json) |
| [interior-core-capacity-revised](interior-core-capacity-revised/proposal.json) | correct | 6817d0557ded4e31 | [review](interior-core-capacity-revised/verification.json) |
| [nonanalytic-triaxial-neighborhood](nonanalytic-triaxial-neighborhood/proposal.json) | correct | 68c258b184d7c415 | [review](nonanalytic-triaxial-neighborhood/verification.json) |
| [perforated-collar-transmission](perforated-collar-transmission/proposal.json) | correct | 439c7417814cc31e | [review](perforated-collar-transmission/verification.json) |
| [resonant-screen-window](resonant-screen-window/proposal.json) | correct | cdf46aba771d77e3 | [review](resonant-screen-window/verification.json) |
| [square-meridian-spectral-pair](square-meridian-spectral-pair/proposal.json) | correct | c181d50c3d1f2e42 | [review](square-meridian-spectral-pair/verification.json) |
| [square-meridian-sphere-type](square-meridian-sphere-type/proposal.json) | wrong | — | [review](square-meridian-sphere-type/verification.json) |
| [square-meridian-sphere-type-revised](square-meridian-sphere-type-revised/proposal.json) | correct | 800fcd3a231fd2bf | [review](square-meridian-sphere-type-revised/verification.json) |


## Simultaneous exact doublets and axial comparison theorems

The first assembled proof included collateral quantitative bounds but omitted their supporting parts of the appendix. Its review flagged those omissions. The revised submission gives the fixed-window diagonal argument and covers analytic ball-type pairs, their full eigenspaces, physical Cauchy convergence and the quotient Dirichlet-to-Neumann divergence.

The axial squeeze and limit reviews explicitly assume the fixed-reference escape/continuation inputs listed in their proposals. The initial axial squeeze review flagged extra manuscript references; the revision derives confinement using the stipulated escape property. The connected-limit review covers the necessity of a bounded cavity. The stronger result requiring a Dirichlet resonance in such a cavity is a separate written argument.

| Submission | Verdict | Stored fact | Native receipt |
|---|---|---|---|
| [resonant-analytic-near-matching](resonant-analytic-near-matching/proposal.json) | wrong | — | [review](resonant-analytic-near-matching/verification.json) |
| [resonant-analytic-near-matching-revised](resonant-analytic-near-matching-revised/proposal.json) | correct | 5ed714fc91b870a2 | [review](resonant-analytic-near-matching-revised/verification.json) |
| [axial-near-spheroid-threshold](axial-near-spheroid-threshold/proposal.json) | wrong | — | [review](axial-near-spheroid-threshold/verification.json) |
| [axial-near-spheroid-threshold-revised](axial-near-spheroid-threshold-revised/proposal.json) | correct | b3a3e77cfca74939 | [review](axial-near-spheroid-threshold-revised/verification.json) |
| [axial-filled-slices-finite-band](axial-filled-slices-finite-band/proposal.json) | correct | fbbc3e5456205220 | [review](axial-filled-slices-finite-band/verification.json) |
| [axial-connected-limit-cavity](axial-connected-limit-cavity/proposal.json) | correct | 45bdd36f1cd4d4e2 | [review](axial-connected-limit-cavity/verification.json) |
