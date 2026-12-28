---
title: "ADR 0010: Find the chart segment under the pointer with angle maths"
summary: "The app works out the segment under the pointer itself, because Swift Charts offers only click selection on macOS."
status: "accepted"
component: "spacious"
version: "0.7.0"
---
# ADR-0010 - Find the chart segment under the pointer with angle maths

**Feature:** 0000007-chart-hover-selection
**Component:** spacious
**Decided by:** agent
**Date:** 2026-12-28T02:56:39Z

## Context

`chartAngleSelection` needs a click on macOS. The roadmap asks for hover that links the chart to the list.

## Decision

- `ChartSlices` holds the segments and turns a point into a segment. It has no view code, so tests can cover it.
- `onContinuousHover` gives the pointer position. The app drops `chartAngleSelection`.
- The item under the pointer wins over the selected row.
- One click selects the row, and a double-click opens the folder.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Keep `chartAngleSelection` | No maths | No hover on macOS | It can't meet the outcome |
| Draw the ring without Swift Charts | Full control | The app loses the chart animations | The north star names Swift Charts |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | Gains `ChartSlices`, and the chart, the list, and the legend share one hover state |

## Consequences

**Positive:**
- The user can link a segment to a row without a click.

**Negative:**
- The app repeats the layout rules that Swift Charts uses to draw the ring.

**Risks:**
- A later Swift Charts release could draw sectors in another way. The highlight would then land on the wrong segment.

## Related ADRs

- None
