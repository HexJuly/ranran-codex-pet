#!/usr/bin/env sh
set -eu

CODEX_DIR=${CODEX_HOME:-$HOME/.codex}
TARGET_DIR="$CODEX_DIR/pets/ranran"

if [ ! -d "$TARGET_DIR" ]; then
    printf 'Ranran is not installed at %s\n' "$TARGET_DIR"
    exit 0
fi

case "$TARGET_DIR" in
    */pets/ranran) ;;
    *)
        printf 'Unexpected uninstall target: %s\n' "$TARGET_DIR" >&2
        exit 1
        ;;
esac

if [ ! -f "$TARGET_DIR/pet.json" ]; then
    printf 'Refusing to remove a directory without pet.json: %s\n' "$TARGET_DIR" >&2
    exit 1
fi

if ! grep -Eq '"id"[[:space:]]*:[[:space:]]*"ranran"' "$TARGET_DIR/pet.json"; then
    printf 'Refusing to remove a pet whose id is not ranran: %s\n' "$TARGET_DIR" >&2
    exit 1
fi

rm -rf -- "$TARGET_DIR"
printf 'Uninstalled Ranran from %s\n' "$TARGET_DIR"
printf '%s\n' 'Open Codex Settings -> Personalization -> Pets and click Refresh.'
