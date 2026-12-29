#!/usr/bin/env zsh
# Builds "Menubar Counter.app" into the build folder next to this script.
# A test build gets its own bundle ID, so it never mixes with the installed app.
# --release builds the real app.
set -euo pipefail
cd "${0:A:h}" || exit 1

APP="build/Menubar Counter.app"
# Signs with the first codesigning identity in the keychain, or ad-hoc when there is none.
sign_id="$(security find-identity -v -p codesigning | sed -n 's/.*"\(.*\)"/\1/p' | head -1)"

rm -rf "${APP:?}"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"

# Without -target, the app only runs on the macOS that built it, or later
swiftc -O -target "$(uname -m)-apple-macos13.0" -o "$APP/Contents/MacOS/MenubarCounter" Sources/*.swift
cp Info.plist "$APP/Contents/"
if [[ "${1:-}" != "--release" ]]; then
    /usr/libexec/PlistBuddy -c "Set :CFBundleIdentifier dev.fred.menubar-counter.dev" \
        -c "Set :CFBundleName Menubar Counter Dev" "$APP/Contents/Info.plist"
fi
cp AppIcon.icns "$APP/Contents/Resources/"
codesign --force --sign "${sign_id:--}" "$APP"

print -r -- "Built $PWD/$APP"
