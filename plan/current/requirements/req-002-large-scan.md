---
title: "Requirement: REQ-002 - large-scan"
summary: "A large scan stays fast and small."
status: "active"
version: "0.4.0"
---
# Requirement: REQ-002 - large-scan

**Feature:** 0000004-verification-checklist
**Source:** US-002
**Priority:** must-have

## User Story

As a Mac user, I scan a large folder quickly, so that the app stays usable.

## Functional Requirements
- The scan of 100,000 files takes under 10 s and under 500 MB.

## Acceptance Criteria
- [ ] AC-1: Large scan
  - Given a temporary folder of 100,000 files
  - When a release build scans it
  - Then the scan ends in under 10 s with a peak under 500 MB

## Dependencies
- None
