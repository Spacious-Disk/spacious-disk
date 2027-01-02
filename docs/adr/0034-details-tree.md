---
title: "ADR 0034: Add the tree as a third style of the Folders view"
summary: "A SwiftUI table with expandable rows shows every level, and each level sorts its own items."
status: "accepted"
component: "spacious"
version: "0.31.0"
---
# ADR-0034 - Add the tree as a third style of the Folders view

**Feature:** 0000033-details-tree
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-02T07:42:03Z

## Context

The list shows one level. Users of TreeSize expect one tree with columns.

## Decision

- The Folders view gets a third style, **Details**, beside the list and the treemap.
- Each row sorts its own items when the table asks for them, so closed folders cost nothing.
- The entry for small items and the two special items of a disk stay last.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Replace the list | One view less | The list and the ring chart are calmer for a first look | The north star keeps the design |
| Use NSOutlineView | More control | A second toolkit for one view | The SwiftUI table does the job |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | One new view and one more value of a preference |

## Consequences

**Positive:**
- The user compares items across folders.

**Negative:**
- The app has three styles to explain.

**Risks:**
- None known.

## Related ADRs

- ADR-0030
