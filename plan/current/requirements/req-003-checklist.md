---
title: "Requirement: REQ-003 - checklist"
summary: "The checklist states the result of each check."
status: "active"
version: "0.4.0"
---
# Requirement: REQ-003 - checklist

**Feature:** 0000004-verification-checklist
**Source:** US-003
**Priority:** must-have

## User Story

As the owner, I read which checks pass and which need me, so that I know what to look at.

## Functional Requirements
- Section 8 of `HANDOFF.md` marks each check as passed with its evidence, or as open for the human.

## Acceptance Criteria
- [ ] AC-1: Launch
  - Given the app bundle
  - When the agent opens it
  - Then macOS lists it as a foreground app with a window
- [ ] AC-2: Open checks
  - Given section 8 of `HANDOFF.md`
  - When a reader looks up a visual check or a scan of real files
  - Then the check reads as open for the human

## Dependencies
- REQ-001
