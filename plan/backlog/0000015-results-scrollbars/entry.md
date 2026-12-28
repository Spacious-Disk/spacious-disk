---
title: "Backlog Entry: 0000015 - results-scrollbars"
summary: "The Folders results show no scrollbar, and the sidebar, chart, and view picker disappear."
status: "open"
priority: "high"
theme: "layout"
---
# Backlog Entry: 0000015 - results-scrollbars

**Source feature:** none (human request)

**Source phase:** none (human request)

**Deferral source:** human request

**Date filed:** 2026-12-28

---

## Problem

After a scan of Home (1,085,314 items), the folder list in the **Folders** view shows no scrollbar. The Mac has **Show scroll bars** set to **Always**, so the list should show one.

The human's screenshot, in dark mode, shows more faults in the same window:

- The list card runs past the top and bottom edges of the window, and its rows slide under the toolbar.
- The view picker, the breadcrumbs, and the chart card are missing.
- The sidebar is blank, with no locations and no disk gauge.

**Likely cause, not proven:** the content is taller than the window. The scrollbar, the chart, and the sidebar items would then sit outside the visible area. The places to check are:

- `FolderBrowser` and its `list` in `src/spacious/Views/ResultsView.swift`
- the `NavigationSplitView` in `src/spacious/Views/ContentView.swift`
- the window frame in `src/spacious/SpaciousApp.swift`

Nobody has checked whether **Largest Files** and **Suggestions** have the same fault.

The screenshot is `plan/current/scrollbars-missing.webp` on the human's Mac. It shows the names of private folders, so it stays out of this public repository.

## Suggested Action

Reproduce the fault in a window with a folder of many items, then keep the content inside the window height. Check that each list shows its scrollbar, and that the sidebar, the picker, and the chart stay visible while the list scrolls. Test all three views at the default and the minimum window size.

## Why Deferred

The human asked for a backlog entry. No feature run is active, and the north star has the status `achieved`.
