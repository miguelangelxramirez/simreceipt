#!/bin/bash
# Builds the demo app with swiftc (no Xcode project), installs and relaunches it on a simulator.
# usage: demo/build-and-install.sh <simulator-udid>
set -euo pipefail
udid="$1"
here="$(cd "$(dirname "$0")" && pwd)"
out="${TMPDIR:-/tmp}/simreceipt-demo"
app="$out/Tipjar.app"
rm -rf "$app" && mkdir -p "$app"
sdk="$(xcrun --sdk iphonesimulator --show-sdk-path)"
xcrun --sdk iphonesimulator swiftc -parse-as-library -target arm64-apple-ios17.0-simulator -sdk "$sdk" \
  -O "$here/Tipjar/App.swift" -o "$app/Tipjar"
cat > "$app/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleIdentifier</key><string>dev.simreceipt.tipjar</string>
<key>CFBundleExecutable</key><string>Tipjar</string>
<key>CFBundleName</key><string>Tipjar</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>1.0</string>
<key>CFBundleVersion</key><string>1</string>
<key>MinimumOSVersion</key><string>17.0</string>
<key>UILaunchScreen</key><dict/>
<key>UIDeviceFamily</key><array><integer>1</integer></array>
</dict></plist>
PLIST
codesign -s - --force "$app" >/dev/null 2>&1 || true
xcrun simctl install "$udid" "$app"
xcrun simctl terminate "$udid" dev.simreceipt.tipjar >/dev/null 2>&1 || true
xcrun simctl launch "$udid" dev.simreceipt.tipjar >/dev/null
echo "installed and launched Tipjar on $udid"
