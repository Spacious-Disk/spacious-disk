---
title: "ADR 0020: Show the macOS system volumes as one item"
summary: "A scan of the startup disk names the space of the hidden macOS volumes."
status: "accepted"
component: "spacious"
version: "0.17.0"
---
# ADR-0020 - Show the macOS system volumes as one item

**Feature:** 0000019-system-volumes
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-01T14:15:32Z

## Context

ADR-0017 put all the space outside the found files in one Unknown item. On one Mac it held 79.71 GB, even with Full Disk Access. The hidden macOS volumes held 41.8 GB of that.

## Decision

- For the startup disk, the app adds up the space of the other macOS volumes on the same disk. An item with the name "macOS system volumes" shows the sum.
- The Unknown item becomes "No permission or unidentified". It holds the rest of the gap.
- A volume that the user added stays in the unidentified item, because it is not part of macOS.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| One item for each volume | More detail | Names such as Preboot mean little to most users | The help text lists them instead |
| Scan inside the volumes | Shows each file | Most of the files are closed, and some share space | The sum would be wrong |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | Adds one kind of item to the tree |

## Consequences

**Positive:**
- The user sees which part Full Disk Access can change.

**Negative:**
- Swap files grow and shrink, so the sum changes between scans.

**Risks:**
- If macOS moves its volumes, their space falls back to the unidentified item.

## Related ADRs

- ADR-0017
