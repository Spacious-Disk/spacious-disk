---
title: "Requirement: REQ-002 - menu"
summary: "The menu of an item offers Quick Look."
status: "active"
version: "0.8.0"
---
# Requirement: REQ-002 - menu

**Feature:** 0000008-quick-look
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user, I press the spacebar to preview a selected file, so that I know what it is before I remove it.

## Functional Requirements
- Both result views show **Quick Look** in the menu of an item.

## Acceptance Criteria
- [ ] AC-1: Menu item
  - Given the source of both views
  - When the agent reads it
  - Then each menu has the item, and it uses the same state

## Dependencies
- REQ-001
