#!/bin/bash
set -e

REPO="https://github.com/ehpior/claudeplate"
DEST="$HOME/.claude/commands"

echo "Installing claudeplate..."

mkdir -p "$DEST"
temp=$(mktemp -d)
git clone --depth 1 -q "$REPO" "$temp"
cp -r "$temp/commands/"* "$DEST/"
rm -rf "$temp"

echo "Done! Commands installed to $DEST"
