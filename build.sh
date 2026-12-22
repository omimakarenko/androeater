#!/bin/bash
set -eu
cd "$(dirname "$0")"
app="../Androeater.app/Contents"
mkdir -p "$app/MacOS" "$app/Resources"
cp assets/* "$app/Resources/"
cp Info.plist "$app/"
if [ -n "${ADB:-}" ]; then
 cp "$ADB" "$app/Resources/adb"
 cp "$(dirname "$ADB")/NOTICE.txt" "$app/Resources/NOTICE.txt"
 codesign -fs - "$app/Resources/adb"
fi
cargo build --release --locked --offline
swiftc -swift-version 5 -target arm64-apple-macosx14.0 -parse-as-library -import-objc-header ui/bridge.h ui/*.swift -L "${CARGO_TARGET_DIR:-target}/release" -lorbit -o "$app/MacOS/Androeater"
codesign --force --sign - "../Androeater.app"
