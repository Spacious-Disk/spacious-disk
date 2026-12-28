#!/usr/bin/env bash
# Builds a release bundle, "build/Spacious Disk.app", from the Xcode project.
set -euo pipefail
cd "$(dirname "$0")/.."

APP="build/Spacious Disk.app"
PROJECT="SpaciousDisk.xcodeproj"
# The component manifest sets the version, and the project repeats it so that an
# archive made in Xcode has the right one. Stop if the two differ.
VERSION="$(sed -n 's/^version: "\(.*\)"$/\1/p' src/spacious/component.yml)"
[ -n "$VERSION" ] || { echo "No version in src/spacious/component.yml" >&2; exit 1; }
if grep "MARKETING_VERSION = " "$PROJECT/project.pbxproj" | grep -qvF "MARKETING_VERSION = $VERSION;"; then
    echo "Set MARKETING_VERSION to $VERSION in $PROJECT" >&2; exit 1
fi

# The project signs ad hoc, so macOS launches the app on this Mac.
xcodebuild -project "$PROJECT" -scheme "Spacious Disk" -configuration Release \
    -destination "generic/platform=macOS" -derivedDataPath build/xcode -quiet build

rm -rf "$APP"
ditto "build/xcode/Build/Products/Release/Spacious Disk.app" "$APP"
echo "Built $APP"
