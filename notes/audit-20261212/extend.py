"""Reconcile the bounded audit follow-up with receipts and the native ledger."""
import json
import re

from rebuild import HERE, LAST, PROJECT, REPO, ID, sha, proof_node, stable, structural_checks

END = "f7955e80c669b565"
RUNS = REPO / "experiments/danus/signed-runs"


def main():
    base = json.loads((HERE/"graph.js").read_text().removeprefix("const snapshot = ").rstrip(";\n"))
    ledger = [json.loads(line) for line in (PROJECT/"global_memory/verification.jsonl").read_text().splitlines()]
    keys = [r["id"] for r in ledger]
    rows = ledger[keys.index(LAST)+1:keys.index(END)+1]
    stored, errors = {}, []
    for pattern in ("pivot-*/**/receipt.json", "round1-*/**/receipt.json", "round2-*/**/receipt.json",
                    "round3-*/**/receipt.json", "round4-*/**/receipt.json", "round5-*/**/receipt.json",
                    "round6-*/**/receipt.json", "round7-*/**/receipt.json",
                    "round8-*/**/receipt.json", "round9-*/**/receipt.json",
                    "round10-*/**/receipt.json", "round11-*/**/receipt.json",
                    "round12-*/**/receipt.json", "round13-*/**/receipt.json",
                    "round14-*/**/receipt.json", "round15-*/**/receipt.json",
                    "round16-*/**/receipt.json", "round17-*/**/receipt.json",
                    "round18-*/**/receipt.json", "round19-*/**/receipt.json",
                    "round20-*/**/receipt.json", "round21-*/**/receipt.json",
                    "round22-*/**/receipt.json", "round23-*/**/receipt.json",
                    "round24-*/**/receipt.json", "round25-*/**/receipt.json",
                    "round26-*/**/receipt.json", "round27-*/**/receipt.json",
                    "round28-*/**/receipt.json", "round29-*/**/receipt.json",
                    "round30-*/**/receipt.json", "round31-*/**/receipt.json",
                    "round32-*/**/receipt.json", "round33-*/**/receipt.json",
                    "round34-*/**/receipt.json", "round35-*/**/receipt.json",
                    "round36-*/**/receipt.json", "round37-*/**/receipt.json",
                    "round38-*/**/receipt.json", "round39-*/**/receipt.json",
                    "round40-*/**/receipt.json", "round41-*/**/receipt.json",
                    "round42-*/**/receipt.json", "round43-*/**/receipt.json", "round44-*/**/receipt.json",
                    "round45-*/**/receipt.json", "round46-*/**/receipt.json",
                    "round47-*/**/receipt.json", "round48-*/**/receipt.json",
                    "round49-*/**/receipt.json", "round50-*/**/receipt.json",
                    "round51-*/**/receipt.json", "round52-*/**/receipt.json",
                    "round53-*/**/receipt.json", "round54-*/**/receipt.json",
                    "round55-*/**/receipt.json", "round56-*/**/receipt.json", "round57-*/**/receipt.json", "round58-*/**/receipt.json", "round59-*/**/receipt.json", "round60-*/**/receipt.json", "round61-*/**/receipt.json", "round62-*/**/receipt.json", "round63-*/**/receipt.json", "round64-*/**/receipt.json", "round65-*/**/receipt.json", "round66-*/**/receipt.json", "round67-*/**/receipt.json", "round68-*/**/receipt.json", "round69-*/**/receipt.json", "round70-*/**/receipt.json", "round71-*/**/receipt.json", "round72-*/**/receipt.json", "round73-*/**/receipt.json", "round74-*/**/receipt.json", "round75-*/**/receipt.json", "round76-*/**/receipt.json", "round77-*/**/receipt.json", "round78-*/**/receipt.json",
                    "round79-*/**/receipt.json", "round80-*/**/receipt.json", "round81-*/**/receipt.json", "round82-*/**/receipt.json", "round83-*/**/receipt.json", "round84-*/**/receipt.json", "round85-*/**/receipt.json", "round86-*/**/receipt.json",
                    "round87-*/**/receipt.json", "round88-*/**/receipt.json"):
        for receipt in RUNS.glob(pattern):
            detail = json.loads(receipt.read_text())
            if detail.get("verification_id") is None:
                assert detail["verdict"] == "error" and detail.get("fact_id") is None
                path = receipt.parent
                gateway = json.loads((path/"gateway.json").read_text())
                assert gateway.get("gateway_result", gateway)["accepted"] is False
                proposal = json.loads((path/"proposal.json").read_text())
                assert detail["predecessors"] == proposal["predecessors"]
                errors.append(dict(id=detail["run_id"], claim=proposal["statement"],
                                   review="网关错误，未入图", report=detail,
                                   parents=detail["predecessors"],
                                   archive="../../" + str(path.relative_to(REPO))))
                continue
            assert detail["verification_id"] not in stored
            stored[detail["verification_id"]] = (receipt.parent, detail)
    nodes, failures = [], []
    ids = {n["id"] for n in base["nodes"]}
    for row in rows:
        archive, info = stored[row["id"]]
        raw = json.loads((archive/"verification.jsonl").read_text())
        summary = json.loads((archive/"verification.json").read_text())
        assert raw == row and row["verification_report"] == summary["verification_report"]
        assert summary["verdict"] == row["verdict"] == info["verdict"]
        assert info.get("fact_id") == row["fact_id"] and info["predecessors"] == row["links"]["predecessors"]
        path = "../../" + str(archive.relative_to(REPO))
        if row["verdict"] == "correct":
            assert not row["write_error"] and row["fact_id"] not in ids
            ids.add(row["fact_id"])
            report = {stable(summary["verification_report"]): [(info["run_id"], "correct")]}
            node = proof_node(row, ids, report, len(base["nodes"])+len(nodes)+1)
            assert node["sha256"] == sha((archive/(node["id"]+".md")).read_bytes()) and node["hashOK"]
            node.update(archive=path, summary=summary["verification_report"]["summary"])
            nodes.append(node)
        else:
            failures.append(dict(id=row["id"], author=row["author"], date=row["timestamp_utc"],
                                 claim=row["claim"], parents=row["links"]["predecessors"],
                                 report=row["verification_report"], archive=path, runs=[info["run_id"]]))
    stats = structural_checks(base["nodes"] + nodes, len(base["nodes"]))
    assert not stats["laterParent"] and not stats["hashMismatch"]
    files = [REPO/"InverseScattering"/(stem+".lean") for stem in
             ("WallAccess", "DifferentialCore", "StationaryFactor",
              "TwoModeFirstStep", "TwoModeFluxSign", "TwoModeStrictDual", "TwoModeThreeSite",
              "TwoWallFluxTransfer", "TwoWallFluxVariance", "TwoWallQuadraticGap",
              "TwoWallDifferentialRank", "PressureRankLift", "AngularJetOrder", "AxialSourceBarrier",
              "InwardDiskJet", "QuarticGap", "TraceIdeal", "ChamberConductance", "ChamberThin",
              "ContactJetBarrier", "ShapeWitness", "ContactOrientation", "SpecularAccess",
              "NineFifths", "RadialResponse", "ComplexDirectionGap",
              "WindowResponse", "ResonantLatitude", "ResponseCircleTest", "DyadicFluxCover",
              "OutgoingPencil", "SheetBarrier", "ContactDiscriminant", "SeamConic", "EscapingPhase",
              "ContactPolynomial", "ContactCutoff", "PhaseSlice", "ContactExit",
              "PhaseCubic", "PhaseLockJet", "ContactPencil", "WallJetBudget", "ContactFiber", "ContactWidth", "FocalPencil",
              "RayJensen", "ThreeOriginShear", "AngularWallCorrection", "PolarOpticalBound",
              "AngularTraceJets", "CircularConeResidue", "AngularFilter", "BalancedCapacity", "PocketNodalCost",
              "AperturePolarization", "SpecularPhase", "RelativeSpectralFloor", "ApertureJetScale",
              "ConcentratedWall", "ExcavationMoments", "OneWallRigidity", "WallTransferKernel",
              "RadiationSkew", "TransverseRadiation", "SupportCapTransport", "AffineLayerRank", "ShellRankVariation",
              "LocalJetIsolation", "WaveMoment", "RadiationCertificate", "WallCertificateTransfer", "StressInertia", "WallMeasure", "OpticalCapacity", "SparseChannel", "PhaseExit", "SlabWork", "WallOrbit", "ApertureSupport", "AxialWork", "DyadicRadialMean", "StarTailMass", "HiddenMassDecay", "SignSwap", "PocketTransfer", "HermitianPencil", "KernelFaces", "CubicTransport", "DiagonalRigidity", "SectorTrace", "BalancedSign", "PhaseCapacityGap", "RadialCurrent", "NewtonTail", "ResonantCore", "MixedStress", "QuadraticProbes", "NodalTransfer", "CriticalShell", "PolarTransmission", "AngularSaturation", "ChamberSeparation", "CollarPressure", "PortPhaseSeparation", "MixedPressureGap", "AngularPhasePacking", "RigidFluxGram", "RealSphereLayer", "OrderedBranchSign", "VerticalReturnEnergy", "LiftedWallOrder")]
    files += [REPO/"experiments"/name for name in (
        "check_nine_fifths.py", "check_radius_two.py", "certify_window_axis.py",
        "certify_window_axis_integer.py", "certify_window_poles_near.py", "near_axis_table.py",
        "certify_window_annulus.py", "check_window_dyadic.py", "emit_flux_cover.py",
        "check_ball_199.py", "check_ball_bernstein.py", "check_ball_design.py",
        "check_window_triangle.py", "certify_window_measure.py", "search_window_lift.py",
        "round21_gap.py", "round21_radius.py", "round21_radius_integer.py", "round21_radius_ledger.py",
        "check_transverse_cone.py", "optical_capacity.py", "optical_density.py",
        "certify_measure_screen.py", "certify_measure_cells.py", "certify_measure_forward.py")]
    files += [REPO/"InverseScattering.lean", REPO/"notes"/"lean-roadmap.md", REPO/"README.md"]
    files += sorted(HERE.glob("*.md"))
    repo = []
    for f in files:
        body = f.read_text()
        imports = re.findall(r"(?m)^(?:public )?import (?:all )?(InverseScattering\.[\w.]+)", body)
        links = {m.replace(".", "/")+".lean" for m in imports}
        if f.suffix == ".md":
            for href in re.findall(r"\]\(([^)#\s]+)", body):
                if "://" in href or not href.endswith((".md", ".lean", ".json", ".log")):
                    continue
                target = (f.parent/href).resolve()
                if target.is_relative_to(REPO) and target.is_file():
                    links.add(str(target.relative_to(REPO)))
        repo.append(dict(file=str(f.relative_to(REPO)), tracked=True, sha256=sha(f.read_bytes()),
                         links=sorted(links),
                         ids=sorted(set(ID.findall(body)) & ids)))
    data = dict(nodes=nodes, failures=failures, repo=repo, stats=stats,
                errors=sorted(errors, key=lambda item: item["id"]))
    (HERE/"round.js").write_text("const followup = " + stable(data) + ";\n")
    print(stats["nodes"], "nodes,", stats["edges"], "edges,", len(nodes), "new,", len(failures), "rejections")


if __name__ == "__main__":
    main()
