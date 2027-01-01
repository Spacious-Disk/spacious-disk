---
title: "ADR 0019: Share one folder URL between the files in it"
summary: "The scan keeps a small record of each file, and the files in one folder share its URL."
status: "accepted"
component: "spacious"
version: "0.16.0"
---
# ADR-0019 - Share one folder URL between the files in it

**Feature:** 0000018-scan-memory
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-01T11:46:33Z

## Context

A scan keeps up to 250 items for each folder, so a large disk leaves more than a million records. Each record held the URL that `FileManager` returned. That URL holds every value the scan read from it. A scan of Home used about 1.7 KB for each record. One temporary folder held 36,000 folders, and the scan kept the full tree of each one until the end.

## Decision

- The scan reads each folder inside an autorelease pool. It copies the name, size, and date, and then lets go of the URLs.
- A file or a package holds the URL of its folder and builds its own URL on request. A folder keeps its own URL.
- A folder folds its smallest items while the scan still reads it. Before, it kept every full tree until the end and then chose the largest items.
- `FileNode` keeps its `UUID`. A memory address can come back for a new item, and an old selection could then point at the wrong file.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Lower the default limit for each folder | One number to change | The results lose detail | The user would see fewer items |
| Drop `@Observable` from `FileNode` | Saves about 150 MB more on Home | The views need another way to see a change | The gain is small beside the risk to the live updates |
| Free the temporary objects only | The smallest change | Home still peaks at 1,422 MB | Most of the memory sits in the kept URLs |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | `DiskScanner` and `FileNode` change inside. The results stay the same |

## Consequences

**Positive:**
- A scan of Home peaks at 425 MB instead of 1,653 MB.

**Negative:**
- The app builds the URL of a file each time something asks for it.

**Risks:**
- A later change could keep a URL for each file again. The memory test would fail.

## Related ADRs

- ADR-0012, ADR-0018
