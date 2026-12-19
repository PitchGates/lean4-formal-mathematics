#!/usr/bin/env python3

"""Verify Lake dependency revisions against the pinned manifest."""

import json
import subprocess
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
MANIFEST = ROOT / "lake-manifest.json"


def main():
    manifest = json.loads(MANIFEST.read_text())
    packages = manifest["packages"]
    packages_dir = ROOT / manifest.get(
        "packagesDir", ".lake/packages"
    )

    failures = []

    for package in packages:
        name = package["name"]
        expected = package["rev"]
        path = packages_dir / name

        try:
            actual = subprocess.check_output(
                ["git", "-C", str(path), "rev-parse", "HEAD"],
                text=True
            ).strip()

            if actual != expected:
                failures.append(name)
                print(f"FAIL: {name}")
                print(f"  Expected: {expected}")
                print(f"  Actual:   {actual}")
            else:
                print(f"PASS: {name:20} {actual}")

        except (subprocess.CalledProcessError, OSError):
            failures.append(name)
            print(f"FAIL: Cannot verify {name}")

    if failures:
        raise SystemExit(
            f"Dependency verification failed: {failures}"
        )

    print(f"PASS: All {len(packages)} dependencies verified.")


if __name__ == "__main__":
    main()
