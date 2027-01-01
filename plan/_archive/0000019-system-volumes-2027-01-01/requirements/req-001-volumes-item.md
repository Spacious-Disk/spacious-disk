---
title: "Requirement: REQ-001 - volumes-item"
summary: "A scan of Macintosh HD names the space of the macOS volumes."
status: "active"
version: "0.17.0"
---
# Requirement: REQ-001 - volumes-item

**Feature:** 0000019-system-volumes
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see how much space the macOS volumes use, so that I know what Full Disk Access can change.

## Functional Requirements
- The scan adds an item for the mounted macOS volumes that share the startup disk.
- The item for the rest has the name "No permission or unidentified".
- Neither item offers an action.

## Acceptance Criteria
- [ ] AC-1: Two items
  - Given a disk with space in use on the macOS volumes
  - When the scan ends
  - Then the results show both items, and all items add up to Used
- [ ] AC-2: Right volumes
  - Given the startup volume, its data volume, and volumes on other disks
  - When the app adds up the macOS volumes
  - Then it leaves all of those out
- [ ] AC-3: Small gap
  - Given found files that leave less space than the volumes use
  - When the scan ends
  - Then the items still add up to the total

## Dependencies
- None
