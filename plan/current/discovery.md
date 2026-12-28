---
title: "Discovery - 0000010-smart-suggestions"
summary: "Raw discovery findings for the suggestions view."
---
# Discovery - 0000010-smart-suggestions

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000010-smart-suggestions`, cut from `origin/main` at 44ec484 |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.9.0`
- Prior features (`plan/_archive/`): 0000001 to 0000009
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0012
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- The handoff notes name five groups: caches, old downloads, Xcode build data, iPhone and iPad backups, and `node_modules` folders.
- Four groups have a fixed place in the home folder. A `node_modules` folder can sit anywhere.
- A global `node_modules` folder has no `package.json` beside it, and `npm install` can't bring it back.
- A download can keep the old date that its server gave it. macOS also stores the date when the file arrived.
- A backup exists only once, so its removal can lose data.
