---
title: "ADR 0040: Clear the selection when a row closes"
summary: "The details drop their selection if a closed folder hides a part of it."
status: "accepted"
component: "spacious"
version: "0.37.0"
---
# ADR-0040 - Clear the selection when a row closes

**Feature:** 0000039-review-fixes
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-02T08:51:09Z

## Context

A table of SwiftUI keeps the selection of rows that the user can no longer see. A command then acts on a hidden item.

## Decision

- The details listen for a closed row. If the table shows fewer selected rows than the view knows, the view clears its selection.
- The app asks for the permission to notify before it stores the setting.
- The PDF takes the 200 largest folders and says so.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Track each open folder in the view | It keeps the visible part of the selection | The table then needs its own row type for every level | The simple rule is safe |
| Ask before every move | No silent move | The user turned the question off | The user decides that |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | Small changes in the model and the views |

## Consequences

**Positive:**
- A command acts only on what shows.

**Negative:**
- The user selects the visible rows again.

**Risks:**
- None known.

## Related ADRs

- ADR-0033, ADR-0034, ADR-0036, ADR-0037, ADR-0039
