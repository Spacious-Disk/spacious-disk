# Security Report - 0000001-build-and-run

**Feature:** 0000001-build-and-run
**Version:** 0.1.0

## Summary

**Overall Risk Assessment:** low
**Components Reviewed:** spacious
**Review Scope:** code review, dependency audit, and threat model

## Findings

| ID | Severity | Category | Component | Description | Recommendation | Status |
|----|----------|----------|-----------|-------------|----------------|--------|
| S-001 | low | config | spacious | `scripts/make-app.sh` signs ad hoc, so macOS cannot verify the author | The human signs with a Developer ID before a public download | accepted |
| S-002 | low | data-exposure | spacious | The app has no sandbox and reads any folder the user can read | Keep results in memory and add no network code | accepted |
| S-003 | informational | config | spacious | `scripts/make-app.sh` removes its old bundle with `rm -rf` on a fixed path under `build/` | None. The path takes no input | mitigated |

## Coverage

- Injection points: none. The app builds no query, template, or shell command from file names.
- Credential handling: a pattern scan of the branch found no secret.
- Path traversal: the scanner skips symbolic links and mounted volumes.
- Removal: `src/spacious/Model/ScanModel.swift:160` is the only removal call, and it uses the Trash.

## Dependency Audit

The package has no third-party dependency.

## Risk Register Check

- R-001 stays open for the human's visual check.
- R-002 has its mitigation in `README.md`.
- R-003 has its mitigation in ADR-0003.
