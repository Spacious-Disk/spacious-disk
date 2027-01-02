---
title: "ADR 0036: Keep up to 10 scans of each location"
summary: "The app keeps 10 scans in fixed files and overwrites the one with the closest neighbours."
status: "accepted"
component: "spacious"
version: "0.33.0"
---
# ADR-0036 - Keep up to 10 scans of each location

**Feature:** 0000035-scan-history
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-02T07:59:42Z

## Context

The app keeps the last scan only. A comparison over time needs earlier ones.

## Decision

- The store keeps a folder for each location, with 10 numbered files and a small index.
- A new scan takes over the file of the scan whose neighbours are closest in time. The first scan stays.
- The comparison names each changed item at its own place. One line for each folder holds the small changes.
- The setting that keeps the last scan also covers the history.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Drop the oldest scan | One rule less | Ten scans in one day erase the past | The user wants to look back for months |
| Move old scans to the Trash | No overwriting | The Trash fills with files of the app | The app already overwrites its last scan |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | A folder in the store, a new type, and a view |

## Consequences

**Positive:**
- The user sees what grew since any earlier scan.

**Negative:**
- The app stores more names of files.

**Risks:**
- None known.

## Related ADRs

- ADR-0028
