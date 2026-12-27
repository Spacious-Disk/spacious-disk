---
title: "Backlog Entry: 0000013 - trash-shortcut"
summary: "The handoff notes promise ⌘⌫ for the Trash, but the source defines no such shortcut."
status: "open"
priority: "medium"
theme: "commands"
---
# Backlog Entry: 0000013 - trash-shortcut

**Source feature:** 0000001-build-and-run

**Source phase:** P3

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-27

---

## Problem

`HANDOFF.md` lists ⌘⌫ as a way to move an item to the Trash. The source has only `onDeleteCommand`, in `ResultsView.swift` and `LargestFilesView.swift`. Nobody has tested which keys trigger it in the running app.

## Suggested Action

Test the key in the running app during feature 0000004. If ⌘⌫ does nothing, add the shortcut with the menu commands in feature 0000011.

## Why Deferred

The first build changes no app feature. The context menu already moves an item to the Trash.
