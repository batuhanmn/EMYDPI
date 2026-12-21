#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/.."
arch=$(uname -m)
export MACOSX_DEPLOYMENT_TARGET=13.0
version=2.4.0-beta.1
out=$(mktemp -d)
app="$out/disk/EMYDPI.app"
mkdir -p "$app/Contents/"{Helpers,MacOS,Resources} dist
PYTHONPATH=linux python3 macos/test_engine.py
PYTHONPATH=linux python3 macos/test_proxy.py
mkdir "$out/AppIcon.iconset"
swift macos/Icon.swift "$out/AppIcon.iconset"
iconutil -c icns "$out/AppIcon.iconset" -o "$app/Contents/Resources/AppIcon.icns"
python3 -m PyInstaller --clean --noconfirm --onefile --name emy-engine --paths linux \
  --add-data "macos/hosts.sh:." --distpath "$app/Contents/Helpers" --workpath "$out/work" --specpath "$PWD" macos/engine.py
swiftc -swift-version 5 -parse-as-library -O -target "$arch-apple-macosx13.0" macos/Emy.swift -o "$app/Contents/MacOS/EMYDPI"
cat > "$app/Contents/Info.plist" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<plist version="1.0"><dict>
<key>CFBundleIconFile</key><string>AppIcon</string>
<key>CFBundleName</key><string>EMYDPI</string>
<key>CFBundleExecutable</key><string>EMYDPI</string>
<key>CFBundlePackageType</key><string>APPL</string>
<key>CFBundleIdentifier</key><string>com.yigitislamoglu.emydpi</string>
<key>CFBundleShortVersionString</key><string>$version</string>
<key>CFBundleVersion</key><string>2401</string>
<key>LSMinimumSystemVersion</key><string>13.0</string>
<key>NSHighResolutionCapable</key><true/>
<key>NSAppleEventsUsageDescription</key><string>Seçilen servislerin yerel yönlendirmelerini yönetir.</string>
</dict></plist>
EOF
cp LICENSE "$app/Contents/Resources/"
plutil -lint "$app/Contents/Info.plist"
codesign --force --sign - "$app/Contents/Helpers/emy-engine"
codesign --force --sign - "$app"
codesign --verify --deep --strict "$app"
"$app/Contents/Helpers/emy-engine" modes | grep -x tlsrecmid
"$app/Contents/Helpers/emy-engine" summary
"$app/Contents/MacOS/EMYDPI" --smoke-test
ln -s /Applications "$out/disk/Applications"
hdiutil create -ov -volname EMYDPI -srcfolder "$out/disk" -format UDZO "dist/EMYDPI-macOS-$arch.dmg"
hdiutil verify "dist/EMYDPI-macOS-$arch.dmg"
