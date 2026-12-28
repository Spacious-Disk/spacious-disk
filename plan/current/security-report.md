---
title: "Security Report - 0000005-app-project-and-icon"
summary: "Security review of the app project and icon."
status: "active"
version: "0.5.0"
---
# Security Report - 0000005-app-project-and-icon

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The app has no sandbox, so it can read and trash any file that the user can | `src/spacious/App/Spacious.entitlements` | Low | Accepted in ADR-0008. The app scans whole disks, and it moves items to the Trash only. |
| The ad-hoc signature doesn't prove who built the app | `SpaciousDisk.xcodeproj/project.pbxproj` | Low | Accepted. The human owns Developer ID signing. |

## Areas reviewed

- **Injection points:** `make-app.sh` quotes each value that it reads.
- **Credential handling:** the project holds no team ID, certificate, or secret.
- **Path traversal:** both scripts write to fixed paths in the repository.
- **Dependency risk:** none added.
- **Data exposure:** none. The release build leaves out the debugging entitlement.

## Risk register

- R-001: CI builds the package and the project.
- R-002: still open, because the human hasn't seen the icon.
