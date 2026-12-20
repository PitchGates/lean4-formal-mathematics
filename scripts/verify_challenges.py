#!/usr/bin/env python3

"""Strict verification of formal mathematical challenge solutions."""

import json
import re
import subprocess
import sys

from collections import Counter
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]

CHALLENGES = ROOT / "ProofChallenges"
PROBLEMS = CHALLENGES / "Problems"
SOLUTIONS = CHALLENGES / "ReferenceSolutions"
REGISTRY = CHALLENGES / "challenge_registry.json"

ALLOWED_AXIOMS = {
    "propext",
    "Classical.choice",
    "Quot.sound",
}

EXPECTED_COUNT = 20

REPORT_PATTERN = re.compile(
    r"'([^']+)'\s+"
    r"(does not depend on any axioms|"
    r"depends on axioms:\s*\[([^\]]*)\])"
)

THEOREM_PATTERN = re.compile(
    r"^\s*theorem\s+([^\s(:]+)",
    re.MULTILINE,
)

INCOMPLETE_PATTERN = re.compile(
    r"\b(sorry|admit|sorryAx)\b"
)


def require(condition, message):

    if not condition:
        raise RuntimeError(message)


def main():

    print("=" * 60)
    print(" FORMAL PROOF CHALLENGE VERIFICATION")
    print("=" * 60)

    registry = json.loads(
        REGISTRY.read_text(encoding="utf-8")
    )["challenges"]

    expected = {
        item["theorem"]
        for item in registry
    }

    require(
        len(registry) == EXPECTED_COUNT,
        "Unexpected registry size.",
    )

    require(
        len(expected) == EXPECTED_COUNT,
        "Duplicate theorem names in registry.",
    )

    expected_ids = {
        f"C{i:03d}"
        for i in range(1, EXPECTED_COUNT + 1)
    }

    registered_ids = {
        name.rsplit(".", 1)[-1].upper()
        for name in expected
    }

    require(
        registered_ids == expected_ids,
        "Unexpected challenge identifiers.",
    )

    problem_files = sorted(PROBLEMS.glob("*.md"))

    require(
        {path.stem for path in problem_files}
        == expected_ids,
        "Problem documents do not match registry.",
    )

    for path in problem_files:

        require(
            bool(path.read_text(encoding="utf-8").strip()),
            f"Empty problem document: {path.name}",
        )

    print(f"PASS: {len(problem_files)} problem documents.")

    modules = sorted(SOLUTIONS.glob("*.lean"))

    require(
        len(modules) == 7,
        "Expected seven reference solution modules.",
    )

    declared = []

    for source in modules:

        content = source.read_text(encoding="utf-8")

        require(
            not INCOMPLETE_PATTERN.search(content),
            f"Incomplete proof marker: {source.name}",
        )

        declared.extend(
            THEOREM_PATTERN.findall(content)
        )

    expected_short_names = Counter(
        name.rsplit(".", 1)[-1]
        for name in expected
    )

    require(
        Counter(declared) == expected_short_names,
        "Lean declarations do not match registry.",
    )

    print("PASS: All theorem declarations match registry.")
    print("PASS: No incomplete proof markers.")

    verified = set()
    axiom_free = 0
    axiom_usage = Counter()

    for source in modules:

        relative = source.relative_to(ROOT)

        print()
        print(f"========== {relative} ==========")

        result = subprocess.run(
            [
                "lake",
                "env",
                "lean",
                "-DwarningAsError=true",
                str(relative),
            ],
            cwd=ROOT,
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            text=True,
            check=False,
        )

        output = result.stdout

        print(output, end="")

        require(
            result.returncode == 0,
            f"Strict compilation failed: {relative}",
        )

        require(
            "warning:" not in output
            and "error:" not in output,
            f"Compiler diagnostic: {relative}",
        )

        reports = REPORT_PATTERN.findall(output)

        local_declarations = Counter(
            THEOREM_PATTERN.findall(
                source.read_text(encoding="utf-8")
            )
        )

        local_reports = Counter(
            name.rsplit(".", 1)[-1]
            for name, _, _ in reports
        )

        require(
            local_reports == local_declarations,
            f"Missing or duplicate axiom reports: {relative}",
        )

        for name, _, dependencies in reports:

            require(
                name in expected,
                f"Unregistered theorem: {name}",
            )

            require(
                name not in verified,
                f"Duplicate verification: {name}",
            )

            axioms = {
                value.strip()
                for value in dependencies.split(",")
                if value.strip()
            }

            require(
                axioms <= ALLOWED_AXIOMS,
                f"Unauthorized axioms in {name}: "
                f"{axioms - ALLOWED_AXIOMS}",
            )

            verified.add(name)
            axiom_usage.update(axioms)

            if not axioms:
                axiom_free += 1

        print(
            f"PASS: {len(reports)} reference proofs verified."
        )

    require(
        verified == expected,
        f"Missing proofs: {expected - verified}",
    )

    print()
    print("========== CHALLENGE VERIFICATION SUMMARY ==========")

    print(f"Problem documents: {len(problem_files)}")
    print(f"Reference solution modules: {len(modules)}")
    print(f"Verified challenge proofs: {len(verified)}/20")
    print(f"Axiom-free challenge proofs: {axiom_free}")

    print("Unauthorized axioms: 0")
    print("Incomplete proof dependencies: 0")
    print("Compiler warnings: 0")
    print("Compiler errors: 0")

    print()
    print("Standard axiom usage:")

    for axiom, count in sorted(axiom_usage.items()):
        print(f"  {axiom}: {count}")

    print()
    print("PASS: ALL CHALLENGE PROOFS VERIFIED")


if __name__ == "__main__":

    try:
        main()

    except (
        RuntimeError,
        OSError,
        ValueError,
        KeyError,
        TypeError,
    ) as exc:

        print(f"FAIL: {exc}", file=sys.stderr)
        sys.exit(1)
