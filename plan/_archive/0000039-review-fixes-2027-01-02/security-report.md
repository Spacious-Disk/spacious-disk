---
title: "Security Report - 0000039-review-fixes"
summary: "Security review of Fix what a review found."
status: "active"
version: "0.37.0"
---
# Security Report - 0000039-review-fixes

**Overall risk:** low

| Finding | Location | Severity | Mitigation |
|---------|----------|----------|------------|
| A command could reach a hidden item in the details | src/spacious/Views/DetailsView.swift | Medium | Fixed: a closed folder clears the selection |
| The command follows a symbolic link that the user names | src/spacious/Model/CommandLine.swift | Low | It reads only. Links inside the folder stay out |

## Areas reviewed

- **Injection points:** the rules for names no longer use `fnmatch`. The new matcher treats only `*` and `?` as special.
- **Credential handling:** the diff holds no secret.
- **Path traversal:** the command resolves the one link that the user names.
- **Dependency risk:** none added.
- **Data exposure:** none new.

## Risk register

- R-001: mitigated. All 184 older tests still pass.
