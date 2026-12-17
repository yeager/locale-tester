#!/bin/sh
# Install desktop launchers and matching icons into a prefix or package root.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
destination="${DESTDIR:-}${PREFIX:-/usr/local}"
install -Dm644 "$root/data/icons/locale-tester.svg" "$destination/share/icons/hicolor/scalable/apps/locale-tester.svg"
install -Dm644 "$root/data/icons/se.danielnylander.LocaleTester.svg" "$destination/share/icons/hicolor/scalable/apps/se.danielnylander.LocaleTester.svg"
install -Dm644 "$root/data/se.danielnylander.LocaleTester.desktop" "$destination/share/applications/se.danielnylander.LocaleTester.desktop"
