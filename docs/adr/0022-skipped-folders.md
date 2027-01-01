---
title: "ADR 0022: Name the skipped folders in two groups"
summary: "The scan keeps the paths of skipped folders and sorts them by the reason for the refusal."
status: "accepted"
component: "spacious"
version: "0.19.0"
---
# ADR-0022 - Name the skipped folders in two groups

**Feature:** 0000021-skipped-folders
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-01T21:42:12Z

## Context

ADR-0009 added a count of skipped folders. The count does not say which folders they are, or whether Full Disk Access would open them.

## Decision

- `ScanProgress` keeps the path of each skipped folder and the reason.
- `EPERM` means a privacy block. Any other error means that the folder belongs to somebody else.
- The scan keeps 5,000 paths at most and counts the rest.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Show one flat list | Less code | The user still can not tell what would help | It leaves the main question open |
| Ask for administrator rights | Opens more folders | The app would hold far more power than it needs | The risk is greater than the gain |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | The notice opens a list |

## Consequences

**Positive:**
- The user sees what Full Disk Access can change.

**Negative:**
- macOS keeps a few folders closed even with Full Disk Access.

**Risks:**
- A later macOS version could change the error codes.

## Related ADRs

- ADR-0009
