#!/usr/bin/env bash
# Baut Ringuhr.app (Apple Silicon + Intel) sowie Ringuhr.dmg und Ringuhr-mac.zip in mac/dist.
# Läuft auf macOS mit installierten Xcode-Kommandozeilenwerkzeugen.
set -euo pipefail
cd "$(dirname "$0")"
VERSION="${VERSION:-1.0}"
BUILD="${BUILD:-1}"
OUT=dist
APP="$OUT/Ringuhr.app"

rm -rf "$OUT" && mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources/web" "$OUT/tmp"

# 1. Programm für beide Prozessoren übersetzen und zusammenfügen
for arch in arm64 x86_64; do
  swiftc -O -target "$arch-apple-macos11.0" -framework Cocoa -framework WebKit \
    Ringuhr.swift -o "$OUT/tmp/Ringuhr-$arch"
done
lipo -create "$OUT/tmp/Ringuhr-arm64" "$OUT/tmp/Ringuhr-x86_64" -output "$APP/Contents/MacOS/Ringuhr"

# 2. Uhr mit eingebetteten Schriften
python3 inline_fonts.py ../index.html "$APP/Contents/Resources/web/index.html"

# 3. Symbol
ICONSET="$OUT/tmp/AppIcon.iconset"; mkdir -p "$ICONSET"
for s in 16 32 128 256 512; do
  sips -z $s $s AppIcon.png --out "$ICONSET/icon_${s}x${s}.png" >/dev/null
  sips -z $((s*2)) $((s*2)) AppIcon.png --out "$ICONSET/icon_${s}x${s}@2x.png" >/dev/null
done
iconutil -c icns "$ICONSET" -o "$APP/Contents/Resources/AppIcon.icns"

# 4. Info.plist
sed -e "s/__VERSION__/$VERSION/" -e "s/__BUILD__/$BUILD/" Info.plist > "$APP/Contents/Info.plist"
printf 'APPL????' > "$APP/Contents/PkgInfo"

# 5. Ad-hoc signieren (ohne Apple-Entwicklerkonto; nötig, damit es auf Apple Silicon startet)
codesign --force --deep --sign - "$APP"
codesign --verify --verbose "$APP"
lipo -info "$APP/Contents/MacOS/Ringuhr"

# 6. Verpacken: ZIP und DMG (mit Verknüpfung zum Programme-Ordner)
ditto -c -k --keepParent "$APP" "$OUT/Ringuhr-mac.zip"
DMGSRC="$OUT/tmp/dmg"; mkdir -p "$DMGSRC"
cp -R "$APP" "$DMGSRC/" && ln -s /Applications "$DMGSRC/Programme"
hdiutil create -volname "Ringuhr" -srcfolder "$DMGSRC" -ov -format UDZO "$OUT/Ringuhr.dmg" >/dev/null
rm -rf "$OUT/tmp"
ls -la "$OUT"
