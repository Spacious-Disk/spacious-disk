---
title: "ADR 0023: Share one tree between locations"
summary: "A location inside a finished scan shows a part of that tree instead of a new scan."
status: "accepted"
component: "spacious"
version: "0.20.0"
---
# ADR-0023 - Share one tree between locations

**Feature:** 0000022-reuse-scan
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-01T21:47:55Z

## Context

A disk scan takes minutes and holds every folder. The sidebar locations still asked for scans of their own.

## Decision

- `SessionStore` looks for the newest finished scan that covers a location. The location then shows that part of the tree.
- The models share the nodes. A removal changes the tree once, and each model updates its lists.
- A location stops at its own folder, even though the tree goes further up.
- If the scan skipped the folder, the location asks for its own scan.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Copy the part of the tree | No shared state | Home holds about a million items, so the copy takes time and memory | ADR-0019 lowered the memory on purpose |
| Open the folder inside the disk scan | Very little code | The sidebar would show Home and the title would show the disk | Rescan would then read the whole disk |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | `SessionStore` and `ScanModel` work together |

## Consequences

**Positive:**
- One disk scan serves every location.

**Negative:**
- The results are as old as the disk scan.

**Risks:**
- A change to the tree must go through `ScanModel`, or the lists go stale.

## Related ADRs

- ADR-0019, ADR-0021
