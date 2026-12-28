---
title: "Discovery - 0000012-reduce-motion"
summary: "Raw discovery findings for the reduce motion support."
---
# Discovery - 0000012-reduce-motion

## Header (all modes)

| Field | Value |
|-------|-------|
| Adoption mode detected | `standard-iterative` |
| Detection signal | `plan/_archive/` holds the earlier features |
| Git pre-flight | `feat/0000012-reduce-motion`, cut from `origin/main` at 1dc98da |
| Skills inbox | `empty` |
| Track | `light` |

## Mode Findings

### Standard Iterative

- Current version (`docs/about.md`): `0.11.0`
- Prior features (`plan/_archive/`): 0000001 to 0000011
- Constraining ADRs (unless superseded): ADR-0001 to ADR-0014
- Component / data-ownership map (`docs/`): `docs/architecture.md`

## Source findings

- The app starts animations in about 20 places, some of them in the model.
- A `transaction` modifier at the top of a window can stop them all.
- A symbol effect ignores that modifier, so the welcome icon needs its own rule.
- The scanning ring spins for as long as a scan runs.
