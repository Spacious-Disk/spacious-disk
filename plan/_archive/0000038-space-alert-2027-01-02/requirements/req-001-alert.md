---
title: "Requirement: REQ-001 - alert"
summary: "The app warns about a disk with little space."
status: "active"
version: "0.36.0"
---
# Requirement: REQ-001 - alert

**Feature:** 0000038-space-alert
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see a notice when a disk has little space left, so that I can act in time.

## Functional Requirements
- A notice names the disk and the space left.
- The user sets the limit, and can turn on a notification of macOS.

## Acceptance Criteria
- [ ] AC-1: Low
  - Given a disk below the limit
  - When the app checks the disks
  - Then a notice shows, and one notification if the user wants it
- [ ] AC-2: Once
  - Given a disk that stays low
  - When the app checks again
  - Then no second notification comes until the disk has recovered
- [ ] AC-3: Small disk
  - Given a disk of 32 GB with 5 GB left and a limit of 10 GB
  - When the app checks it
  - Then no notice shows

## Dependencies
- None
