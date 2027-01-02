---
title: "ADR 0030: Draw the treemap in one canvas"
summary: "The app lays out nested areas with the squarified method and draws them in one Canvas."
status: "accepted"
component: "spacious"
version: "0.27.0"
---
# ADR-0030 - Draw the treemap in one canvas

**Feature:** 0000029-treemap
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-02T07:08:54Z

## Context

A treemap can hold thousands of areas. Swift Charts has no treemap, and a SwiftUI view for each area would slow the window down.

## Decision

- `Treemap` computes the areas with the squarified method, so they stay close to squares.
- One `Canvas` draws them, and a lookup finds the area under the pointer.
- The list stays the default, because it works with VoiceOver and the keyboard.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| One view for each area | Each one gets its own hover and menu | Thousands of views are slow | The window must stay smooth |
| Slices in one direction | Less code | Long and thin areas are hard to compare | The user needs to compare areas |
| A third-party package | No layout code | The app has no dependency today | The architecture keeps to Apple frameworks |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | A new file in `Model` and one in `Views`, and one preference |

## Consequences

**Positive:**
- The user sees up to four levels at once.

**Negative:**
- VoiceOver users get more from the list.

**Risks:**
- None known.

## Related ADRs

- ADR-0010
