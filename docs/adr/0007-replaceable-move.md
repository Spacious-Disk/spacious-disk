---
title: "ADR 0007: Let a test replace the move to the Trash"
summary: "ScanModel takes a move function, and its default sends the file to the Trash."
status: "accepted"
component: "spacious"
version: "0.4.0"
---
# ADR-0007 - Let a test replace the move to the Trash

**Feature:** 0000004-verification-checklist
**Component:** spacious
**Decided by:** agent
**Date:** 2026-12-28T02:21:20Z

## Context

`ScanModel` called `FileManager.trashItem` directly. A test of `moveToTrash` would put a file in the real Trash of the person who runs it.

## Decision

- The `ScanModel` initialiser takes an optional move function. The default calls `trashItem`.
- The app always uses the default. Only tests pass another function.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Test with the real Trash | Covers the system call | Leaves files in the user's Trash | The north star keeps tests to temporary folders |
| Leave removals untested | No code change | A fault could show wrong sizes unseen | Feature 0000003 found such a fault |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | `ScanModel` gains one optional argument |

## Consequences

**Positive:**
- Tests cover a successful move and a refused one.

**Negative:**
- No test covers the system call, so the human checks it in the app.

**Risks:**
- New code could pass a function that deletes files. The north star forbids that.

## Related ADRs

- ADR-0005 - extends
