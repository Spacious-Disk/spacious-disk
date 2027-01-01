---
title: "Requirement: REQ-001 - progress"
summary: "A scan shows an approximate percentage when the app knows the total."
status: "active"
version: "0.21.0"
---
# Requirement: REQ-001 - progress

**Feature:** 0000023-scan-progress
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see how far a scan is, so that I know whether to wait.

## Functional Requirements
- A first disk scan compares the found space with Used, without the macOS volumes.
- A rescan compares the found space with the total of the scan before it.
- The percentage never reaches 100 before the scan ends.

## Acceptance Criteria
- [ ] AC-1: Disk scan
  - Given a disk with a known Used figure
  - When the scan runs
  - Then the percentage follows the found space
- [ ] AC-2: Rescan
  - Given a folder with finished results
  - When the user scans it again
  - Then the app expects the same total
- [ ] AC-3: First folder scan
  - Given a folder without results
  - When the scan runs
  - Then the screen shows no percentage

## Dependencies
- None
