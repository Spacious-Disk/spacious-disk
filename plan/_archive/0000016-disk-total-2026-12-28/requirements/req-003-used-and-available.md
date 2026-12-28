---
title: "Requirement: REQ-003 - used-and-available"
summary: "The app says Used and Available."
status: "active"
version: "0.14.0"
---
# Requirement: REQ-003 - used-and-available

**Feature:** 0000016-disk-total
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see all the used space on a disk, so that I know how much the scan can't explain.

## Functional Requirements
- Used and Available add up to the disk size.
- Files that macOS can clear count as Used.

## Acceptance Criteria
- [ ] AC-1: Gauge
  - Given the startup disk
  - When the sidebar appears
  - Then the gauge shows Used and Available, and both match `df`

## Dependencies
- REQ-001
