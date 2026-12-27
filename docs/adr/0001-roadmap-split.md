---
title: "ADR 0001: Split the north star into twelve features"
summary: "The roadmap gives each goal step and each open refinement its own feature, in the order the north star sets."
status: "accepted"
component: "spacious"
version: "0.1.0"
---
# ADR-0001 - Split the north star into twelve features

**Feature:** 0000001-build-and-run
**Component:** spacious
**Decided by:** agent
**Date:** 2026-12-27T17:12:04Z

## Context

The north star sets five ordered steps. Step 5 covers the refinements in section 7 of `HANDOFF.md`. The roadmap needs rows that each ship one visible outcome.

## Decision

Steps 1 to 4 take one row each. Eight refinements take one row each, in their listed order.

Three refinements get no row of their own:

- Refinement 1, the first build, is step 1.
- Refinement 10, the unit tests, is step 3.
- Refinement 11, signing and notarisation, stays with the human under the north star's limits.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| One row per north star step | Five rows and fewer merges | Step 5 holds eight unrelated changes | The last pull request would be too large to review |
| Merge steps 1 to 3 into one row | Tests and docs land with the first build | A compile fix and a docs retrofit share one change | The first working build would land later |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | Every row changes this component |

## Consequences

**Positive:**
- Each merge leaves an app that builds.

**Negative:**
- Twelve runs cost more pipeline time than five.

**Risks:**
- The checklist may reveal faults that need new rows. The roadmap change log records each one.
