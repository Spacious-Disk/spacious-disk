---
title: "ADR 0024: Estimate the progress from the used space"
summary: "A scan compares the space it has found with the space it expects to find."
status: "accepted"
component: "spacious"
version: "0.21.0"
---
# ADR-0024 - Estimate the progress from the used space

**Feature:** 0000023-scan-progress
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-01T21:52:35Z

## Context

The scan can not know how many files a disk holds before it has read them all. It does know how much space the disk uses.

## Decision

- A first disk scan expects Used minus the macOS volumes.
- A rescan expects the space that the scan before it found.
- A first folder scan shows no percentage, because nothing gives a total.
- The percentage stops at 99 until the scan ends.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Count the files first | An exact number | The count takes almost as long as the scan | The user would wait twice |
| Show the time left | Answers the real question | The speed changes a lot between folders | A wrong time is worse than none |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | The scan screen and one more read of the disk |

## Consequences

**Positive:**
- The user can tell whether to wait.

**Negative:**
- Skipped folders make the last step a jump.

**Risks:**
- None known.

## Related ADRs

- ADR-0017, ADR-0020
