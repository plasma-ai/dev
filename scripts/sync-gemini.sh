#!/usr/bin/env bash
set -euo pipefail

# Sync global Gemini / Antigravity config into ~/.gemini
# ------------------------------------------------------
#
# Usage: sync-gemini.sh [options]
#
# Merges dev/gemini/settings.json into ~/.gemini/antigravity-cli/settings.json,
# preserving machine-local runtime keys such as model, trustedWorkspaces, and
# gcp. Nested objects merge key by key; an array in the dev file replaces the
# live array.
#
# Keep only non-default values in the dev file: the CLI removes keys set to
# their defaults when it starts, which --check then reports as drift. A key
# removed from the dev file keeps its last value in the live file and is no
# longer checked; reset it there, for example with /config.
#
# With --check, reports any drift to stderr and exits 1 without modifying
# ~/.gemini.

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEV_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

# parse options
CHECK=false

usage() {
    cat <<USAGE
Usage: sync-gemini.sh [options]

Sync global Gemini / Antigravity config from dev/gemini into ~/.gemini.

Options:
    --check      Report drift without modifying ~/.gemini (exit 1 on drift)
    --help|-h    Show this help message
USAGE
    exit "${1:-0}"
}

while [[ $# -gt 0 ]]; do
    case $1 in
        --help | -h) usage ;;
        --check)
            CHECK=true
            shift
            ;;
        *)
            echo "Error: unknown option: $1" >&2
            usage 1
            ;;
    esac
done

# require jq
if ! command -v jq &>/dev/null; then
    echo "Error: jq is required to sync Antigravity settings" >&2
    exit 1
fi

# resolve the settings source and destination
SOURCE="$DEV_DIR/gemini/settings.json"
DEST="$HOME/.gemini/antigravity-cli/settings.json"

# report drift without modifying ~/.gemini
if [[ "$CHECK" == true ]]; then
    STATUS=0
    if [[ ! -e "$DEST" && ! -L "$DEST" ]]; then
        echo "Warning: $DEST does not exist" >&2
        STATUS=1
    elif [[ -L "$DEST" ]]; then
        echo "Warning: $DEST is a symlink (expected a merged regular file)" >&2
        STATUS=1
    elif [[ ! -s "$DEST" ]]; then
        echo "Warning: $DEST is empty" >&2
        STATUS=1
    elif ! jq -e 'type == "object"' "$DEST" &>/dev/null; then
        echo "Warning: $DEST is not a valid JSON object" >&2
        STATUS=1
    else
        # list the keys that merging dev would change in the live file
        DIFF_KEYS="$(
            jq -r --slurpfile want "$SOURCE" '
                . as $live
                | $want[0]
                | to_entries
                | map(select(($live * {(.key): .value}) != $live) | .key)
                | join(", ")
            ' "$DEST"
        )"
        if [[ -n "$DIFF_KEYS" ]]; then
            echo "Warning: $DEST differs from dev ($DIFF_KEYS)" >&2
            STATUS=1
        fi
    fi
    exit "$STATUS"
fi

# merge Antigravity CLI settings atomically with 0600 permissions
DEST_DIR="$(dirname "$DEST")"
mkdir -p "$DEST_DIR"
TMP="$(mktemp "$DEST_DIR/.settings.json.XXXXXX")"
trap 'rm -f "${TMP:-}"' EXIT
if [[ -f "$DEST" && -s "$DEST" ]]; then
    # refuse to merge into a live file that is not a JSON object
    if ! jq -e 'type == "object"' "$DEST" &>/dev/null; then
        echo "Error: $DEST is not a valid JSON object" >&2
        exit 1
    fi
    jq -s '.[0] * .[1]' "$DEST" "$SOURCE" >"$TMP"
else
    jq '.' "$SOURCE" >"$TMP"
fi
chmod 600 "$TMP"
mv "$TMP" "$DEST"
trap - EXIT
echo "Merged gemini/settings.json into $DEST"
