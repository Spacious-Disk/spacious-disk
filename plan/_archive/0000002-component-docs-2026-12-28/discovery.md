---
title: "Discovery - 0000002-component-docs"
summary: "Raw discovery findings for the component manifest and docs."
---
# Discovery - 0000002-component-docs

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds 0000001-build-and-run |
| Git pre-flight | `feat/0000002-component-docs`, rebased onto `origin/main` at d7de4e0 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.1.0`
- Prior features (`plan/_archive/`): 0000001-build-and-run, 2026-12-27, made the app build and run
- Constraining ADRs (unless superseded): ADR-0001, ADR-0002, and ADR-0003
- Component / data-ownership map (`docs/`): none exists. This feature writes the first one.

## Source findings

- The app has one component, `spacious`, with 15 Swift files and no third-party dependency.
- `AppSettings.swift` names six `UserDefaults` keys. The app writes no other data of its own.
- `product.yml` already points at `src/spacious/component.yml`, which does not exist.
- `Package.swift` compiles `src/spacious`. Swift Package Manager warns about files there that it can't handle, so the manifest needs an `exclude` entry.
- `ScanModel` never sets its `failed` phase. `HANDOFF.md` section 7 says the same.
- `FileNode.applyRemoval` lowers the size of each ancestor. It lowers the item count of the direct parent only.
- `applyRemoval` also lowers sizes for a path that the tree no longer holds as its own node.
