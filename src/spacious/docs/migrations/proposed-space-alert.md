---
title: "Migration: Space alert"
summary: "`lowSpaceLimit` and `notifyLowSpace`."
status: "accepted"
---
# Migration - Space alert

**Feature:** 0000038-space-alert
**Schema version:** 0.7.0 to 0.8.0
**Destructive:** no
**Decided by:** agent

## Change

- The preference `lowSpaceLimit` holds the limit for a low disk in GB. The value 0 turns the alert off.
- The preference `notifyLowSpace` turns on a notification of macOS.

## Effect on stored data

No stored value changes. A missing key means 10 GB and no notification.

## Rollback

Remove both keys from `SettingsKey`. Older versions ignore them.
