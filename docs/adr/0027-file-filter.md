---
title: "ADR 0027: Filter only the files that the scan kept"
summary: "The filter narrows the list of the largest files and does not search the whole tree."
status: "accepted"
component: "spacious"
version: "0.24.0"
---
# ADR-0027 - Filter only the files that the scan kept

**Feature:** 0000026-file-filter
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-01T22:25:02Z

## Context

The scan keeps the largest files, 200 by default. Small files rarely matter when somebody wants to free space.

## Decision

- The filter works on the kept files. The bar shows how many there are.
- The kind comes from the type that macOS links to the extension. A short list covers types that macOS may not know.
- A command acts on visible files only.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Search the whole tree | Finds small files too | A disk can hold more than a million items, so each key press would take time | Finder already searches by name |
| Use the system search field | Looks native | It sits in the toolbar and would stay there for the other views | The bar belongs to one view |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | A new type and one bar |

## Consequences

**Positive:**
- The user finds old videos or archives in seconds.

**Negative:**
- A small file never shows up.

**Risks:**
- None known.

## Related ADRs

- ADR-0019
