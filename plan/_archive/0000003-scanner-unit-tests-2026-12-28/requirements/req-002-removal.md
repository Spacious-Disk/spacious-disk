---
title: "Requirement: REQ-002 - removal"
summary: "Sizes and counts stay correct after a removal."
status: "active"
version: "0.3.0"
---
# Requirement: REQ-002 - removal

**Feature:** 0000003-scanner-unit-tests
**Source:** US-002
**Priority:** must-have

## User Story

As a Mac user, I see correct sizes and counts after a removal, so that I can trust the results.

## Functional Requirements
- `applyRemoval` lowers the size and the count of each folder above the item.
- For an item inside an aggregate entry, it lowers that entry too.
- For a path that no folder holds, it changes nothing.

## Acceptance Criteria
- [ ] AC-1: Nested item
  - Given a tree with a file two levels down
  - When `applyRemoval` runs for that file
  - Then each folder above it loses its size and its count
- [ ] AC-2: Hidden item
  - Given a folder whose aggregate entry holds the file
  - When `applyRemoval` runs for that file
  - Then the aggregate entry and each folder above it lose its size
- [ ] AC-3: Unknown path
  - Given a path that no folder holds
  - When `applyRemoval` runs for that path
  - Then no size and no count changes

## Dependencies
- REQ-001
