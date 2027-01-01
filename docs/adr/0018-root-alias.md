---
title: "ADR 0018: Skip the second name of the startup disk"
summary: "The scan skips a folder at the top level that is the top folder itself under another name."
status: "accepted"
component: "spacious"
version: "0.15.0"
---
# ADR-0018 - Skip the second name of the startup disk

**Feature:** 0000017-root-alias
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-01T10:19:19Z

## Context

macOS lists the whole startup disk again as `/.nofollow`. The scan went into it and counted almost every file twice. The human saw 805.94 GB on a disk of 494.33 GB.

## Decision

- At the top level, the scan compares the device number and the file number of each folder with those of the top folder.
- If both match, the scan skips the folder.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Skip `/.nofollow` by name | No file numbers to read | macOS adds a slash to the path, and the first try missed it | A later macOS can use another name |
| Keep a register of every folder | Finds any repeat at any depth | Needs memory for each folder | A scan of a large disk already uses a lot of memory |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | `DiskScanner` checks the folders at the top level |

## Consequences

**Positive:**
- The total of a startup disk scan matches Used.

**Negative:**
- The scan reads one more record for each folder at the top level.

**Risks:**
- A repeat below the top level still counts twice. The agent found none on this Mac.

## Related ADRs

- ADR-0017
