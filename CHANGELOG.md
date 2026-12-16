# Changelog

All notable changes to this template are recorded here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses [Semantic Versioning](https://semver.org/).

## [Unreleased]

### Fixed

- `init.sh` reads the owner and repository from a GitHub remote whose name contains a dot, instead of stopping with "OWNER is empty".

### Changed

- Dependabot takes nginx patch updates only, keeping the sample service on the stable line.
- The README links the stack templates, including template-flutter-package, and lists the projects built from them.

## [0.1.0] - 2026-12-15

### Added

- Project README skeleton, ADR template and first record, architecture, failure-modes, case-study and progress docs.
- CI: gitleaks history scan, Definition of Done check, Compose smoke test.
- Pre-commit: gitleaks, whitespace, YAML, merge-conflict, large-file and private-key checks.
- Makefile with `up`, `down`, `test`, `lint`, `bench`, `seed`.
- Sample Compose service with a health check.
- `scripts/init.sh` to fill in placeholders and remove itself.
