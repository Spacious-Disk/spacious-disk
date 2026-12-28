---
title: "Requirement: REQ-002 - accuracy"
summary: "The total matches the disk, and the scan stays fast."
status: "active"
version: "0.9.0"
---
# Requirement: REQ-002 - accuracy

**Feature:** 0000009-hard-link-dedup
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I see each file counted once, so that the totals match the disk.

## Functional Requirements
- Each scan starts with an empty register.
- The scan stays within 10% of its old time.

## Acceptance Criteria
- [ ] AC-1: Repeat scan
  - Given one scanner
  - When it scans the same folder twice
  - Then both totals match
- [ ] AC-2: Outside check
  - Given a folder with links
  - When the agent runs `du` on it
  - Then both totals match
- [ ] AC-3: Speed
  - Given 100,000 files
  - When the agent times the old and the new scan
  - Then the new scan is at most 10% slower

## Dependencies
- REQ-001
