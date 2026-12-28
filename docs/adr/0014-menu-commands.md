---
title: "ADR 0014: Drive the front window from the menu bar"
summary: "The menus hold every shortcut, and the front window shares its state through focused values."
status: "accepted"
component: "spacious"
version: "0.11.0"
---
# ADR-0014 - Drive the front window from the menu bar

**Feature:** 0000011-menu-commands
**Component:** spacious
**Decided by:** agent
**Date:** 2026-12-28T03:50:57Z

## Context

The shortcuts lived on buttons, so the menu bar did not show them. The docs named `⌘⌫`, but no control had it.

## Decision

- `MenuCommands` adds the commands to the File and View menus.
- The front window shares its `ScanModel` and its selection through focused values.
- Each shortcut has one owner, the menu. The buttons keep their actions.
- `⌘⌫` goes through the same question and the Trash as the other ways.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Keep the shortcuts on the buttons | No change | The menu bar hides them | Mac users look for commands in the menu bar |
| Send the commands through AppKit | Works with any view | Mixes two ways to handle actions | Focused values cover the need |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | Gains `MenuCommands.swift`, and four views lose their shortcuts |

## Consequences

**Positive:**
- The user finds each command and its shortcut in one place.

**Negative:**
- A view that moves items to the Trash must share its selection.

**Risks:**
- A window that shares no state leaves the commands grey.

## Related ADRs

- None
