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
  - Given the same folders
  - When a scan runs
  - Then the list has one entry for the file
- [ ] AC-3: Separate files
  - Given two files with the same content
  - When a scan runs
  - Then the total holds both sizes
- [ ] AC-4: Repeat scan
  - Given one scanner
  - When it scans the same folder twice
  - Then both totals match
- [ ] AC-5: Outside check
  - Given a folder with links
  - When the agent runs `du` on it
  - Then both totals match
- [ ] AC-6: Speed
  - Given 100,000 files
  - When the agent times the old and the new scan
  - Then the new scan is at most 10% slower

## Dependencies
- None
