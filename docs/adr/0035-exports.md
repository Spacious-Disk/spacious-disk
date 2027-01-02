---
title: "ADR 0035: Write reports without a library"
summary: "One report type holds the content, and the app writes it as CSV, HTML, or PDF."
status: "accepted"
component: "spacious"
version: "0.32.0"
---
# ADR-0035 - Write reports without a library

**Feature:** 0000034-exports
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-02T07:49:42Z

## Context

The user wants to share the results or open them in a spreadsheet. The app has no third-party package.

## Decision

- `Report` collects the content once, and each format reads from it.
- CSV follows RFC 4180 and holds full paths, so no cell starts a formula.
- HTML is one file with its own styles and without scripts.
- SwiftUI draws the pages of the PDF.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Write Excel files | TreeSize does | The format needs a library or a lot of code | Excel and Numbers open CSV |
| Print the window to PDF | No layout code | Only the visible rows show up | A report needs every row |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | A new type in `Model`, a sheet, and the PDF pages |

## Consequences

**Positive:**
- The results leave the app in open formats.

**Negative:**
- The PDF holds fewer details than the CSV.

**Risks:**
- None known.

## Related ADRs

- ADR-0031
