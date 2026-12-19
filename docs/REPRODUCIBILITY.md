# Reproducibility Guide

## 1. Prerequisites

- Linux or another compatible environment
- Git
- Elan
- Bash
- Python 3
- Internet access for initial dependency installation

No GPU, CUDA, Conda, or external Python packages are required.

## 2. Pinned Toolchain

Lean version:

    leanprover/lean4:v4.37.1

Mathlib release:

    v4.37.1

Mathlib commit:

    58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf

The complete dependency revision manifest is stored in:

    lake-manifest.json

## 3. Environment Reconstruction

After obtaining the repository and installing Elan,
execute from the project root:

    elan toolchain install leanprover/lean4:v4.37.1

    lean --version
    lake --version

    lake exe cache get
    lake build

    ./scripts/verify.sh

Avoid running lake update unnecessarily because it may
change dependency resolution and the manifest.

## 4. Development Environment

Visual Studio Code with the official Lean 4 extension
is recommended for interactive theorem development.

Extension identifier:

    leanprover.lean4

Remote SSH development is supported but not required.

## 5. PATH Configuration

Ensure that Elan executables are accessible:

    export PATH="$HOME/.elan/bin:$PATH"

## 6. Verification

Execute the master verification script:

    ./scripts/verify.sh

Successful execution ends with:

    PASS: ALL VERIFICATION CHECKS COMPLETED

## 7. Reproducibility Boundaries

The project has been verified in its original Ubuntu
development environment.

Independent reconstruction from a fresh repository clone
and GitHub-hosted continuous integration remain pending.

The project uses precompiled Mathlib caches to reduce
dependency compilation time.

## Cloud Reproducibility Confirmation

On 2026-12-20, the initial project commit successfully
passed GitHub Actions continuous integration on a
GitHub-hosted Ubuntu runner.

This confirms successful project reconstruction,
compilation, and automated verification outside the
original development server.

The verification record is documented in VERIFICATION.md.
