---
title: "Discovery - 0000003-scanner-unit-tests"
summary: "Raw discovery findings for the first unit tests."
---
# Discovery - 0000003-scanner-unit-tests

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds two features |
| Git pre-flight | `feat/0000003-scanner-unit-tests`, cut from `origin/main` at 8b66177 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.2.0`
- Prior features (`plan/_archive/`): 0000001-build-and-run and 0000002-component-docs
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0004
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- No test target exists. The pack layout puts tests in `src/spacious/tests`.
- `applyRemoval` lowers the count of the direct parent only. A scratch run confirmed it.
- `applyRemoval` lowers sizes for a path that no folder holds.
- An empty folder adds 0 to its parent's count, but its removal takes 1 away.
- An aggregate entry never changes after a removal, so its size stays too high.
- CI has no macOS job.
