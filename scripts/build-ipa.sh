#!/usr/bin/env bash
# XcodeGen + xcodebuild 构建未签名真机 IPA -> build/prebuilt.ipa
set -euo pipefail
cd "$(dirname "$0")/.."
ROOT="$PWD"
CONFIGURATION="${CONFIGURATION:-Release}"
DERIVED_DATA=build/DerivedData
PRODUCTS="$DERIVED_DATA/Build/Products/${CONFIGURATION}-iphoneos"
APP_PATH="$PRODUCTS/PiliSwift.app"
IPA_PATH=build/prebuilt.ipa

xcodebuild -version
if ! command -v xcodegen >/dev/null 2>&1; then
  brew install xcodegen
fi
xcodegen generate --spec project.yml

mkdir -p build
set +e
xcodebuild \
  -project PiliSwift.xcodeproj \
  -scheme PiliSwift \
  -configuration "$CONFIGURATION" \
  -destination 'generic/platform=iOS' \
  -derivedDataPath "$DERIVED_DATA" \
  CODE_SIGNING_ALLOWED=NO \
  CODE_SIGNING_REQUIRED=NO \
  CODE_SIGN_IDENTITY= \
  build 2>&1 | tee build/xcodebuild.log
build_status=${PIPESTATUS[0]}
set -e
if [ "$build_status" -ne 0 ]; then
  grep -m 20 -E "error:|BUILD FAILED" build/xcodebuild.log | while IFS= read -r line; do
    echo "::error::${line:0:500}"
  done
  exit "$build_status"
fi

staging=$(mktemp -d)
trap 'rm -rf "$staging"' EXIT
mkdir -p "$staging/Payload"
cp -R "$APP_PATH" "$staging/Payload/PiliSwift.app"
chmod -R u+w "$staging/Payload/PiliSwift.app"
if ! /usr/libexec/PlistBuddy -c 'Print :MinimumOSVersion' "$staging/Payload/PiliSwift.app/Info.plist" >/dev/null 2>&1; then
  /usr/libexec/PlistBuddy -c 'Add :MinimumOSVersion string 26.0' "$staging/Payload/PiliSwift.app/Info.plist"
fi
rm -f "$IPA_PATH"
(cd "$staging" && zip -qry "$ROOT/$IPA_PATH" Payload)
echo "built: $IPA_PATH ($(wc -c <"$IPA_PATH" | tr -d ' ') bytes)"
/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$staging/Payload/PiliSwift.app/Info.plist"
