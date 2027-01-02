---
title: "Requirement: REQ-001 - tree"
summary: "A table shows every level of the open folder."
status: "active"
version: "0.31.0"
---
# Requirement: REQ-001 - tree

**Feature:** 0000033-details-tree
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I expand folders in one table and sort it, so that I can compare items at different levels.

## Functional Requirements
- Each folder expands in place.
- The columns show size, share of the folder, share of the scan, items, and last change.

## Acceptance Criteria
- [ ] AC-1: Expand
  - Given a folder with nested folders
  - When the user expands one
  - Then its items appear below it
- [ ] AC-2: Sort
  - Given a tree with sizes, names, and dates
  - When the user picks a column
  - Then every level follows that order
- [ ] AC-3: Small items
  - Given a folder with an entry for small items
  - When the user sorts
  - Then that entry stays last

## Dependencies
- None
