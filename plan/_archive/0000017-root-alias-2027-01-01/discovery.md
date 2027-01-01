---
title: "Discovery - 0000017-root-alias"
summary: "Raw discovery findings for the startup disk total."
---
# Discovery - 0000017-root-alias

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000017-root-alias`, cut from `origin/main` at 9a29f23 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.14.0`
- Prior features (`plan/_archive/`): 0000001 to 0000016
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0017
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- The app showed 805.94 GB on a disk of 494.33 GB. Half of it sat in `/.nofollow`.
- macOS lists `/.nofollow` in the top folder of the startup disk. It has the same device number and file number as `/`.
- macOS reports the path with a slash at the end, so a check by name can miss it.
- A separate count outside the app found 390.51 GB in files that the agent can read.
