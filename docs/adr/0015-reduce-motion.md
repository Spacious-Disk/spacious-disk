---
title: "ADR 0015: Stop all motion with one rule per window"
summary: "One modifier at the top of each window stops every animation while Reduce Motion is on."
status: "accepted"
component: "spacious"
version: "0.12.0"
---
# ADR-0015 - Stop all motion with one rule per window

**Feature:** 0000012-reduce-motion
**Component:** spacious
**Decided by:** agent
**Date:** 2026-12-28T04:11:56Z

## Context

The app starts animations in about 20 places. The roadmap asks it to drop them when the system setting asks for less motion.

## Decision

- A modifier at the top of each window removes the animation from every change below it.
- The welcome icon and the scanning ring read the same rule, because they move without end.
- The ring shows a full circle while it stands still. The count and the size show the progress.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Check the setting at each animation | Can keep soft fades | About 20 checks, and a new animation could miss one | One rule can't miss a view |
| Swap each slide for a fade | Softer changes | Needs a second version of each transition | Changes without motion meet the request |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | Gains `Theme/Motion.swift` |

## Consequences

**Positive:**
- A new animation follows the rule with no extra work.

**Negative:**
- Changes have no fade while the setting is on.

**Risks:**
- A later SwiftUI effect could ignore the rule, as symbol effects do.

## Related ADRs

- None
