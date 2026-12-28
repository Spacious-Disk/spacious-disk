---
title: "Discovery - 0000011-menu-commands"
summary: "Raw discovery findings for the menu commands."
---
# Discovery - 0000011-menu-commands

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000011-menu-commands`, cut from `origin/main` at e860aac |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.10.0`
- Prior features (`plan/_archive/`): 0000001 to 0000010
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0013
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- The shortcuts live on buttons in four views, so the menu bar doesn't show them.
- `onDeleteCommand` reacts to the Delete key and not to `⌘⌫`.
- SwiftUI gives a menu the state of the front window through focused values.
