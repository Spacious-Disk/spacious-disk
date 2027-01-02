---
title: "Migration: Details style"
summary: "`details`, one more value for `folderStyle`."
status: "accepted"
---
# Migration - Details style

**Feature:** 0000033-details-tree
**Schema version:** 0.4.0 to 0.5.0
**Destructive:** no
**Decided by:** agent

## Change

The preference `folderStyle` can hold the value `details`.

## Effect on stored data

No stored value changes. An older version shows the list for the new value.

## Rollback

Remove the value from `FolderStyle`. The app then shows the list.
