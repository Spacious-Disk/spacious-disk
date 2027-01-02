---
title: "ADR 0037: Leave out items by path or by name"
summary: "One list of rules keeps folders and names out of a scan, and a notice says so."
status: "accepted"
component: "spacious"
version: "0.34.0"
---
# ADR-0037 - Leave out items by path or by name

**Feature:** 0000036-exclusions
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-02T08:09:59Z

## Context

Some folders never matter to the user, and they slow the scan down.

## Decision

- One preference holds the rules, one on each line. A rule that starts with a slash or a tilde is a path. Any other rule is a name with `*` and `?`.
- The scanner checks each name before it opens a folder.
- The rules stop at a bundle, so its size stays right.
- A notice counts the items that the scan left out.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Hide the items after the scan | The total stays complete | The scan takes as long as before | Speed is half of the reason |
| Regular expressions | More power | Hard to write for most users | The search has them |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | The scan options, a settings tab, and a notice |

## Consequences

**Positive:**
- A scan skips what the user never wants to see.

**Negative:**
- The total no longer covers everything.

**Risks:**
- A changed rule looks like a removed folder in the Changes view.

## Related ADRs

- ADR-0022
