---
title: "ADR 0031: Count types and ages during the scan"
summary: "The scanner keeps a tally of every file by extension and age, and the results show it as of the scan."
status: "accepted"
component: "spacious"
version: "0.28.0"
---
# ADR-0031 - Count types and ages during the scan

**Feature:** 0000030-statistics
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-02T07:16:30Z

## Context

The tree folds small items away, so it can not answer how much space all the photos take. The user wants the answer for every file.

## Decision

- The scanner adds each file to a tally while it reads the folder.
- The tally keeps the 300 largest extensions and adds up the rest.
- The figures stay as of the scan, and a note gives its date.
- A location inside a wider scan counts the files in the shared tree, and a note says that small ones are missing.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Count from the tree | No work in the scanner | It misses every folded file | The counts would be too low |
| Keep a tally for each folder | Exact figures for each location | A whole disk has over 500,000 folders | The memory use matters more |
| Update the tally after each removal | Fresh figures | The Trash still holds the item, and a folder has folded items | The date of the scan is clearer |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | The scanner, the saved scan, and a fourth view |

## Consequences

**Positive:**
- The user sees the share of each kind over all files.

**Negative:**
- The figures go stale until the next scan.

**Risks:**
- None known.

## Related ADRs

- ADR-0019, ADR-0023, ADR-0028
