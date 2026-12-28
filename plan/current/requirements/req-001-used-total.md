---
title: "Requirement: REQ-001 - used-total"
summary: "A disk scan accounts for all the used space."
status: "active"
version: "0.14.0"
---
# Requirement: REQ-001 - used-total

**Feature:** 0000016-disk-total
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see all the used space on a disk, so that I know how much the scan can't explain.

## Functional Requirements
- For a whole disk, the total is the disk size minus Available.
- An Unknown item holds the difference between the total and the found files.

## Acceptance Criteria
- [ ] AC-1: Sum
  - Given a disk with more used space than the scan found
  - When the scan ends
  - Then the items add up to Used
- [ ] AC-2: Folder
  - Given a folder that is not a disk
  - When the scan ends
  - Then the total holds the found files only
- [ ] AC-3: Trash
  - Given the results of a disk scan
  - When the user moves an item to the Trash
  - Then the total stays at Used, and the Unknown item grows

## Dependencies
- None
