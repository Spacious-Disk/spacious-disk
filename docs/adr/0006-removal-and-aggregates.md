---
title: "ADR 0006: Lower the aggregate entry when a removal hits a hidden item"
summary: "A removal changes the aggregate entry of the deepest folder that holds the path."
status: "accepted"
component: "spacious"
version: "0.3.0"
---
# ADR-0006 - Lower the aggregate entry when a removal hits a hidden item

**Feature:** 0000003-scanner-unit-tests
**Component:** spacious
**Decided by:** agent
**Date:** 2026-12-28T01:32:59Z

## Context

Each folder keeps its largest children and folds the rest into one aggregate entry. The **Largest Files** view can still move a folded file to the Trash. The tree then has no node for that file.

## Decision

- A removal walks to the deepest folder that holds the path.
- If that folder has no node for the item, its aggregate entry loses the size and one item. Each folder above the item loses the same.
- If that folder has no aggregate entry either, nothing changes.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Lower the folder sizes only | Less code | The children no longer add up to the folder | The chart would show wrong shares |
| Scan again after each removal | Always exact | Slow on a whole disk | The app updates in place by design |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | `FileNode.applyRemoval` changes |

## Consequences

**Positive:**
- After a removal, a folder's size still equals the sum of its children's sizes.

**Negative:**
- A folded bundle counts as one item, although the scan counted its files.

**Risks:**
- The name of an aggregate entry keeps its first number.

## Related ADRs

- ADR-0005 - extends
