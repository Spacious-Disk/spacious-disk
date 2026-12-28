---
title: "Backlog Entry: 0000014 - removal-counts"
summary: "FileNode.applyRemoval leaves wrong counts and sizes in two cases."
status: "open"
priority: "high"
theme: "scanner"
---
# Backlog Entry: 0000014 - removal-counts

**Source feature:** 0000002-component-docs

**Source phase:** P2

**Deferral source:** discovered mid-flight

**Date filed:** 2026-12-28

---

## Problem

A scratch run of `FileNode.applyRemoval` showed two faults:

- After the removal of a nested file, only the direct parent's item count drops. The root kept a count of 2 with one file left.
- For a path that the tree doesn't hold, the size still drops. The root fell from 5 bytes to 0, although no file left the tree.

The second case can also be correct. An aggregate entry hides the smaller files, and the **Largest Files** view can still move one of them to the Trash.

## Suggested Action

Write failing tests in feature 0000003. Then lower the count on each ancestor, and settle how a removal changes an aggregate entry.

## Why Deferred

This feature adds docs and changes no app behaviour.
