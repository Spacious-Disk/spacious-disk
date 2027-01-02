---
title: "Requirement: REQ-002 - compare"
summary: "A view lists the biggest changes since a scan."
status: "active"
version: "0.33.0"
---
# Requirement: REQ-002 - compare

**Feature:** 0000035-scan-history
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I compare the disk with an earlier scan, so that I can see what grew.

## Functional Requirements
- The user picks the scan to compare with.
- A chart shows the size over time.

## Acceptance Criteria
- [ ] AC-1: Changes
  - Given two trees with new, removed, and changed items
  - When the app compares them
  - Then each change appears once, at its own place
- [ ] AC-2: Small items
  - Given many small changes in one folder
  - When the app compares them
  - Then one line holds their sum

## Dependencies
- None
