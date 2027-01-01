---
title: "Requirement: REQ-002 - saved-setting"
summary: "The user can turn saved scans off."
status: "active"
version: "0.25.0"
---
# Requirement: REQ-002 - saved-setting

**Feature:** 0000027-saved-scans
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I open the app and see my last scan, and a new scan shows me what changed.

## Functional Requirements
- A setting controls the store. It is on by default.

## Acceptance Criteria
- [ ] AC-1: Off
  - Given saved scans
  - When the user turns the setting off
  - Then the saved scans move to the Trash, and the app writes no more

## Dependencies
- None
