#!/bin/bash
# Check a downloaded Alpha release before the cask may point at it. macOS only.
# Usage: EXPECTED_TEAM_ID=... script/verify-release.sh <zip> <version>
set -euo pipefail
zip="$1"; version="$2"
: "${EXPECTED_TEAM_ID:?set EXPECTED_TEAM_ID to the Apple team that signs Alpha}"
[[ "$EXPECTED_TEAM_ID" =~ ^[A-Z0-9]{10}$ ]] || { echo "EXPECTED_TEAM_ID is malformed" >&2; exit 1; }
work="$(mktemp -d)"; trap 'rm -rf "$work"' EXIT
/usr/bin/ditto -x -k "$zip" "$work"
root="$work/AeroSpace-Alpha-v$version"
app="$root/AeroSpace.app"; cli="$root/bin/aerospace"
requirement="=anchor apple generic and certificate 1[field.1.2.840.113635.100.6.2.6] exists and certificate leaf[field.1.2.840.113635.100.6.1.13] exists and certificate leaf[subject.OU] = \"$EXPECTED_TEAM_ID\""
for item in "$app" "$cli"; do
    /usr/bin/codesign --verify --strict --deep -R "$requirement" "$item" ||
        { echo "Not signed by the expected developer: ${item#"$root"/}" >&2; exit 1; }
    /usr/bin/codesign --verify --strict -R "=notarized" --check-notarization "$item" ||
        { echo "Not notarized by Apple: ${item#"$root"/}" >&2; exit 1; }
done
/usr/bin/xcrun stapler validate -q "$app"
[ "$(/usr/libexec/PlistBuddy -c 'Print CFBundleIdentifier' "$app/Contents/Info.plist")" = bobko.aerospace ] ||
    { echo "Unexpected bundle identifier" >&2; exit 1; }
[ "$(/usr/libexec/PlistBuddy -c 'Print CFBundleShortVersionString' "$app/Contents/Info.plist")" = "$version" ] ||
    { echo "The app does not report version $version" >&2; exit 1; }
echo "Verified: Alpha $version is signed by the expected developer and notarized"
