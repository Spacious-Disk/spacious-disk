---
title: "Migration: Scan statistics"
summary: "`statistics`, an optional field in a saved scan."
status: "accepted"
---
# Migration - Scan statistics

**Feature:** 0000030-statistics
**Schema version:** 0.3.0 to 0.4.0
**Destructive:** no
**Decided by:** agent

## Change

A saved scan gains the optional field `statistics`. It holds the files by extension and by age.

## Effect on stored data

The app still reads a file without the field. It then counts the files in the saved tree. An older version ignores the field.

## Rollback

Remove the field from `SavedScan`. The app ignores it in each file.
