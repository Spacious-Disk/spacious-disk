---
title: "ADR 0026: List local disks that the user can change"
summary: "The sidebar lists each connected local disk, without read-only and network disks."
status: "accepted"
component: "spacious"
version: "0.23.0"
---
# ADR-0026 - List local disks that the user can change

**Feature:** 0000025-external-disks
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-01T22:13:22Z

## Context

A Mac shows many volumes: external disks, network shares, installer images, and hidden system volumes. The user can free space on a few of them only.

## Decision

- The sidebar lists volumes that are local, visible, and open to changes.
- macOS tells the app when a disk comes or goes, and the list follows.
- When a disk goes away, the app drops its scan.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| List every volume | No rule to explain | Installer images and network shares fill the list | A scan of them frees no space |
| Keep the results of a removed disk | The user can still read them | Another disk can take the same name | The results would be wrong |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | A new `Disks` type, the sidebar, and the store |

## Consequences

**Positive:**
- One click scans an external disk.

**Negative:**
- A network disk still needs the folder picker.

**Risks:**
- Each external disk has a Trash of its own, and the app does not measure it.

## Related ADRs

- ADR-0017, ADR-0021, ADR-0025
