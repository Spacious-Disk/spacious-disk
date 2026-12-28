---
title: "ADR 0012: Count each hard-linked file once per scan"
summary: "The first name of a hard-linked file carries its size, and each other name has size 0."
status: "accepted"
component: "spacious"
version: "0.9.0"
---
# ADR-0012 - Count each hard-linked file once per scan

**Feature:** 0000009-hard-link-dedup
**Component:** spacious
**Decided by:** agent
**Date:** 2026-12-28T03:11:21Z

## Context

The scan added the size of a hard-linked file for each of its names. Package managers and backup tools make many such files.

## Decision

- The scan keeps a register of the linked files that it has met. The key is the device number and the file number.
- The first name that the scan meets carries the size. Each other name has size 0 and still counts as an item.
- Only a file with a link count above 1 enters the register.
- Each scan starts with an empty register.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Use `fileResourceIdentifier` | No system call | Unique on one volume only | A scan of Macintosh HD covers two volumes |
| Split the size between the names | Every name shows a share | A share matches no real size | A removal would free nothing near that number |
| Give the size to the first path in the alphabet | The same folder carries it each time | Needs a second pass over the tree | The total is the same |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | `DiskScanner` gains a register for each scan |

## Consequences

**Positive:**
- The totals match the space on the disk.

**Negative:**
- The scan reads folders in parallel. The name that carries the size can change between two scans.

**Risks:**
- A move of the counted name to the Trash lowers the total, although the other names keep the blocks. The next scan corrects it.

## Related ADRs

- ADR-0006 - relates to
