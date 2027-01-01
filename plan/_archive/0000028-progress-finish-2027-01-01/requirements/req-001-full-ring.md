---
title: "Requirement: REQ-001 - full-ring"
summary: "The ring ends full."
status: "active"
version: "0.26.0"
---
# Requirement: REQ-001 - full-ring

**Feature:** 0000028-progress-finish
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see the ring fill up when the scan ends, so that I know the scan has ended.

## Functional Requirements
- After a scan with a percentage, the share is 1.

## Acceptance Criteria
- [ ] AC-1: End
  - Given a scan that shows a percentage
  - When the scan ends
  - Then the share is 1
- [ ] AC-2: No total
  - Given a first folder scan
  - When the scan ends
  - Then the app shows no percentage

## Dependencies
- None
