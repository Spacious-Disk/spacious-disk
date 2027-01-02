---
title: "ADR 0038: Let the app run as a command"
summary: "The program in the app bundle scans without a window if its first argument asks for that."
status: "accepted"
component: "spacious"
version: "0.35.0"
---
# ADR-0038 - Let the app run as a command

**Feature:** 0000037-command-line
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-02T08:26:04Z

## Context

A schedule or a script needs a way to scan without a window.

## Decision

- The app checks its first argument before it opens a window.
- The command uses `ScanModel` and `Report`, so its numbers match the app.
- A report goes to the terminal or to a new file. Only `--replace` overwrites a file.
- launchd runs the schedule. The README holds the steps.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| A second program in the bundle | A smaller command | A second target to sign, and macOS grants access to each program on its own | One program shares the access and the settings |
| A schedule inside the app | No Terminal | A helper that always runs | macOS has launchd |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | A new entry point and a guide |

## Consequences

**Positive:**
- The user can scan on a schedule.

**Negative:**
- The path of the command is long.

**Risks:**
- None known.

## Related ADRs

- ADR-0035
