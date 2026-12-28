---
title: "ADR 0016: Stop the detail view from setting the window height"
summary: "The detail view accepts any height, and the chart card scrolls if it does not fit."
status: "accepted"
component: "spacious"
version: "0.13.0"
---
# ADR-0016 - Stop the detail view from setting the window height

**Feature:** 0000015-results-scrollbars
**Component:** spacious
**Decided by:** agent
**Date:** 2026-12-28T05:27:38Z

## Context

SwiftUI asks each view for its smallest size and gives that size to the split view. The skipped-folder notice answers with a very large height at a width of zero, so the split view grew past the window.

## Decision

- The detail view takes a frame with a minimum height of zero.
- The chart card scrolls if the window is too short for it.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Cut the notice text to a few lines | One small change | Can cut the text, and the next long text brings the fault back | It treats one cause only |
| Raise the minimum window height | No change to the views | Does not fix the notice, and suits small screens less | The fault stays |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | Changes the size rules of the detail view |

## Consequences

**Positive:**
- No view inside the detail area can stretch the window again.

**Negative:**
- A view that is too tall now loses its lower edge without a warning.

**Risks:**
- A new view needs its own check in a small window.

## Related ADRs

- ADR-0009
