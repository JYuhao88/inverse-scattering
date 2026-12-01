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

## Inspecting this deployment

From `/Users/felixjjiang/code/dev-local/research/math/danus-single-wave`, run `bin/danus status single-wave-uniqueness --json` for current worker rounds and liveness. Project-relative paths `workers/<name>/TASK.md` and `workers/<name>/logs/round_1.log` identify assignments and actual first-round execution. Native strategy records live in `global_memory/master_guidance.jsonl`. A verified mathematical result must have its own fact and verification record. The launch records establish execution.

The resident main agent and verifier currently require this host to remain running. The runtime directory retains the project state on disk across process exits.
