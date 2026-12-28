---
title: "Discovery - 0000005-app-project-and-icon"
summary: "Raw discovery findings for the app project and icon."
---
# Discovery - 0000005-app-project-and-icon

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds four features |
| Git pre-flight | `feat/0000005-app-project-and-icon`, cut from `origin/main` at f6256f1 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.4.0`
- Prior features (`plan/_archive/`): 0000001 to 0000004
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0007
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- `make-app.sh` writes `Info.plist` as text. The bundle has no icon and no entitlements.
- The bundle ID exists already, from ADR-0003.
- XcodeGen isn't on this Mac. Xcode 27.3 is.
- Xcode 16 and later read a folder into a target, so a short project file is enough.
- `src/spacious` compiles through `Package.swift` too, so new files there need a place in its `exclude` list.
