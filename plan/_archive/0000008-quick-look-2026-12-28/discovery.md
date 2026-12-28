---
title: "Discovery - 0000008-quick-look"
summary: "Raw discovery findings for the quick look preview."
---
# Discovery - 0000008-quick-look

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000008-quick-look`, cut from `origin/main` at ab26bf0 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.7.0`
- Prior features (`plan/_archive/`): 0000001 to 0000007
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0010
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- SwiftUI has `quickLookPreview`, which opens the system panel for a list of files.
- `onKeyPress` gives the spacebar to the view that has the focus.
- Both result views already turn a selection into a list of items. The folder view leaves out the aggregate entry.
