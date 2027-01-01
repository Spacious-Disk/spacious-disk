---
title: "Requirement: REQ-001 - disk-list"
summary: "The sidebar lists each connected disk that the user can change."
status: "active"
version: "0.23.0"
---
# Requirement: REQ-001 - disk-list

**Feature:** 0000025-external-disks
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I pick an external disk in the sidebar, so that I can scan it with one click.

## Functional Requirements
- The list leaves out network disks, hidden volumes, and read-only disks.
- The list changes as soon as a disk comes or goes.
- The gauge shows the disk that the user picks.

## Acceptance Criteria
- [ ] AC-1: Right disks
  - Given local, network, hidden, and read-only disks
  - When the app builds the list
  - Then only local disks that the user can change appear
- [ ] AC-2: Disk goes away
  - Given a scan of an external disk
  - When the disk goes away
  - Then the app stops the scan and drops the results
- [ ] AC-3: Same disk
  - Given a disk in the sidebar
  - When the user picks that disk with the folder picker
  - Then the app uses the row that exists

## Dependencies
- None
