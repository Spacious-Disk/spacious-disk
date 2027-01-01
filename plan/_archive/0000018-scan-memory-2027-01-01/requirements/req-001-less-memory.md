---
title: "Requirement: REQ-001 - less-memory"
summary: "A scan keeps a small record of each item."
status: "active"
version: "0.16.0"
---
# Requirement: REQ-001 - less-memory

**Feature:** 0000018-scan-memory
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user with a nearly full disk, I scan the whole disk without the app taking up gigabytes of memory.

## Functional Requirements
- The scan frees the temporary objects of each folder as soon as it has read the folder.
- The files in one folder share the URL of that folder.
- A folder folds its smallest items while the scan still reads it.
- The results stay the same.

## Acceptance Criteria
- [ ] AC-1: Memory for each item
  - Given a folder with thousands of files
  - When the scan ends
  - Then the results take up less memory for each item than the limit in the test
- [ ] AC-2: Paths
  - Given files with spaces, accents, and signs such as `%` in their names
  - When the scan ends
  - Then each path in the results leads to its file
- [ ] AC-3: Real scan
  - Given the Home folder and Macintosh HD
  - When the scan ends
  - Then the peak is less than half of the peak before the change

## Dependencies
- None
