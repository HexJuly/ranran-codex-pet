#!/usr/bin/env sh
set -eu

SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
SOURCE_DIR="$SCRIPT_DIR/../pet"
TARGET_DIR="${CODEX_HOME:-$HOME/.codex}/pets/ranran"

test -f "$SOURCE_DIR/pet.json"
test -f "$SOURCE_DIR/spritesheet.png"

mkdir -p "$TARGET_DIR"
cp "$SOURCE_DIR/pet.json" "$TARGET_DIR/pet.json"
cp "$SOURCE_DIR/spritesheet.png" "$TARGET_DIR/spritesheet.png"

printf 'Installed Ranran to %s\n' "$TARGET_DIR"
printf '%s\n' 'Open Codex Settings -> Personalization -> Pets, click Refresh, then select custom:ranran.'
