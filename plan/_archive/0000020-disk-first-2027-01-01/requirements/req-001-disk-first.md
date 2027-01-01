---
title: "Requirement: REQ-001 - disk-first"
summary: "A new window opens on the startup disk."
status: "active"
version: "0.18.0"
---
# Requirement: REQ-001 - disk-first

**Feature:** 0000020-disk-first
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I open the app and scan my whole disk with one click, so that I see all my used space.

## Functional Requirements
- A new window selects the startup disk.
- The sidebar lists the disks above the folders.
- The app shows the real name of the startup disk.

## Acceptance Criteria
- [ ] AC-1: First location
  - Given a new window
  - When it opens
  - Then it shows the startup disk, ready to scan
- [ ] AC-2: Real name
  - Given a startup disk with any name
  - When the app shows the disk
  - Then the name matches the one in Finder

## Dependencies
- None
