#!/usr/bin/env bash
#
# recover_recent.sh — Batch-recover recent VS Code Copilot Chat sessions
#
# Usage:
#   ./recover_recent.sh              # Recover sessions from the last 7 days
#   ./recover_recent.sh 14           # Recover sessions from the last 14 days
#   ./recover_recent.sh 30 ./mydir   # Last 30 days, custom output directory
#

set -euo pipefail

DAYS="${1:-7}"
OUTPUT_DIR="${2:-./recovered}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$OUTPUT_DIR"

echo "Recovering Copilot Chat sessions from the last $DAYS days..."
echo "Output directory: $OUTPUT_DIR"
echo ""

python3 "$SCRIPT_DIR/main.py" --since-days "$DAYS" -o "$OUTPUT_DIR"

echo ""
echo "To import into VS Code:"
echo "  1. Open VS Code"
echo "  2. Cmd+Shift+P → 'Chat: Import Chat…'"
echo "  3. Select a .json file from $OUTPUT_DIR"
echo ""
echo "Note: There is no CLI command to auto-import chats."
echo "      VS Code only supports import via the Command Palette."

# Open the output folder in Finder on macOS for convenience
if [[ "$(uname)" == "Darwin" ]]; then
    echo ""
    read -rp "Open output folder in Finder? [Y/n] " OPEN_FINDER
    OPEN_FINDER="${OPEN_FINDER:-Y}"
    if [[ "$OPEN_FINDER" =~ ^[Yy]$ ]]; then
        open "$OUTPUT_DIR"
    fi
fi
