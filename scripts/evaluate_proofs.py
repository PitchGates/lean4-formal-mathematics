#!/usr/bin/env python3

"""Reproducible evaluation of synthetic Lean proof candidates."""

import argparse
import csv
import hashlib
import json
import re
import subprocess
import sys

from collections import Counter
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]

EVALUATION = ROOT / "Evaluation"

REGISTRY = EVALUATION / "evaluation_registry.json"

ALLOWED_AXIOMS = {
    "propext",
    "Classical.choice",
    "Quot.sound"
}

CATEGORIES = {
    "mathematical_reasoning",
    "missing_hypotheses",
    "type_elaboration",
    "tactic_application",
    "incomplete_proof",
    "semantic_failure"
}

AXIOM_PATTERN = re.compile(
    r"'([^']+)'\s+"
    r"(does not depend on any axioms|"
    r"depends on axioms:\s*\[([^\]]*)\])"
)

ERROR_PATTERN = re.compile(
    r"\berror(?:\([^)\n]+\))?:"
)

INCOMPLETE_PATTERN = re.compile(
    r"\b(sorry|admit|sorryAx)\b"
)


def require(condition, message):

    if not condition:
        raise RuntimeError(message)


def sha256(path):

    return hashlib.sha256(
        path.read_bytes()
    ).hexdigest()


def compile_lean(path):

    result = subprocess.run(
        [
            "lake", "env", "lean",
            "-DwarningAsError=true",
            str(path.relative_to(ROOT))
        ],
        cwd=ROOT,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
        timeout=180
    )

    output = result.stdout

    success = (
        result.returncode == 0
        and not ERROR_PATTERN.search(output)
        and "warning:" not in output
    )

    return {
        "success": success,
        "returncode": result.returncode,
        "output": output
    }


def audit_axioms(output, expected_name):

    reports = AXIOM_PATTERN.findall(output)

    require(
        len(reports) == 1,
        f"Expected one axiom report for {expected_name}"
    )

    name, _, dependencies = reports[0]

    require(
        name == expected_name,
        f"Unexpected declaration: {name}"
    )

    axioms = {
        value.strip()
        for value in dependencies.split(",")
        if value.strip()
    }

    require(
        axioms <= ALLOWED_AXIOMS,
        f"Unauthorized axioms: {axioms - ALLOWED_AXIOMS}"
    )

    return sorted(axioms)


def validate_registry():

    data = json.loads(
        REGISTRY.read_text(encoding="utf-8")
    )

    cases = data["cases"]

    require(
        data["dataset_type"] == "synthetic_ai_assisted",
        "Incorrect dataset provenance"
    )

    require(
        data["expected_cases"] == 30,
        "Incorrect expected case count"
    )

    require(
        len(cases) == 30,
        "Registry must contain exactly 30 cases"
    )

    expected_ids = {
        f"E{i:03d}" for i in range(1, 31)
    }

    require(
        {case["id"] for case in cases} == expected_ids,
        "Missing or duplicate case identifiers"
    )

    counts = Counter(
        case["category"] for case in cases
    )

    require(
        set(counts) == CATEGORIES,
        "Incorrect category distribution"
    )

    require(
        all(count == 5 for count in counts.values()),
        "Each category must contain five cases"
    )

    registered_files = set()

    for case in cases:

        cid = case["id"]

        semantic = (
            case["category"] == "semantic_failure"
        )

        folder = (
            "SemanticFailures"
            if semantic
            else "InvalidProofs"
        )

        expected_paths = {
            "candidate_path":
                f"Evaluation/{folder}/{cid}.lean",
            "corrected_path":
                f"Evaluation/CorrectedProofs/{cid}.lean",
            "case_document":
                f"Evaluation/Cases/{cid}.md"
        }

        for key, expected_path in expected_paths.items():

            require(
                case[key] == expected_path,
                f"{cid}: Incorrect {key}"
            )

            path = ROOT / expected_path

            require(
                path.is_file(),
                f"{cid}: Missing {path}"
            )

            require(
                path.resolve().is_relative_to(
                    EVALUATION.resolve()
                ),
                f"{cid}: Path escapes evaluation directory"
            )

            require(
                expected_path not in registered_files,
                f"{cid}: Duplicate registered file"
            )

            registered_files.add(expected_path)

        require(
            case["expected_strict_compilation"] is semantic,
            f"{cid}: Inconsistent compilation expectation"
        )

        require(
            case["expected_verdict"] == "REJECT",
            f"{cid}: Unexpected verdict label"
        )

        require(
            case["provenance"] == "synthetic_ai_assisted",
            f"{cid}: Incorrect provenance"
        )

        require(
            case["expected_reference_theorem"]
            == f"Evaluation.{cid}.Reference.corrected",
            f"{cid}: Incorrect reference declaration"
        )

        if semantic:

            require(
                case["expected_statement_fidelity"] == "FAIL",
                f"{cid}: Missing semantic rejection label"
            )

        require(
            bool(case["diagnosis"].strip()),
            f"{cid}: Missing diagnosis"
        )

    actual_files = set()

    for folder in (
        "InvalidProofs",
        "SemanticFailures",
        "CorrectedProofs",
        "Cases"
    ):

        suffix = "*.md" if folder == "Cases" else "*.lean"

        actual_files.update(
            str(path.relative_to(ROOT))
            for path in (EVALUATION / folder).glob(suffix)
        )

    require(
        actual_files == registered_files,
        "Registry and dataset files do not match"
    )

    return sorted(cases, key=lambda case: case["id"])


def evaluate_case(case):

    cid = case["id"]

    candidate_path = ROOT / case["candidate_path"]
    reference_path = ROOT / case["corrected_path"]
    document_path = ROOT / case["case_document"]

    reference_source = reference_path.read_text(
        encoding="utf-8"
    )

    require(
        not INCOMPLETE_PATTERN.search(reference_source),
        f"{cid}: Incomplete reference proof"
    )

    reference = compile_lean(reference_path)

    require(
        reference["success"],
        f"{cid}: Reference verification failed\n"
        + reference["output"]
    )

    reference_axioms = audit_axioms(
        reference["output"],
        case["expected_reference_theorem"]
    )

    candidate = compile_lean(candidate_path)

    expected = case["expected_strict_compilation"]

    require(
        candidate["success"] == expected,
        f"{cid}: Unexpected candidate outcome\n"
        + candidate["output"]
    )

    candidate_axioms = None

    if candidate["success"]:

        candidate_axioms = audit_axioms(
            candidate["output"],
            f"Evaluation.{cid}.Candidate.candidate"
        )

        require(
            not INCOMPLETE_PATTERN.search(
                candidate_path.read_text(encoding="utf-8")
            ),
            f"{cid}: Incomplete semantic candidate"
        )

        rejection_reason = "documented_semantic_failure"

    else:

        require(
            candidate["returncode"] > 0,
            f"{cid}: Abnormal compiler termination"
        )

        require(
            ERROR_PATTERN.search(candidate["output"]),
            f"{cid}: Missing compiler error diagnostic"
        )

        rejection_reason = "strict_compilation_failure"

    print(
        f"PASS: {cid} | "
        f"{case['category']} | "
        f"{rejection_reason} | "
        "reference verified",
        flush=True
    )

    return {
        "id": cid,
        "category": case["category"],
        "title": case["title"],
        "expected_candidate_compilation": expected,
        "observed_candidate_compilation":
            candidate["success"],
        "candidate_returncode":
            candidate["returncode"],
        "candidate_axioms": candidate_axioms,
        "candidate_diagnostics": candidate["output"],
        "reference_verified": True,
        "reference_axioms": reference_axioms,
        "reference_diagnostics": reference["output"],
        "statement_fidelity_label":
            case["expected_statement_fidelity"],
        "statement_fidelity_source":
            "documented_specification",
        "verdict": "REJECT",
        "rejection_reason": rejection_reason,
        "expected_outcome_observed": True,
        "diagnosis": case["diagnosis"],
        "candidate_sha256": sha256(candidate_path),
        "reference_sha256": sha256(reference_path),
        "document_sha256": sha256(document_path)
    }


def write_reports(results, report_dir):

    report_dir.mkdir(
        parents=True,
        exist_ok=True
    )

    strict = sum(
        row["rejection_reason"]
        == "strict_compilation_failure"
        for row in results
    )

    semantic = sum(
        row["rejection_reason"]
        == "documented_semantic_failure"
        for row in results
    )

    axiom_free = sum(
        not row["reference_axioms"]
        for row in results
    )

    require(strict == 25, "Incorrect strict rejection count")

    require(
        semantic == 5,
        "Incorrect semantic rejection count"
    )

    require(
        len(results) == 30,
        "Incomplete evaluation results"
    )

    summary = {
        "dataset_type": "synthetic_ai_assisted",
        "lean_toolchain": (
            ROOT / "lean-toolchain"
        ).read_text().strip(),
        "registry_sha256": sha256(REGISTRY),
        "dependency_manifest_sha256":
            sha256(ROOT / "lake-manifest.json"),
        "total_cases": len(results),
        "verified_reference_proofs": len(results),
        "axiom_free_reference_proofs": axiom_free,
        "strict_candidate_rejections": strict,
        "documented_semantic_rejections": semantic,
        "expected_outcomes_observed": len(results),
        "unexpected_outcomes": 0,
        "unauthorized_reference_axioms": 0,
        "expected_outcome_agreement": 1.0,
        "semantic_labels_automatically_inferred": False,
        "independent_model_benchmark": False
    }

    json_path = report_dir / "evaluation_results.json"

    json_path.write_text(
        json.dumps(
            {
                "schema_version": 1,
                "summary": summary,
                "results": results
            },
            indent=2,
            ensure_ascii=False
        ) + "\n",
        encoding="utf-8"
    )

    fields = [
        "id",
        "category",
        "title",
        "expected_candidate_compilation",
        "observed_candidate_compilation",
        "reference_verified",
        "statement_fidelity_label",
        "verdict",
        "rejection_reason",
        "expected_outcome_observed",
        "candidate_sha256",
        "reference_sha256"
    ]

    with (report_dir / "evaluation_results.csv").open(
        "w",
        encoding="utf-8",
        newline=""
    ) as handle:

        writer = csv.DictWriter(
            handle,
            fieldnames=fields,
            extrasaction="ignore"
        , lineterminator="\n")

        writer.writeheader()
        writer.writerows(results)

    markdown = [
        "# Synthetic Mathematical Proof Evaluation Results",
        "",
        "| Metric | Result |",
        "|---|---:|"
    ]

    for key, value in summary.items():

        if isinstance(value, int) and not isinstance(value, bool):

            markdown.append(
                f"| {key.replace('_', ' ').title()} | {value} |"
            )

    markdown.extend([
        "",
        "## Interpretation",
        "",
        "All expected outcomes were observed for the revised",
        "synthetic dataset. Semantic rejection labels are",
        "documented specification-based judgments, not",
        "automatically inferred semantic classifications.",
        "",
        "These results are not a measurement of AI model accuracy.",
        ""
    ])

    (report_dir / "SUMMARY.md").write_text(
        "\n".join(markdown),
        encoding="utf-8"
    )

    print()
    print("========== EVALUATION SUMMARY ==========")

    for key, value in summary.items():
        print(f"{key}: {value}")

    print()
    print(f"Reports generated: {report_dir}")


def main():

    parser = argparse.ArgumentParser()

    parser.add_argument(
        "--report-dir",
        type=Path,
        default=EVALUATION / "Reports"
    )

    args = parser.parse_args()

    print("========== SYNTHETIC PROOF EVALUATION ==========")

    cases = validate_registry()

    print("PASS: Dataset registry validated.")

    results = []

    failures = []

    for case in cases:

        try:
            results.append(evaluate_case(case))

        except (RuntimeError, subprocess.TimeoutExpired) as exc:

            failures.append(case["id"])

            print(
                f"FAIL: {case['id']}: {exc}",
                file=sys.stderr
            )

    require(
        not failures,
        f"Unexpected evaluation failures: {failures}"
    )

    write_reports(results, args.report_dir)

    print("PASS: ALL 30 EVALUATION CASES VERIFIED")


if __name__ == "__main__":

    try:
        main()

    except (
        RuntimeError,
        OSError,
        ValueError,
        KeyError
    ) as exc:

        print(f"FAIL: {exc}", file=sys.stderr)

        sys.exit(1)
