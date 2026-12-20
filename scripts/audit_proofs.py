#!/usr/bin/env python3

"""Verify registered Lean theorem modules and axiom policies."""

import json
import re
import subprocess
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
REGISTRY = ROOT / "scripts" / "proof_registry.json"

THEOREM_PATTERN = re.compile(
    r"^\s*theorem\s+([^\s(:]+)",
    re.MULTILINE,
)

AXIOM_PATTERN = re.compile(
    r"'([^']+)'\s+"
    r"(does not depend on any axioms|"
    r"depends on axioms:\s*\[([^\]]*)\])"
)


def fail(message):
    raise SystemExit(f"FAIL: {message}")


def audit_module(module):
    relative_path = module["path"]
    source = ROOT / relative_path

    expected = module["expected_theorems"]
    allowed = set(module["allowed_axioms"])

    if not source.is_file():
        fail(f"Missing module: {relative_path}")

    declarations = THEOREM_PATTERN.findall(
        source.read_text(encoding="utf-8")
    )

    if len(declarations) != expected:
        fail(
            f"{relative_path}: expected {expected} "
            f"theorems, found {len(declarations)}."
        )

    if len(set(declarations)) != expected:
        fail(f"Duplicate theorem names in {relative_path}")

    print(f"\n========== {module['name']} ==========")
    print(f"Source: {relative_path}")
    print(f"Expected theorems: {expected}")

    result = subprocess.run(
        [
            "lake",
            "env",
            "lean",
            "-DwarningAsError=true",
            relative_path,
        ],
        cwd=ROOT,
        text=True,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
    )

    print(result.stdout, end="")

    if result.returncode != 0:
        fail(f"Lean verification failed: {relative_path}")

    reports = AXIOM_PATTERN.findall(result.stdout)

    if len(reports) != expected:
        fail(
            f"{relative_path}: expected {expected} "
            f"axiom reports, found {len(reports)}."
        )

    reported_names = [
        name.rsplit(".", 1)[-1]
        for name, _, _ in reports
    ]

    if Counter(reported_names) != Counter(declarations):
        fail(f"Theorem and axiom report mismatch: {relative_path}")

    axiom_free = 0

    for name, _, raw_axioms in reports:
        axioms = {
            item.strip()
            for item in raw_axioms.split(",")
            if item.strip()
        }

        unexpected = axioms - allowed

        if unexpected:
            fail(
                f"{name}: unexpected axioms "
                f"{sorted(unexpected)}"
            )

        if not axioms:
            axiom_free += 1

    print(f"PASS: {expected} theorem reports verified.")
    print(f"PASS: {axiom_free} axiom-free theorems.")

    return expected, axiom_free


def main():
    registry = json.loads(
        REGISTRY.read_text(encoding="utf-8")
    )

    modules = registry["modules"]

    registered = [module["path"] for module in modules]

    if len(registered) != len(set(registered)):
        fail("Duplicate module registration.")

    registered = set(registered)

    for source in (ROOT / "FormalMathematics").rglob("*.lean"):
        relative_path = source.relative_to(ROOT).as_posix()

        declarations = THEOREM_PATTERN.findall(
            source.read_text(encoding="utf-8")
        )

        if declarations and relative_path not in registered:
            fail(f"Unregistered theorem module: {relative_path}")

    totals = Counter()
    total_axiom_free = 0

    for module in modules:
        count, axiom_free = audit_module(module)

        totals[module["category"]] += count
        total_axiom_free += axiom_free

    print("\n========== PROOF AUDIT SUMMARY ==========")
    print(f"Registered modules: {len(modules)}")
    print(f"Environment theorems: {totals['environment']}")
    print(f"Portfolio theorems: {totals['portfolio']}")
    print(f"Total audited theorems: {sum(totals.values())}")
    print(f"Axiom-free theorems: {total_axiom_free}")
    print("PASS: ALL REGISTERED PROOFS VERIFIED")


if __name__ == "__main__":
    main()
