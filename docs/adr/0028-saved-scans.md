---
title: "ADR 0028: Save the last scan of each location"
summary: "The app keeps the last scan of each location in a private file, and a setting turns this off."
status: "accepted"
component: "spacious"
version: "0.25.0"
---
# ADR-0028 - Save the last scan of each location

**Feature:** 0000027-saved-scans
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-01T22:36:18Z

## Context

The app kept results in memory only, and the data contract said so. A disk scan takes minutes, and a restart lost it. The human approved saved results on January 1, 2027.

## Decision

- The app writes one binary property list for each location to `~/Library/Application Support/Spacious Disk/Scans`.
- Items under 1 MB join the aggregate entry of their folder.
- Only the user account can open the folder and the files.
- A setting turns the store off and moves its folder to the Trash.
- The app saves no scan of an external disk, because another disk can take its name.
- A new scan compares itself with the scan before it, and shows changes of 10 MB or more.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Save the whole tree | Exact results | A million items make a file of hundreds of megabytes | A tool that frees space should not use much of it |
| Use a database | Fast lookups | One more format to look after | The app reads each file once |
| Leave the setting off by default | Nothing on disk without a choice | Few people would find the feature | The names are already on the same disk, under the same account |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | A new store, a new preference, and a new data contract version |

## Consequences

**Positive:**
- The app shows results as soon as it opens.

**Negative:**
- The names of large files stay in a file until the next scan.

**Risks:**
- A restored scan can be old. The window shows its date.

## Related ADRs

- ADR-0019, ADR-0023, ADR-0026
