# Running the scattering project

Use the Mac for mathematical work, edits, dispatch and review. Run new Python/Arb certificates, parameter scans, full Lake builds and Archon’s heavy Lean compilation on the DevCloud SSH host `orbenchtest`. This applies to native workflow handoffs and subagents. Keep using the existing Danus project and fact graph.

From the repository root, use the snapshot launcher. It copies tracked and current unignored source files to a fresh remote directory, uses the Linux toolchain and dependencies there, and records output and exit status. Each job continues independently of its SSH connection.

```sh
python3 experiments/run_remote.py python experiments/certify_triaxial_core_k6_robin.py --alpha 7 --threshold=-668
python3 experiments/run_remote.py lake build InverseScattering.NonanalyticWallExposure InverseScattering.FocalTracePeak
python3 experiments/run_remote.py --detach lake build
python3 experiments/run_remote.py wait RUN_ID
```

Read the job output under `orbenchtest:~/research-compute/inverse-scattering/runs/RUN_ID/logs/`. For a disconnected job, use its existing run ID. If a remote dependency fails, repair that lane and record the failure in its log. Keep heavy processing on DevCloud during recovery. Preserve the Mac working tree when retrieving results. Each experiment note’s bare Python or Lake command can be passed to the launcher, or executed directly inside its remote snapshot.

The Linux Python environment lives in `~/research-compute/inverse-scattering/tools/python`. The project’s Linux Lake and Lean binaries live in `tools/lean/bin` under the same lane. Dependency checkouts live in `cache/<pin-hash>/packages`, where the pin hash is SHA-256 of the concatenated bytes of `lean-toolchain` and `lake-manifest.json`. Reuse a prepared package cache, and prepare a new key when the repository pins change.

The [validation receipts](experiments/devcloud/README.md) include the Linux interval runs, full builds and axiom audits.
