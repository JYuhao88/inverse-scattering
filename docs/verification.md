# Verification and recovery · 验证与恢复

[Home](../README.md) · [中文](../README.zh-CN.md) · [Manuscripts](papers.md) · [History](history.md)

## Results edition · 24 December 2026, round 1541

[Results by topic](results/README.md) · [Chronology](results/rounds.md) · [Revision register](results/corrections.md) · [Current handoff](../CURRENT_STATE.md)

The update from round 1538 to [round 1541](../notes/reassessment-149/decision-1541.md) uses the checkpoint at **14:20:28 UTC**. Its [incremental manifest](delta-r1541.sha256) adds 81 paths and replaces eight. That makes **19,055 research files** with digests across both manifests. Docs and the bilingual landing pages are versioned separately by Git.

The [change log](changes-r1541.tsv) pairs the original and published SHA-256 digests for 16 files with machine names or paths normalized and nine accompanying checksum lists. All 31 entries in these nine lists were checked against the source files and again against the public files. The changed logs retain the mathematical results. The [original manifest](snapshot-20261224.sha256) applies on its own to the tag below.

To check this edition at the repository root, use the later digest for each path that appears in both lists.

```sh
awk '{p=substr($0,67); rows[p]=$0} END {for(p in rows) print rows[p]}' \
  docs/snapshot-20261224.sha256 docs/delta-r1541.sha256 | shasum -a 256 -c -
```

第 1541 轮的公开增量覆盖第 1539–1541 轮。两份清单按路径合并，重复路径用后一份的摘要。签收、计算和纸笔论证各自的范围请查[新三轮原稿](rounds-1539-1541.md)。文件一致性检查不评价数学正确性。

## 24 December 2026 · Historical snapshot at round 1538

The workspace was read on **2026-12-24 13:52:18 UTC**. The [handoff](https://github.com/JYuhao88/inverse-scattering/blob/snapshot-r1538/CURRENT_STATE.md) records round 1538. The [SHA-256 manifest](snapshot-20261224.sha256) covers 18,974 research files, including code, experiment results, positive and negative checks, and the 26 PDFs. The workspace homepage is preserved as [README.round88.md](../README.round88.md). The public guides have their own Git history.

The publication copy replaces machine identifiers, local home paths and temporary verifier addresses in 350 new records. All 367 entries in the new SHA256SUMS files matched before this step. We updated 62 checksum lists for the public copies. [Original and published digests](publication-changes.tsv) identify every such change. Source code, mathematical notes, proof statements and numerical results retain their original content. The archive omits build caches, private Git metadata and credentials.

To verify the research files in a fresh directory, run

```sh
git clone --branch snapshot-r1538 --single-branch https://github.com/JYuhao88/inverse-scattering.git inverse-scattering-20261224
(cd inverse-scattering-20261224 && shasum -a 256 -c docs/snapshot-20261224.sha256)
```

本次公开快照登记到第 1538 轮。散列校验只检查文件完整性。Lean 模块、Danus 事实及计算机辅助步骤的适用范围请参照各轮的证据说明。

## Scope of mathematical checks

The [experiment receipts](../experiments/devcloud/README.md) record both successful and failed runs. Read a receipt together with its exact source and assumptions. Selected examples follow.

| Round | Evidence | Limit of the check |
| --- | --- | --- |
| 632 | [ConvexRadiation](../InverseScattering/ConvexRadiation.lean) · [build](../experiments/devcloud/20261217T161133Z-f01ee43e/run.log) · [axioms](../experiments/devcloud/20261217T161133Z-f01ee43e/lean-axioms.log) | Four scalar identities for phase, distance, a curvature polynomial and the even moments. The PDE and the geometric argument remain written proofs. |
| 777 | [RadialTraceFlux](../InverseScattering/RadialTraceFlux.lean) · [proof](../notes/reassessment-149/radial-777.md) | Six finite steps in a conditional test for star-shaped walls. |
| 819 | [Symbolic calculation](../experiments/certify_confocal_branch.py) · [argument](../notes/reassessment-149/band-819.md) | Exact rational algebra for a confocal branch. The receipt records earlier failed attempts and the correction. |

Lean and mathlib are pinned by [lean-toolchain](../lean-toolchain), [lakefile.toml](../lakefile.toml) and [lake-manifest.json](../lake-manifest.json). Project-specific execution instructions are in [AGENTS.md](../AGENTS.md). The launcher presumes access to the research environment. Copies of dependency caches and remote environments are outside this backup. No new PDE verification or full build was performed during archiving.

## Historical snapshot · 18 December 2026

The snapshot was read on **2026-12-18 at 11:43:21 UTC+8**. The file list and file contents were reread before sealing the snapshot. The live workspace remains independent.

| Reference | Contents |
| --- | --- |
| [main](https://github.com/JYuhao88/inverse-scattering/tree/main) | Navigation and bilingual documentation on top of the snapshot. |
| [snapshot-r821](https://github.com/JYuhao88/inverse-scattering/tree/snapshot-r821) | Commit `f396a2a7` with 15,129 research files, including the unmodified historical homepage and four locally ignored experiment JSON outputs. Its parent is the original [round 88 commit](https://github.com/JYuhao88/inverse-scattering/commit/f25306b2657aaafd714737b93e3ab6bff9fd50fd). |
| [archive/archon-shell](https://github.com/JYuhao88/inverse-scattering/tree/archive/archon-shell) | Historical worktree tip `cf085438`. Its seven additional commits plus 185 original main commits preserve all 192 original reachable commits. |
| [archive/checkpoints](https://github.com/JYuhao88/inverse-scattering/tree/archive/checkpoints) | 756 checkpoint directories with checksums and 35 supporting files. Repeated tar entries are deduplicated. Includes drafts, patches, manifests, selected typesetting artifacts and recovery code. |

The snapshot includes local source files, the 26 saved PDFs, notes and experiment records. The four extra JSON outputs are `candidate.json`, `full_seed_results.json`, `pair_results.json` and `refined_pair.json` under `experiments/`. Local build trees (`.lake`), Python and Ruff caches, Git hooks, host configuration, reflogs and credentials are excluded from the copy procedure. Original commit author information, historical paths and internal calculation records are retained. This description concerns the historical backup.

## Recover an independent working copy

Run the following from a new parent directory with authenticated GitHub access. Each clone uses a fresh directory. No existing workspace is modified.

```sh
gh repo clone JYuhao88/inverse-scattering research-copy -- --single-branch --branch main
git -C research-copy fetch origin tag snapshot-r821
git -C research-copy worktree add --detach ../round-821 snapshot-r821
git -C research-copy fsck --full
(cd round-821 && shasum -a 256 -c ../research-copy/docs/snapshot-r821.sha256)
```

The [SHA-256 manifest](snapshot-r821.sha256) covers the original **tag**, including its historical README. The main branch has a new homepage. For a full history clone, omit `--single-branch --branch main`.

## Retrieve an older research checkpoint

```sh
gh repo clone JYuhao88/inverse-scattering saved-rounds -- --single-branch --branch archive/checkpoints
(cd saved-rounds && shasum -a 256 -c SHA256SUMS)
python3 saved-rounds/restore.py verify
python3 saved-rounds/restore.py r821-20261218T034204Z saved-821 --exact
(cd saved-821 && shasum -a 256 -c SHA256SUMS)
```

Use the [checkpoint IDs](https://github.com/JYuhao88/inverse-scattering/blob/archive/checkpoints/checkpoints.txt) and [archive instructions](https://github.com/JYuhao88/inverse-scattering/blob/archive/checkpoints/README.md) to select a different round. The archived timestamps are in UTC. Byte-for-byte gzip reconstruction was checked for all 756 groups on the capture machine. The uncompressed tar has its own digest for systems with a different zlib encoder.

## 中文说明

需要第 821 轮原始研究目录时，使用标签 `snapshot-r821`，再按上面的 SHA-256 清单逐文件验证。需要逐轮暂存记录时，使用 `archive/checkpoints` 分支的恢复脚本，在新的目录中恢复。归档包含旧工作树的独立提交历史和本地可见的研究记录。主会话仍在原目录运行，后续进展不会自动同步到本仓库。
