# Research checkpoints through round 821

[Research homepage](https://github.com/JYuhao88/inverse-scattering/tree/main) · [Checkpoint IDs](checkpoints.txt) · [Recovery code](restore.py)

This branch preserves 756 local checkpoint directories in the snapshot of 18 December 2026. The first ID starts at round 92. Some rounds have multiple IDs, and some have none. Names carry UTC creation times. Each group includes the recorded HEAD, status, patches, path list, checksum file and tar payload. Additional draft fragments and typesetting checks are under `extras`. These files come from the original research metadata directories. They contain no live Git configuration.

## Recover one checkpoint

Use Python 3.9 or later. Choose a **new directory** outside any active checkout. From a separate copy of this branch run

```sh
python3 restore.py verify
python3 restore.py r821-20261218T034204Z ../saved-821
cd ../saved-821
shasum -a 256 -c SHA256SUMS
```

`verify` reads every block, rebuilds every uncompressed tar in memory and checks its SHA-256. Append `--exact` to recompress every tar and check the original gzip digest. This is slower. To recover the standalone supporting files use `python3 restore.py extras ../saved-extras`.

For an individual checkpoint the script recreates the gzip header and uses level 6 DEFLATE. If a different zlib implementation produces different compressed bytes, it writes the checksum-verified `new.tar` instead. The original SHA256SUMS line for `new.tar.gz` then applies only to the historical encoding. Pass `--exact` to fail on a byte mismatch.

## Rebuild a historical worktree

Use a clean disposable clone of the research repository. Inspect the patches and the tar file list first. Check out the commit in the saved HEAD, apply any nonempty staged patch with `git apply --index`, then any nonempty working patch with `git apply`. Extract the saved tar at this clone's root. The status and NUL-separated paths are retained for comparison. The four separately ignored experiment JSON files are available in the main repository's snapshot tag.

## Storage

The compressed JSON index maps each checkpoint to file blocks and ordered tar blocks. ZIP members are numbered, hash-checked and reused across rounds. Repeated files are stored once. Keep all data parts, the index and restore script together. The manifest covers these archive files. This branch is independent of the research commit history.
