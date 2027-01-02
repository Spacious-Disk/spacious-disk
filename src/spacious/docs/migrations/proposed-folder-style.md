---
title: "Migration: Folder style"
summary: "`folderStyle`, the style of the Folders view."
status: "accepted"
---
# Migration - Folder style

**Feature:** 0000029-treemap
**Schema version:** 0.2.0 to 0.3.0
**Destructive:** no
**Decided by:** agent

## Change

The app adds the preference `folderStyle` with the values `list` and `treemap`. The default is `list`.

## Effect on stored data

An older version ignores the key. No stored value changes.

## Rollback

Remove the key from the code. A leftover value does no harm.
