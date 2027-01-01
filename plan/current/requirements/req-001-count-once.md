---
title: "Requirement: REQ-001 - count-once"
summary: "A scan of the startup disk counts each file once."
status: "active"
version: "0.15.0"
---
# Requirement: REQ-001 - count-once

**Feature:** 0000017-root-alias
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see each file on the startup disk once, so that the total matches the space in use.

## Functional Requirements
- The scan skips a folder that is the top folder of the scan under a second name.
- Every other folder stays in the scan.

## Acceptance Criteria
- [ ] AC-1: Second name
  - Given the startup disk, which macOS also lists as `/.nofollow`
  - When the scan reads the top folder
  - Then the scan skips the second name
- [ ] AC-2: Other folders
  - Given a folder with ordinary folders in it
  - When the scan ends
  - Then the scan holds every one of them
- [ ] AC-3: Total
  - Given Macintosh HD
  - When the scan ends
  - Then the total equals Used, and the found files take up less than that

## Dependencies
- None
