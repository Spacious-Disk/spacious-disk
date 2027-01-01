---
title: "ADR 0021: Open on the startup disk"
summary: "A new window selects the startup disk, and the sidebar lists disks first."
status: "accepted"
component: "spacious"
version: "0.18.0"
---
# ADR-0021 - Open on the startup disk

**Feature:** 0000020-disk-first
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-01T21:36:26Z

## Context

The app opened on Home. The human said that most people want to start with the full disk.

## Decision

- A new window selects the startup disk.
- The sidebar shows the disks above the folders.
- The scan still waits for a click, because a scan can make macOS ask for access to folders.
- The app reads the name of the startup disk from macOS once.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Start the scan by itself | Saves one click | macOS asks for access before the user has done anything | The questions would surprise the user |
| Remember the last location | Suits people who scan one folder | A new user still needs a default | It can follow later |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | The first selection, the sidebar, and one name change |

## Consequences

**Positive:**
- The first scan covers all the used space.

**Negative:**
- The first scan takes longer than a scan of Home.

**Risks:**
- None known.

## Related ADRs

- ADR-0017
