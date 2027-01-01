---
title: "Discovery - 0000018-scan-memory"
summary: "Raw discovery findings for lower memory use in scans."
---
# Discovery - 0000018-scan-memory

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000018-scan-memory`, cut from `origin/main` at 2563c9f |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.15.0`
- Prior features (`plan/_archive/`): 0000001 to 0000017
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0018
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- A scan of Home kept 980,449 items and peaked at 1,653 MB, about 1.7 KB for each item.
- FileManager returns URLs that hold every value they read. Each kept item held one of them.
- Nothing freed the temporary objects of a folder until the scan ended.
- A trial of the change peaked at 528 MB on the same folder, in about the same time.
