#!/bin/bash
# Point the cask at a published Alpha release, after checking the published file. macOS only.
# Alpha's script/release.sh runs this. By hand:
#   EXPECTED_TEAM_ID=... script/update.sh <version> [<expected sha256>]
set -euo pipefail
cd "$(dirname "$0")/.."
version="${1:?usage: script/update.sh <version> [<sha256>]}"; expected="${2:-}"
[[ "$version" =~ ^[0-9]+\.[0-9]+(\.[0-9]+)?$ ]] || { echo "Unexpected version $version" >&2; exit 1; }
cask=Casks/aerospace-alpha.rb
[ -z "$(git status --porcelain)" ] || { echo "The tap has uncommitted changes" >&2; exit 1; }
[ "$(git branch --show-current)" = main ] || { echo "The tap isn't on main" >&2; exit 1; }
git pull -q --ff-only origin main

old="$(sed -nE 's/^  version "([0-9.]+)"$/\1/p' "$cask")"
[ -n "$old" ] || { echo "No version in the cask" >&2; exit 1; }
# Never move people back to an older version.
[ "$(printf '%s\n%s\n' "$old" "$version" | sort -V | tail -1)" = "$version" ] || { echo "$version is older than $old" >&2; exit 1; }

work="$(mktemp -d)"; trap 'rm -rf "$work"' EXIT
curl --fail --silent --show-error --location --proto '=https' --proto-redir '=https' --retry 5 --retry-all-errors -o "$work/alpha.zip" \
    "https://github.com/JasonBates/AeroSpace-Alpha/releases/download/v$version/AeroSpace-Alpha-v$version.zip"
./script/verify-release.sh "$work/alpha.zip" "$version"
sha256="$(shasum -a 256 "$work/alpha.zip" | cut -d' ' -f1)"
[ -z "$expected" ] || [ "$sha256" = "$expected" ] || { echo "The published file isn't the one that was built" >&2; exit 1; }

sed -i '' -E "s/^  version \".*\"\$/  version \"$version\"/; s/^  sha256 \".*\"\$/  sha256 \"$sha256\"/" "$cask"
if git diff --quiet; then echo "The cask already has $version"; exit 0; fi
brew style "$cask"
git commit -qm "aerospace-alpha $version" "$cask"
git push -q origin main
echo "Homebrew now installs $version"
