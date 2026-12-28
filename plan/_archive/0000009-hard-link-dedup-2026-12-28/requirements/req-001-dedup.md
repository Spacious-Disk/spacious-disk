---
title: "Requirement: REQ-001 - dedup"
summary: "The scan counts each hard-linked file once."
status: "active"
version: "0.9.0"
---
# Requirement: REQ-001 - dedup

**Feature:** 0000009-hard-link-dedup
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see each file counted once, so that the totals match the disk.

## Functional Requirements
- The first name that the scan meets carries the size. Each other name has size 0.
- The largest files list holds one entry for each file.

## Acceptance Criteria
- [ ] AC-1: One total
  - Given three names for one file in different folders
  - When a scan runs
  - Then the total holds the size once, and the item count is 3
- [ ] AC-2: Largest files
  - Given names in many folders
  - When a scan runs
  - Then the list has one entry for the file
- [ ] AC-3: Separate files
  - Given two files with the same content
  - When a scan runs
  - Then the total holds both sizes

## Dependencies
- None
