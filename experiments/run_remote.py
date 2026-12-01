"""Dispatch a scattering certificate or Lean build to an isolated DevCloud source snapshot."""

import argparse
import datetime
import hashlib
import os
import re
import secrets
import shlex
import subprocess
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
HOST = "orbenchtest"
LANE = "research-compute/inverse-scattering"
SSH = ["ssh", "-o", "BatchMode=yes", "-o", "ConnectTimeout=15", HOST]


def remote(command, **kwargs):
    return subprocess.run([*SSH, command], check=True, **kwargs)


def wait_for_run(run_id):
    if not re.fullmatch(r"[A-Za-z0-9_-]+", run_id):
        raise SystemExit("Invalid remote run ID")
    logs = f"{LANE}/runs/{run_id}/logs"
    probe = (
        f"test -d {logs} || exit 2; "
        f"if test -f {logs}/exit-code; then cat {logs}/exit-code; else echo running; fi"
    )
    while True:
        state = remote(probe, stdout=subprocess.PIPE, text=True).stdout.strip()
        if state != "running":
            if not re.fullmatch(r"\d{1,3}", state):
                raise RuntimeError(f"Unexpected remote state {state!r}")
            remote(f"cat {logs}/run.log")
            return int(state)
        time.sleep(10)


def dispatch(tool, arguments, source):
    source = source.resolve()
    top = Path(subprocess.check_output(
        ["git", "rev-parse", "--show-toplevel"], cwd=source, text=True
    ).strip()).resolve()
    if top != source or not (source / "InverseScattering.lean").is_file():
        raise SystemExit("Select the root of an inverse-scattering source checkout")
    run_id = datetime.datetime.now(datetime.timezone.utc).strftime("%Y%m%dT%H%M%SZ")
    run_id += "-" + secrets.token_hex(4)
    run = f"{LANE}/runs/{run_id}"
    print(f"Remote run {run_id}\n{HOST}:~/{run}/logs/run.log", flush=True)
    remote(f"set -eu; umask 077; mkdir -p {LANE}/runs; mkdir {run} {run}/src {run}/logs")

    files = subprocess.check_output(
        ["git", "ls-files", "--cached", "--others", "--exclude-standard", "-z"], cwd=source
    ).split(b"\0")
    present = [name for name in files if name and os.path.lexists(source / os.fsdecode(name))]
    subprocess.run(
        [
            "rsync", "-rlt", "--from0", "--files-from=-",
            "-e", "ssh -o BatchMode=yes -o ConnectTimeout=15", "./", f"{HOST}:{run}/src/",
        ],
        input=b"\0".join(present) + b"\0", cwd=source, check=True,
    )
    pins = (source / "lean-toolchain").read_bytes() + (source / "lake-manifest.json").read_bytes()
    cache_key = hashlib.sha256(pins).hexdigest()
    head = subprocess.check_output(["git", "rev-parse", "HEAD"], cwd=source, text=True).strip()
    reference = (source / "lean-toolchain").read_text().strip().rsplit(":v", 1)[-1]
    quoted = shlex.join(arguments)
    lines = [
        "#!/usr/bin/env bash", "set -eu", "umask 077",
        f'lane="$HOME/{LANE}"', f'run="$HOME/{run}"',
        """trap 'rc=$?; echo "$rc" >"$run/logs/exit-code.tmp"; mv "$run/logs/exit-code.tmp" "$run/logs/exit-code"' EXIT""",
        'cd "$run/src"', f"echo 'Source HEAD {head} plus the synchronized working tree'",
        "hostname", "date -u", f"echo {shlex.quote(shlex.join([tool, *arguments]))}",
    ]
    if tool == "lake":
        lines.extend([
            'export PATH="$lane/tools/lean/bin:$PATH"',
            'export MATHLIB_CACHE_DIR="$lane/cache/mathlib"',
            (f'test -x "$lane/tools/lean/bin/lake" && test -d "$lane/cache/{cache_key}/packages"'
             ' || { echo "Prepare the pinned Linux Lean toolchain and package cache"; exit 3; }'),
            f'lean --version | grep -F {shlex.quote("version " + reference + ",")}',
            'mkdir -p .lake', f'ln -s "$lane/cache/{cache_key}/packages" .lake/packages',
            f'"$lane/tools/lean/bin/lake" {quoted}',
        ])
    else:
        lines.extend([
            "export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 MKL_NUM_THREADS=1",
            f'"$lane/tools/python/bin/python" -u {quoted}',
        ])
    remote(f"cat >{run}/job.sh", input="\n".join(lines) + "\n", text=True)
    remote(f"nohup bash {run}/job.sh >{run}/logs/run.log 2>&1 </dev/null & echo $! >{run}/logs/pid")
    return run_id


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", type=Path, default=ROOT,
                        help="source checkout to snapshot, e.g. an Archon proof worktree")
    parser.add_argument("--detach", action="store_true", help="print the remote run ID and return")
    parser.add_argument("tool", choices=["python", "lake", "wait"])
    parser.add_argument("arguments", nargs=argparse.REMAINDER)
    args = parser.parse_args()
    if args.tool == "wait":
        if len(args.arguments) != 1:
            parser.error("wait requires one existing run ID")
        return wait_for_run(args.arguments[0])
    if not args.arguments:
        parser.error("provide a certificate path or Lake subcommand")
    run_id = dispatch(args.tool, args.arguments, args.source)
    return 0 if args.detach else wait_for_run(run_id)


if __name__ == "__main__":
    raise SystemExit(main())
