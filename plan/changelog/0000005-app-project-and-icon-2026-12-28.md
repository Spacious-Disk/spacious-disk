# Changelog (0000005-app-project-and-icon, 28 Dec 2026)

**Feature:** Build the app from an Xcode project, with an icon
**Version:** 0.5.0
**PR:** [#5](https://github.com/Spacious-Disk/spacious-disk/pull/5). The north-star skill sets the link in its post-merge commit

## What changed

- The app has an icon. A script draws it in every size.
- `SpaciousDisk.xcodeproj` builds the app for Apple silicon and Intel, with the hardened runtime on.
- `make-app.sh` builds from the project. It stops if the project and the manifest hold different versions.
- CI builds the bundle on macOS and checks it.

## Why

The app showed a blank icon, and signing with a Developer ID needs an Xcode project.

## Deviations

- The project repeats the version, so that an archive made in Xcode carries the right one.

## Validation results

- A clean clone passes 29 of 29 tests.
- The built bundle matches 15 of 15 facts.
- Nobody has looked at the icon in Finder or the Dock.

## Skipped phases

None
