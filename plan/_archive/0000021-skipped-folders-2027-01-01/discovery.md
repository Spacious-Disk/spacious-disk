---
title: "Discovery - 0000021-skipped-folders"
summary: "Raw discovery findings for list the skipped folders."
---
# Discovery - 0000021-skipped-folders

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000021-skipped-folders`, cut from `origin/main` at f0406f0 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.18.0`
- Prior features (`plan/_archive/`): 0000001 to 0000020
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0021
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- A scan of Macintosh HD skipped 1,049 folders, and the notice shows only the number.
- `contentsOfDirectory` throws an error that holds the POSIX code.
- macOS gives `EPERM` for a privacy block and `EACCES` for a closed folder.
