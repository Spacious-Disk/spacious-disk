---
title: "Migration: Exclusions"
summary: "`exclusions`, and `excluded` in a saved scan."
status: "accepted"
---
# Migration - Exclusions

**Feature:** 0000036-exclusions
**Schema version:** 0.6.0 to 0.7.0
**Destructive:** no
**Decided by:** agent

## Change

- The preference `exclusions` holds the rules for what a scan leaves out, one on each line.
- A saved scan gets the optional field `excluded`, the number of items that the rules left out.

## Effect on stored data

No stored value changes. A missing key means no rule, and a missing field means 0.

## Rollback

Remove the key from `SettingsKey` and the field from `SavedScan`. Older versions ignore both.
