---
title: "Security Report - 0000035-scan-history"
summary: "Security review of the scan history."
status: "active"
version: "0.33.0"
---
# Security Report - 0000035-scan-history

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| The app keeps more names of private files | `src/spacious/Model/ScanHistory.swift` | Medium | Only the user account can open the files. The setting turns the history off and moves it to the Trash |
| A damaged index could name a wrong file | `src/spacious/Model/ScanHistory.swift` | Low | The app accepts slots 0 to 9 only, and checks the date and the path of each scan |

## Areas reviewed

- **Injection points:** the store decodes property lists with `Codable` only.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** the name of each folder is a digest, and the name of each file is a number.
- **Dependency risk:** none added.
- **Data exposure:** the history stays on this Mac.

## Risk register

- R-001: closed. A scan of a macOS system folder with 294,805 items takes 386 KB.
