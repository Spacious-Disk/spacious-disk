#!/usr/bin/env bash
# Builds a release binary and wraps it in a double-clickable "Spacious Disk.app".
set -euo pipefail
cd "$(dirname "$0")/.."

swift build -c release
BIN="$(swift build -c release --show-bin-path)/Spacious"
APP="build/Spacious Disk.app"
# The component manifest holds the version.
VERSION="$(sed -n 's/^version: "\(.*\)"$/\1/p' src/spacious/component.yml)"
[ -n "$VERSION" ] || { echo "No version in src/spacious/component.yml" >&2; exit 1; }

rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp "$BIN" "$APP/Contents/MacOS/Spacious"

cat > "$APP/Contents/Info.plist" <<'PLIST'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleName</key><string>Spacious Disk</string>
    <key>CFBundleDisplayName</key><string>Spacious Disk</string>
    <key>CFBundleIdentifier</key><string>io.github.spacious-disk.SpaciousDisk</string>
    <key>CFBundleExecutable</key><string>Spacious</string>
    <key>CFBundlePackageType</key><string>APPL</string>
    <key>CFBundleShortVersionString</key><string>0.0.0</string>
    <key>CFBundleVersion</key><string>1</string>
    <key>LSMinimumSystemVersion</key><string>15.0</string>
    <key>LSApplicationCategoryType</key><string>public.app-category.utilities</string>
    <key>NSHighResolutionCapable</key><true/>
</dict>
</plist>
PLIST
plutil -replace CFBundleShortVersionString -string "$VERSION" "$APP/Contents/Info.plist"

# Ad-hoc sign so macOS will launch it locally.
codesign --force --deep --sign - "$APP"
echo "Built $APP"
