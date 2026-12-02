#!/bin/bash
# Build with an existing Apple development identity and provisioning profile.
set -euo pipefail
if [[ $# -ne 3 ]]; then
    echo "Usage: bash ios/package-development.sh TEAM_ID REGISTERED_IPHONE_UDID OUTPUT.ipa" >&2
    exit 2
fi
team=$1
device=$2
output=$3
if [[ -e "$output" || -L "$output" ]]; then
    echo "Choose a new output path." >&2
    exit 2
fi
output="$(cd "$(dirname "$output")" && pwd)/$(basename "$output")"
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
xcodegen generate
xcodebuild -project JanusTrust.xcodeproj -scheme JanusTrust -configuration Release \
    -destination "platform=iOS,id=$device" -derivedDataPath "$work/build" \
    DEVELOPMENT_TEAM="$team" CODE_SIGN_STYLE=Automatic build
app="$work/build/Build/Products/Release-iphoneos/JanusTrust.app"
xcrun lipo "$app/JanusTrust" -verify_arch arm64
codesign --verify --strict "$app"
security cms -D -i "$app/embedded.mobileprovision" > "$work/profile.plist"
codesign -d --entitlements :- "$app" > "$work/entitlements.plist"
python3 - "$work/profile.plist" "$work/entitlements.plist" "$team" "$device" <<'PY'
import datetime
import plistlib
import sys

profile_path, entitlements_path, team, device = sys.argv[1:]
with open(profile_path, "rb") as file:
    profile = plistlib.load(file)
with open(entitlements_path, "rb") as file:
    entitlements = plistlib.load(file)
devices = {udid.lower() for udid in profile.get("ProvisionedDevices", [])}
if team not in profile["TeamIdentifier"] or device.lower() not in devices:
    sys.exit("The profile must cover the specified team and iPhone.")
if entitlements.get("com.apple.developer.team-identifier") != team:
    sys.exit("The app signature belongs to a different team.")
if profile["ExpirationDate"] <= datetime.datetime.now(datetime.timezone.utc).replace(tzinfo=None):
    sys.exit("The provisioning profile has expired.")
PY
mkdir "$work/Payload"
ditto "$app" "$work/Payload/JanusTrust.app"
ditto -c -k --keepParent "$work/Payload" "$work/JanusTrust.ipa"
cp -n "$work/JanusTrust.ipa" "$output"
