#!/usr/bin/env bash
set -euo pipefail

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "package_macos_app.sh must run on a macOS host" >&2
  exit 1
fi

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP_NAME="Honk300"
BUNDLE_ID="dev.emmetts.honk300"
# Stamp the bundle version from HONK300_VERSION (the release workflow passes the resolved tag
# without its leading `v`); default to 0.0.0 for local/unversioned staging.
VERSION="${HONK300_VERSION:-0.0.0}"
TAG="${HONK300_TAG:-v$VERSION}"
COMMIT="${HONK300_COMMIT:-$(git -C "$ROOT" rev-parse HEAD)}"
IDENTITY="${MACOS_SIGN_IDENTITY:--}"
KEYCHAIN="${MACOS_SIGN_KEYCHAIN:-}"
[[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || {
  echo "invalid bundle version: $VERSION" >&2
  exit 1
}
[[ "$TAG" == "v$VERSION" ]] || {
  echo "bundle tag $TAG does not match version $VERSION" >&2
  exit 1
}
[[ "$COMMIT" =~ ^[0-9a-fA-F]{40}$ ]] || {
  echo "bundle commit is not a full hexadecimal SHA" >&2
  exit 1
}
COMMIT="$(printf '%s' "$COMMIT" | tr '[:upper:]' '[:lower:]')"
STAGE_DIR="${1:-"$ROOT/target/dist/macos-universal2"}"
APP_DIR="$STAGE_DIR/$APP_NAME.app"
CONTENTS_DIR="$APP_DIR/Contents"
MACOS_DIR="$CONTENTS_DIR/MacOS"
RESOURCES_DIR="$CONTENTS_DIR/Resources"
BIN="$MACOS_DIR/honk300"
SETTINGS_BIN="$MACOS_DIR/honk300-settings"

cd "$ROOT"

cargo build --release --target x86_64-apple-darwin
cargo build --release --target aarch64-apple-darwin

python3 "$ROOT/script/build_settings.py" --target x86_64-apple-darwin --output "$ROOT/target/settings-macos/x86_64"
python3 "$ROOT/script/build_settings.py" --target aarch64-apple-darwin --output "$ROOT/target/settings-macos/arm64" --skip-install

rm -rf "$APP_DIR"
mkdir -p "$MACOS_DIR" "$RESOURCES_DIR"

lipo -create \
  "$ROOT/target/x86_64-apple-darwin/release/honk300" \
  "$ROOT/target/aarch64-apple-darwin/release/honk300" \
  -output "$BIN"
chmod 755 "$BIN"
lipo -create "$ROOT/target/settings-macos/x86_64/honk300-settings" \
  "$ROOT/target/settings-macos/arm64/honk300-settings" -output "$SETTINGS_BIN"
chmod 755 "$SETTINGS_BIN"
lipo "$SETTINGS_BIN" -verify_arch x86_64
lipo "$SETTINGS_BIN" -verify_arch arm64
ditto "$ROOT/target/settings-macos/arm64/NATIVE_SDK_LICENSE.txt" "$RESOURCES_DIR/NATIVE_SDK_LICENSE.txt"
ditto "$ROOT/target/settings-macos/arm64/NATIVE_SDK_FONT_LICENSE.txt" "$RESOURCES_DIR/NATIVE_SDK_FONT_LICENSE.txt"

ditto "$ROOT/LICENSE" "$RESOURCES_DIR/LICENSE"
ditto "$ROOT/THIRD_PARTY_ASSETS.md" "$RESOURCES_DIR/THIRD_PARTY_ASSETS.md"
ditto "$ROOT/packaging/macos/Configure Honk300.command" \
  "$RESOURCES_DIR/Configure Honk300.command"
chmod 755 "$RESOURCES_DIR/Configure Honk300.command"
ditto "$ROOT/packaging/macos/Update Honk300.command" \
  "$RESOURCES_DIR/Update Honk300.command"
chmod 755 "$RESOURCES_DIR/Update Honk300.command"
ditto "$ROOT/settings/assets/icon.png" \
  "$RESOURCES_DIR/Goose-status.png"

# Keep the receipt/TCC-owned bundle location while Finder and Spotlight show Goose through
# the standard localized display name. Use the high-resolution Dock portrait
# here. The separate status image above must retain a transparent silhouette.
mkdir -p "$RESOURCES_DIR/en.lproj"
printf 'CFBundleDisplayName = "Goose";\nCFBundleName = "Goose";\n' > "$RESOURCES_DIR/en.lproj/InfoPlist.strings"
(
  # Finder adds a second gray tile to 16 and 32 pixel bitmaps. Let IconServices
  # scale from 64 px for small views. A fresh directory excludes stale sizes.
  scratch="$(mktemp -d "$STAGE_DIR/launcher.XXXXXX")"
  trap 'rm -rf "$scratch"' EXIT
  iconset="$scratch/Goose.iconset"
  mkdir "$iconset"
  for size in 32 128 256 512; do
    if ((size > 32)); then
      sips -z "$size" "$size" "$ROOT/settings/assets/launcher/Goose.png" --out "$iconset/icon_${size}x${size}.png" >/dev/null
    fi
    doubled=$((size * 2))
    sips -z "$doubled" "$doubled" "$ROOT/settings/assets/launcher/Goose.png" --out "$iconset/icon_${size}x${size}@2x.png" >/dev/null
  done
  iconutil -c icns "$iconset" -o "$RESOURCES_DIR/Goose.icns"
)

cat > "$CONTENTS_DIR/Info.plist" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN"
  "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleDevelopmentRegion</key>
  <string>en</string>
  <key>CFBundleDisplayName</key>
  <string>Honk300</string>
  <key>CFBundleExecutable</key>
  <string>honk300</string>
  <key>CFBundleIdentifier</key>
  <string>$BUNDLE_ID</string>
  <key>CFBundleInfoDictionaryVersion</key>
  <string>6.0</string>
  <key>CFBundleName</key>
  <string>Honk300</string>
  <key>CFBundleIconFile</key>
  <string>Goose.icns</string>
  <key>CFBundlePackageType</key>
  <string>APPL</string>
  <key>CFBundleShortVersionString</key>
  <string>$VERSION</string>
  <key>CFBundleVersion</key>
  <string>$VERSION</string>
  <key>Honk300ReleaseTag</key>
  <string>$TAG</string>
  <key>Honk300ReleaseCommit</key>
  <string>$COMMIT</string>
  <key>LSMinimumSystemVersion</key>
  <string>11.0</string>
  <key>LSUIElement</key>
  <true/>
  <key>NSHighResolutionCapable</key>
  <true/>
</dict>
</plist>
PLIST

plutil -lint "$CONTENTS_DIR/Info.plist"
lipo "$BIN" -verify_arch x86_64
lipo "$BIN" -verify_arch arm64
if [[ "$IDENTITY" == "-" ]]; then
  codesign --force --options runtime --sign - "$SETTINGS_BIN"
  codesign --force --options runtime --sign - "$BIN"
  codesign --force --options runtime --sign - "$APP_DIR"
else
  if [[ -n "$KEYCHAIN" ]]; then
    codesign --keychain "$KEYCHAIN" --force --options runtime --timestamp --sign "$IDENTITY" "$SETTINGS_BIN"
    codesign --keychain "$KEYCHAIN" --force --options runtime --timestamp --sign "$IDENTITY" "$BIN"
    codesign --keychain "$KEYCHAIN" --force --options runtime --timestamp --sign "$IDENTITY" "$APP_DIR"
  else
    codesign --force --options runtime --timestamp --sign "$IDENTITY" "$SETTINGS_BIN"
    codesign --force --options runtime --timestamp --sign "$IDENTITY" "$BIN"
    codesign --force --options runtime --timestamp --sign "$IDENTITY" "$APP_DIR"
  fi
fi
codesign --verify --strict "$SETTINGS_BIN"
codesign --verify --strict "$BIN"
codesign --verify --strict "$APP_DIR"

echo "Staged $APP_DIR"
