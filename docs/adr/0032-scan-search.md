---
title: "ADR 0032: Search the tree in memory"
summary: "The search runs over the items that the scan kept and never reads the disk."
status: "accepted"
component: "spacious"
version: "0.29.0"
---
# ADR-0032 - Search the tree in memory

**Feature:** 0000031-scan-search
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-02T07:26:51Z

## Context

The user wants to find items by name anywhere in a scan. The tree holds the largest items of each folder, and a walk over a whole disk takes about two minutes.

## Decision

- The search covers the tree in memory, so results appear as the user types.
- A note gives the number of small items that the scan folded away.
- The app takes a flat list of the tree on the main thread and matches it on another one.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Walk the disk again | Finds every file | Each search takes minutes | The user expects results at once |
| Ask Spotlight | Fast and complete for user files | It leaves out system folders and hidden files | Those often hold the space |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | A new type in `Model` and a fifth view |

## Consequences

**Positive:**
- The user finds any large item by name.

**Negative:**
- The search misses small items in crowded folders.

**Risks:**
- None known.

## Related ADRs

- ADR-0019, ADR-0027
