---
title: "ADR 0039: Warn about a low disk while the app runs"
summary: "The app checks each disk every 5 minutes and shows a notice. A notification of macOS is an option."
status: "accepted"
component: "spacious"
version: "0.36.0"
---
# ADR-0039 - Warn about a low disk while the app runs

**Feature:** 0000038-space-alert
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-02T08:36:50Z

## Context

A full disk slows a Mac down, and macOS warns late.

## Decision

- A disk is low below the limit of the user, which starts at 10 GB. For a small disk, a tenth of its size counts instead.
- A notice at the top of the window names the disk. The user can hide it until the disk recovers.
- A notification needs the permission of the user, so it starts off.
- The app adds no helper that runs in the background.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| A helper in the menu bar | It warns at any time | A process that always runs, for a rare event | launchd and the command line cover this |
| A limit in percent | One number for all disks | Ten percent of a large disk is a lot of space | The limit in GB is clearer |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | A new type, a notice, and two settings |

## Consequences

**Positive:**
- The user sees a low disk early.

**Negative:**
- The app warns only while it runs.

**Risks:**
- None known.

## Related ADRs

- ADR-0026, ADR-0038
