"""Run independent native Danus submissions with bounded parallelism."""

import argparse
from concurrent.futures import ThreadPoolExecutor
import json
import os
from pathlib import Path
import re
import signal
import subprocess
import sys
import tempfile


def positive_int(value):
    number = int(value)
    if number < 1:
        raise argparse.ArgumentTypeError("must be a positive integer")
    return number


def parse_args():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("proposals", metavar="PROPOSAL.json", type=Path, nargs="+")
    parser.add_argument("--work-dir", type=Path, required=True,
                        help="create a new batch directory here for isolated projects and logs")
    parser.add_argument("--jobs", type=positive_int, default=2,
                        help="maximum concurrent submissions (default: 2)")
    parser.add_argument("--problem-id",
                        help="override the problem ID derived from each proposal's path")
    parser.add_argument("--codex-bin", default="codex", help="Codex CLI executable")
    parser.add_argument("--codex-route", choices=("lb", "direct"), default="lb",
                        help="use the lb profile or run codex exec without a profile")
    parser.add_argument("--model", default="gpt-5.6-sol")
    parser.add_argument("--effort", default="medium")
    parser.add_argument("--timeout", type=positive_int, default=240,
                        help="Codex verifier deadline in seconds (default: 240)")
    return parser.parse_args()


def read_object(path):
    value = json.loads(path.read_text(encoding="utf-8"))
    if not isinstance(value, dict):
        raise ValueError("expected a JSON object")
    return value


def wait_for_submit(command, stdout, stderr, timeout):
    with subprocess.Popen(command, stdin=subprocess.DEVNULL, stdout=stdout, stderr=stderr,
                          start_new_session=True) as process:
        try:
            # The native runner allows time for MCP and verifier startup/cleanup.
            return process.wait(timeout=timeout + 60), False
        except subprocess.TimeoutExpired:
            # Allow submit.py to leave its verifier context and stop the service.
            process.send_signal(signal.SIGINT)
            try:
                return process.wait(timeout=12), True
            except subprocess.TimeoutExpired:
                try:
                    os.killpg(process.pid, signal.SIGKILL)
                except ProcessLookupError:
                    pass
                return process.wait(), True


def local_reports(job_dir):
    reports = {}
    for filename in ("verification.json", "verificationt.json"):
        # Prefer the canonical filename, as the native verifier does.
        for path in sorted(job_dir.glob(f"danus-verifier-*/results/*/{filename}")):
            if path.parent in reports:
                continue
            report = {"path": str(path), "verdict": None}
            try:
                verdict = read_object(path).get("verdict")
                if not isinstance(verdict, str) or not verdict.strip():
                    raise ValueError("missing verifier verdict")
                report["verdict"] = verdict
            except (OSError, ValueError) as exc:
                report["error"] = str(exc)
            reports[path.parent] = report
    return list(reports.values())


def evaluate_submission(result, returncode, deadline_hit):
    gateway = {}
    malformed_gateway = False
    stdout = Path(result["stdout"])
    stderr = Path(result["stderr"])
    if stdout.stat().st_size:
        try:
            output = read_object(stdout)
            gateway = output.get("gateway_result")
            if not isinstance(gateway, dict) or not isinstance(gateway.get("accepted"), bool):
                raise ValueError("missing native gateway result")
            result.update(
                gateway_accepted=gateway["accepted"],
                gateway_verdict=gateway.get("verdict", "correct" if gateway["accepted"] else None),
                fact_id=gateway.get("fact_id"),
                fact_stored=output.get("fact_stored") is True,
                verification_id=output.get("verification_id"),
            )
        except (OSError, ValueError) as exc:
            malformed_gateway = True
            gateway = {}
            result["error"] = str(exc)

    error = gateway.get("error") or gateway.get("write_error")
    if error:
        result["error"] = str(error)
    diagnostics = str(error or "") + "\n" + stderr.read_text(encoding="utf-8", errors="replace")
    timed_out = deadline_hit or re.search(r"\b(?:HTTP Error 504|timed out|TimeoutError)\b",
                                         diagnostics, flags=re.IGNORECASE)
    fact_id = result["fact_id"]
    verification_id = result["verification_id"]
    stored = result["fact_stored"] and isinstance(fact_id, str) and fact_id.strip()
    recorded = isinstance(verification_id, str) and verification_id.strip()
    if (returncode == 0 and result["gateway_accepted"] is True
            and result["gateway_verdict"] == "correct" and stored
            and recorded and not error and not deadline_hit):
        return "accepted"
    if timed_out:
        return "timeout"
    if malformed_gateway:
        return "malformed_gateway"
    if (returncode == 1 and result["gateway_accepted"] is False
            and result["gateway_verdict"] == "wrong" and recorded and not error
            and not result["fact_stored"]):
        return "wrong"
    return "error"


def run_one(args, batch_dir, index, proposal):
    name = proposal.parent.name if proposal.stem == "proposal" else proposal.stem
    name = name or "proposal"
    slug = re.sub(r"[^a-zA-Z0-9_.-]+", "-", name)[:64]
    job_dir = batch_dir / f"{index:03d}-{slug}"
    job_dir.mkdir()
    stdout, stderr = job_dir / "stdout.log", job_dir / "stderr.log"
    project = job_dir / "project"
    project.mkdir()
    problem_id = args.problem_id or name
    result = {
        "proposal": str(proposal),
        "problem_id": problem_id,
        "codex_route": args.codex_route,
        "project_dir": str(project),
        "stdout": str(stdout),
        "stderr": str(stderr),
        "returncode": None,
        "gateway_accepted": None,
        "gateway_verdict": None,
        "fact_id": None,
        "fact_stored": False,
        "verification_id": None,
        "local_reports": [],
    }
    with stdout.open("xb") as out, stderr.open("xb") as err:
        try:
            payload = read_object(proposal)
            if any(not isinstance(payload.get(key), str) or not payload[key].strip()
                   for key in ("statement", "proof")):
                raise ValueError("expected nonempty statement and proof strings")
        except (OSError, ValueError) as exc:
            result.update(status="malformed_proposal", error=str(exc))
            err.write((str(exc) + "\n").encode("utf-8"))
            return result

        command = [
            sys.executable, str(Path(__file__).with_name("submit.py").resolve()), str(proposal),
            "--project-dir", str(project), "--problem-id", problem_id, "--keep-under", str(job_dir),
            "--codex-bin", args.codex_bin, "--codex-route", args.codex_route,
            "--model", args.model, "--effort", args.effort, "--timeout", str(args.timeout),
        ]
        try:
            returncode, deadline_hit = wait_for_submit(command, out, err, args.timeout)
        except OSError as exc:
            result.update(status="error", error=str(exc))
            err.write((str(exc) + "\n").encode("utf-8"))
            return result

    result["returncode"] = returncode
    result["status"] = evaluate_submission(result, returncode, deadline_hit)
    result["local_reports"] = local_reports(job_dir)
    return result


def main():
    args = parse_args()
    try:
        args.work_dir.mkdir(parents=True, exist_ok=True)
        batch_dir = Path(tempfile.mkdtemp(prefix="danus-batch-", dir=args.work_dir.resolve()))
    except OSError as exc:
        print(f"Could not create batch directory: {exc}", file=sys.stderr)
        return 2
    with ThreadPoolExecutor(max_workers=min(args.jobs, len(args.proposals))) as executor:
        jobs = [executor.submit(run_one, args, batch_dir, index, proposal.absolute())
                for index, proposal in enumerate(args.proposals, start=1)]
        results = [job.result() for job in jobs]

    summary = json.dumps({"batch_dir": str(batch_dir), "results": results}, ensure_ascii=False,
                         indent=2)
    with (batch_dir / "summary.json").open("x", encoding="utf-8") as output:
        output.write(summary + "\n")
    print(summary)
    statuses = {result["status"] for result in results}
    if statuses == {"accepted"}:
        return 0
    return 1 if statuses <= {"accepted", "wrong"} else 2


if __name__ == "__main__":
    sys.exit(main())
