---
title: "ADR 0025: Show the Trash but never empty it"
summary: "The results show the size of the Trash, and Finder stays the only place to empty it."
status: "accepted"
component: "spacious"
version: "0.22.0"
---
# ADR-0025 - Show the Trash but never empty it

**Feature:** 0000024-trash-size
**Component:** spacious
**Decided by:** agent
**Date:** 2027-01-01T22:02:42Z

## Context

A move to the Trash frees no space until the user empties the Trash. The north star says that the app never deletes a file outright.

## Decision

- The app shows the size of the Trash and opens it in Finder.
- A move to the Trash moves the size of the item inside the tree, so the total stays.
- When the user comes back to the app, it measures the Trash again.
- If the app can not read the Trash, it shows only what the user moved there from the app.

## Alternatives Considered

| Alternative | Pros | Cons | Why Rejected |
|-------------|------|------|-------------|
| Empty the Trash from the app | One click less | It deletes files for good | The north star rules it out |
| Show the size in the sidebar at all times | Easy to find | It needs Full Disk Access and a read every few seconds | The results view has the figure already |

## Affected Components

| Component | Impact |
|-----------|--------|
| spacious | One notice, and a new change to the tree |

## Consequences

**Positive:**
- The user sees the last step that frees the space.

**Negative:**
- The app reads the Trash each time the user comes back to it.

**Risks:**
- The notice covers the startup disk only.

## Related ADRs

- ADR-0006, ADR-0023
