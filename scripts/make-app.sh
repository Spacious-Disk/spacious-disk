#!/usr/bin/env bash
# Builds a release bundle, "build/Spacious Disk.app", from the Xcode project.
set -euo pipefail
cd "$(dirname "$0")/.."

APP="build/Spacious Disk.app"
# The component manifest holds the version.
VERSION="$(sed -n 's/^version: "\(.*\)"$/\1/p' src/spacious/component.yml)"
[ -n "$VERSION" ] || { echo "No version in src/spacious/component.yml" >&2; exit 1; }

# The project signs ad hoc, so macOS launches the app on this Mac.
xcodebuild -project SpaciousDisk.xcodeproj -scheme "Spacious Disk" -configuration Release \
    -destination "generic/platform=macOS" -derivedDataPath build/xcode -quiet \
    MARKETING_VERSION="$VERSION" build

rm -rf "$APP"
ditto "build/xcode/Build/Products/Release/Spacious Disk.app" "$APP"
echo "Built $APP"
