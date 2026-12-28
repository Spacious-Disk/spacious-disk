---
title: "Requirement: REQ-001 - scanner-tests"
summary: "Unit tests cover the scan."
status: "active"
version: "0.3.0"
---
# Requirement: REQ-001 - scanner-tests

**Feature:** 0000003-scanner-unit-tests
**Source:** US-001
**Priority:** must-have

## User Story

As a contributor, I run `swift test`, so that I know the scan still works.

## Functional Requirements
- A test target covers `DiskScanner` on temporary folders.
- No test reads or moves a file outside its own temporary folder.

## Acceptance Criteria
- [ ] AC-1: Ranking
  - Given a temporary folder with files and subfolders
  - When `DiskScanner` scans it
  - Then the children come biggest first and the total equals their sum
- [ ] AC-2: Options
  - Given each scan option at a set value
  - When `DiskScanner` scans the folder
  - Then the result follows the hidden-file, bundle, and limit options
- [ ] AC-3: Skips
  - Given a symbolic link and an unreadable folder
  - When `DiskScanner` scans the folder
  - Then the link is absent and the unreadable folder has size 0

## Dependencies
- None
