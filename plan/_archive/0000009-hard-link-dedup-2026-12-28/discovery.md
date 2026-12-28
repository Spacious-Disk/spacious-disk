---
title: "Discovery - 0000009-hard-link-dedup"
summary: "Raw discovery findings for the hard link count."
---
# Discovery - 0000009-hard-link-dedup

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000009-hard-link-dedup`, cut from `origin/main` at 443bf0a |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.8.0`
- Prior features (`plan/_archive/`): 0000001 to 0000008
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0011
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- A hard link gives one file a second name. Both names point to the same blocks on the disk.
- The scan adds the size for each name, so a total can be too high.
- One scan of Macintosh HD covers two volumes, so a file number alone can repeat.
- `linkCount` tells which files have more than one name, so most files need no extra work.
