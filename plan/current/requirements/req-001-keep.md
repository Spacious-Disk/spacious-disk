---
title: "Requirement: REQ-001 - keep"
summary: "The app keeps several scans of a location."
status: "active"
version: "0.33.0"
---
# Requirement: REQ-001 - keep

**Feature:** 0000035-scan-history
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I compare the disk with an earlier scan, so that I can see what grew.

## Functional Requirements
- Each finished scan joins the history.
- A full history drops the scan that matters least.

## Acceptance Criteria
- [ ] AC-1: Limit
  - Given a full history
  - When another scan ends
  - Then 10 scans stay, with the first and the newest among them
- [ ] AC-2: Restart
  - Given two scans of a folder
  - When the app starts again
  - Then the rows still show what changed

## Dependencies
- None
