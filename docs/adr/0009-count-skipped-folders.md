---
title: "ADR 0009: Count unreadable folders and show one notice"
summary: "The scan counts folders that refuse a read, and the results show one notice."
status: "accepted"
component: "spacious"
version: "0.6.0"
---
# ADR-0009 - Count unreadable folders and show one notice

**Feature:** 0000006-skipped-folder-count
**Component:** spacious
**Decided by:** agent
**Date:** 2026-12-28T02:47:53Z

## Context

The scan treated a folder that it could not read as empty. The user had no way to know that a total was too low.

## Decision

- `DiskScanner` counts each folder that exists and refuses a read. `ScanProgress` holds the count.
- `ScanModel` copies the count when a scan ends. A stopped scan keeps the old results and their count.
- The results show one notice with a button for the Full Disk Access settings.
- The notice says that some folders can stay closed, because Full Disk Access doesn't open them all.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| List every skipped folder | Shows the exact gap | The list can run to hundreds of rows | One number answers the question |
| Set the `failed` phase | Uses code that exists | Hides good results | A partial result is still useful |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | `ScanProgress` and `ScanModel` gain a count |

## Consequences

**Positive:**
- The user knows when a total is too low.

**Negative:**
- The notice takes some room above the results.
- A move to the Trash doesn't change the count. The next full scan corrects it.

**Risks:**
- macOS could change the address of the settings page. The button would then open System Settings at another page.

## Related ADRs

- None
