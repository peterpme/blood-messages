#!/bin/sh
# Builds "build/Blood Messages.app". macOS ties Full Disk Access to the exact build,
# so after running this again, remove the app from that list and add it back.
set -e
cd "$(dirname "$0")"
app="build/Blood Messages.app/Contents"
mkdir -p "$app/MacOS" "$app/Resources"
cp icon.icns "$app/Resources/icon.icns"
blood build --release -o "$app/MacOS/messages"
cat > "$app/Info.plist" <<'P'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
<key>CFBundleExecutable</key><string>messages</string>
<key>CFBundleIdentifier</key><string>local.blood-messages</string>
<key>CFBundleName</key><string>Blood Messages</string>
<key>CFBundleIconFile</key><string>icon</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleShortVersionString</key><string>0.1.0</string>
<key>LSMinimumSystemVersion</key><string>15.0</string>
<key>NSHighResolutionCapable</key><true/>
<key>NSAppleEventsUsageDescription</key><string>Blood Messages asks Messages to send what you write.</string>
</dict></plist>
P
codesign --force --sign - "build/Blood Messages.app"
