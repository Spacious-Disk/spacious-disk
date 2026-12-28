---
title: "ADR 0017: Start a disk scan from the used space"
summary: "A disk scan shows Used as its total, with an Unknown item for the space that it can't identify."
status: "accepted"
component: "spacious"
version: "0.14.0"
---
# ADR-0017 - Start a disk scan from the used space

**Feature:** 0000016-disk-total
**Component:** spacious
**Decided by:** agent
**Date:** 2026-12-28T05:41:48Z

## Context

The human asked the app to start from the disk size and the free space. The app must account for all the rest, even if it is unknown. The human also chose the terms Used and Available.

## Decision

- Used is the disk size minus Available. Available is the plain free space, so files that macOS can clear count as Used.
- An Unknown item fills the gap between Used and the found files. It offers no action.
- After a move to the Trash, the app reads the disk again. Used stays the same until the user empties the Trash.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Show the gap only in a notice | No change to the tree | The chart and the percentages stay wrong | The human asked for a full account |
| Use the free space that Finder shows | Matches Finder | Counts files that take up space as available | Breaks the meaning of Available |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | Adds one kind of item to the tree |

## Consequences

**Positive:**
- The items add up to the space in use.

**Negative:**
- Available can be lower than the figure in Finder.
- Volumes on one disk share its free space. For a second volume, Unknown also holds the files on the others.

**Risks:**
- If the found files add up to more than Used, the app shows no Unknown item.

## Related ADRs

- ADR-0009
