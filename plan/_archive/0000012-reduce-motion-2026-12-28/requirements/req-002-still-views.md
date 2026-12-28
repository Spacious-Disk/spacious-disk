---
title: "Requirement: REQ-002 - still-views"
summary: "Views with endless motion stand still."
status: "active"
version: "0.12.0"
---
# Requirement: REQ-002 - still-views

**Feature:** 0000012-reduce-motion
**Source:** US-001
**Priority:** must-have

## User Story

As a Mac user with Reduce Motion on, I see changes without movement, so that the app is comfortable to use.

## Functional Requirements
- The welcome icon stops breathing.
- The scanning ring stops spinning and shows a full circle.

## Acceptance Criteria
- [ ] AC-1: Icon and ring
  - Given the welcome and scanning views with the rule on
  - When the agent takes two pictures at different times
  - Then both pictures match

## Dependencies
- REQ-001
