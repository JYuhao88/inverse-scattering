"""Submit one proof proposal through Danus's native worker MCP gateway."""

import argparse
import asyncio
from contextlib import contextmanager, suppress
import json
import os
from pathlib import Path
import shutil
import signal
import socket
import subprocess
import sys
import tempfile
import time
from urllib.request import ProxyHandler, build_opener
from uuid import uuid4


VERIFIER_SKILLS = (
    "verify-sequential-statements",
    "check-referenced-statements",
    "synthesize-verification-report",
)


def provision_verifier_home(work, project, problem_id):
    from danus.execution.layout import repo_root

    # The verifier resolves citations relative to its isolated working directory.
    # Copy the mathematical inputs only. A symlink to the live project would
    # let a verifier accidentally mutate the graph it is supposed to check.
    if not problem_id or Path(problem_id).name != problem_id or problem_id == "..":
        raise ValueError("expected a single project name")
    graph = project / "fact_graph"
    snapshot = work / "runtime" / "projects" / problem_id / "fact_graph"
    (snapshot / "facts").mkdir(parents=True)
    for fact in (graph / "facts").glob("*.md"):
        if fact.is_file() and not fact.is_symlink():
            shutil.copyfile(fact, snapshot / "facts" / fact.name)
    if (graph / "glossary.json").is_file():
        shutil.copyfile(graph / "glossary.json", snapshot / "glossary.json")
    glossary = Path("danus/core/glossary_global.json")
    if (repo_root() / glossary).is_file():
        (work / glossary).parent.mkdir(parents=True)
        shutil.copyfile(repo_root() / glossary, work / glossary)

    agents = repo_root() / "agents"
    contract = (agents / "contracts" / "verifier.md").read_text(encoding="utf-8")
    source = agents / "skills" / "verify"
    target = work / ".agents" / "skills"
    for name in VERIFIER_SKILLS:
        if not (source / name / "SKILL.md").is_file():
            raise FileNotFoundError(f"Danus verifier skill missing: {source / name / 'SKILL.md'}")
    for name in VERIFIER_SKILLS:
        shutil.copytree(source / name, target / name)
    skill_paths = "\n".join(
        f"{number}. `.agents/skills/{name}/SKILL.md`"
        for number, name in enumerate(VERIFIER_SKILLS, 1)
    )
    local_paths = (
        "## Local skill files\n\n"
        "Read these files from the current working directory and follow them in order.\n\n"
        f"{skill_paths}\n\n"
    )
    (work / "AGENTS.md").write_text(local_paths + contract, encoding="utf-8")


def parse_args():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("proposal", type=Path, help="JSON arguments for fact_submit")
    parser.add_argument("--project-dir", required=True, type=Path,
                        help="existing Danus project root (the parent of fact_graph)")
    parser.add_argument("--problem-id", required=True, help="stable problem ID to store on facts")
    parser.add_argument("--author", help="worker attribution (default: unique route-tagged name)")
    parser.add_argument("--codex-bin", default="codex", help="Codex CLI executable")
    parser.add_argument("--codex-route", choices=("lb", "direct"), default="lb",
                        help="use the lb profile or run codex exec without a profile")
    parser.add_argument("--model", default="gpt-5.6-sol")
    parser.add_argument("--effort", default="medium")
    parser.add_argument("--timeout", type=int, default=240,
                        help="Codex verifier deadline in seconds (default: 240)")
    parser.add_argument("--keep-under", type=Path,
                        help="retain verifier files in a new subdirectory of this existing directory")
    args = parser.parse_args()
    if not args.project_dir.is_dir():
        parser.error("--project-dir must be an existing directory")
    if args.keep_under is not None and not args.keep_under.is_dir():
        parser.error("--keep-under must be an existing directory")
    if args.timeout <= 0:
        parser.error("--timeout must be positive")
    return args


def wait_for_verifier(process, port):
    url = f"http://127.0.0.1:{port}"
    opener = build_opener(ProxyHandler({}))
    deadline = time.monotonic() + 12
    while time.monotonic() < deadline:
        if process.poll() is not None:
            raise RuntimeError(f"local verifier exited with status {process.returncode}")
        try:
            with opener.open(f"{url}/health", timeout=0.5) as response:
                health = json.load(response)
            if (isinstance(health, dict) and health.get("status") == "ok"
                    and health.get("pid") == process.pid):
                return f"{url}/verify"
        except (OSError, ValueError):
            pass
        time.sleep(0.1)
    raise RuntimeError("local verifier startup timed out")


@contextmanager
def local_verifier(work, args, codex):
    provision_verifier_home(work, args.project_dir.resolve(), args.problem_id)
    with socket.socket() as reserve:
        reserve.bind(("127.0.0.1", 0))
        port = reserve.getsockname()[1]
    env = {
        **os.environ,
        "PATH": f"{Path(sys.executable).parent}{os.pathsep}{os.environ.get('PATH', '')}",
        "DANUS_CODEX_BIN": str(Path(__file__).with_name("codex-lb-adapter").resolve()),
        "SCATTERING_CODEX_BIN": codex,
        "SCATTERING_CODEX_ROUTE": args.codex_route,
        "DANUS_VERIFY_MODEL": args.model,
        "DANUS_VERIFY_EFFORT": args.effort,
        "CODEX_TIMEOUT_SECONDS": str(args.timeout),
        "VERIFY_AGENT_HOME": str(work),
        "VERIFIER_RESULTS_DIR": str(work / "results"),
        "VERIFY_HOST": "127.0.0.1",
        "VERIFY_PORT": str(port),
    }
    with (work / "service.log").open("w", encoding="utf-8") as log:
        process = subprocess.Popen([sys.executable, "-m", "danus.verify"], env=env,
                                   stdout=log, stderr=subprocess.STDOUT, start_new_session=True)
        try:
            yield wait_for_verifier(process, port)
        finally:
            with suppress(ProcessLookupError):
                os.killpg(process.pid, signal.SIGTERM)
            try:
                process.wait(timeout=5)
            except subprocess.TimeoutExpired:
                with suppress(ProcessLookupError):
                    os.killpg(process.pid, signal.SIGKILL)
                process.wait(timeout=5)


async def submit(proposal, project, problem_id, author, timeout, verify_url):
    from mcp import ClientSession, StdioServerParameters
    from mcp.client.stdio import stdio_client

    upstream = StdioServerParameters(
        command=sys.executable,
        args=["-m", "danus.gateway"],
        env={
            "DANUS_ROLE": "worker",
            "DANUS_PROJECT_DIR": str(project),
            "DANUS_PROBLEM_ID": problem_id,
            "DANUS_AUTHOR": author,
            "DANUS_VERIFY_URL": verify_url,
            "DANUS_VERIFY_TIMEOUT": str(timeout + 15),
            "NO_PROXY": ",".join(filter(None, [os.getenv("NO_PROXY"), "127.0.0.1"])),
        },
    )
    async with stdio_client(upstream) as (reader, writer):
        async with ClientSession(reader, writer) as mcp:
            await mcp.initialize()
            result = await mcp.call_tool("fact_submit", proposal)
    if getattr(result, "is_error", getattr(result, "isError", False)):
        raise RuntimeError("worker MCP gateway rejected the tool call")
    envelope = getattr(result, "structured_content", getattr(result, "structuredContent", None))
    if isinstance(envelope, dict) and "result" in envelope:
        envelope = envelope["result"]
    if envelope is None and result.content:
        envelope = json.loads(result.content[0].text)
    if not isinstance(envelope, dict) or not isinstance(envelope.get("accepted"), bool):
        raise RuntimeError("worker MCP gateway returned an unexpected result")
    return envelope


def run(args, work, proposal):
    from danus.core import FactGraph, GlobalMemory

    codex = shutil.which(args.codex_bin)
    if not codex:
        raise RuntimeError("Codex CLI was not found")
    project = args.project_dir.resolve()
    author = args.author or f"{args.codex_route}-submission-{uuid4().hex[:12]}"
    memory = GlobalMemory(project)
    prior = {trace.get("id") for trace in memory.read("verification")}
    with local_verifier(work, args, os.path.abspath(codex)) as verify_url:
        result = asyncio.run(asyncio.wait_for(
            submit(proposal, project, args.problem_id, author, args.timeout, verify_url),
            timeout=args.timeout + 30,
        ))
    fact_id = result.get("fact_id")
    accepted = result["accepted"]
    verdict = "correct" if accepted else result.get("verdict")
    stored = isinstance(fact_id, str) and FactGraph(project).exists(fact_id)
    verification = next((
        trace for trace in reversed(memory.read("verification"))
        if trace.get("id") not in prior and trace.get("author") == author
        and trace.get("claim") == proposal["statement"]
        and trace.get("verdict") == verdict and trace.get("fact_id") == fact_id
    ), None)
    output = {
        "gateway_result": result,
        "codex_route": args.codex_route,
        "fact_stored": stored,
        "verification_id": verification.get("id") if verification else None,
    }
    if args.keep_under is not None:
        output["verifier_dir"] = str(work)
    print(json.dumps(output, indent=2, ensure_ascii=False))
    if accepted:
        return 0 if stored and verification and not result.get("write_error") else 2
    return 1 if verdict == "wrong" and verification else 2


def main():
    args = parse_args()
    try:
        proposal = json.loads(args.proposal.read_text(encoding="utf-8"))
        if not isinstance(proposal, dict) or any(
            not isinstance(proposal.get(name), str) or not proposal[name].strip()
            for name in ("statement", "proof")
        ):
            raise ValueError("proposal must contain nonempty statement and proof strings")
        if args.keep_under is not None:
            work = Path(tempfile.mkdtemp(prefix="danus-verifier-", dir=args.keep_under.resolve()))
            print(f"Danus verifier files: {work}", file=sys.stderr)
            return run(args, work, proposal)
        with tempfile.TemporaryDirectory(prefix="danus-verifier-") as work:
            return run(args, Path(work), proposal)
    except Exception as exc:
        print(f"Danus submission failed: {exc or type(exc).__name__}", file=sys.stderr)
        return 2


if __name__ == "__main__":
    sys.exit(main())
