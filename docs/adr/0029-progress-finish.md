---
title: "ADR 0029: Show a full ring when the scan ends"
summary: "The share of a finished scan is 1, so the ring fills up as the screen fades out."
status: "accepted"
component: "spacious"
version: "0.26.0"
---
# ADR-0029 - Show a full ring when the scan ends

**Feature:** 0000028-progress-finish
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-01T22:58:40Z

## Context

ADR-0024 gave a running scan a share from 0 to 0.99, and a finished one none. The scan screen stays visible for a moment after the end, and it then showed the spinning ring.

## Decision

- A finished scan with an expected size has the share 1.
- A stop clears the expected size.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Keep the last share | No jump at all | The ring would fade out at about 87% | It looks as if the scan gave up |
| Remove the screen at once | No extra state | The change of screens loses its animation | The design asks for smooth changes |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | One property |

## Consequences

**Positive:**
- The end of a scan looks like an end.

**Negative:**
- The ring can jump from 87% to full, because skipped folders hold some space.

**Risks:**
- None known.

## Related ADRs

- ADR-0024
