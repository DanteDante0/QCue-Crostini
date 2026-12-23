#!/bin/bash
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
cd "$REPO_ROOT"

VERSION="0.1.0"
if [ -f VERSION ]; then
    VERSION="$(tr -d '[:space:]' < VERSION)"
fi
OUT_DIR="$REPO_ROOT/dist"
ARCHIVE_NAME="QCue-v${VERSION}.zip"
STAGE_ROOT="$(mktemp -d)"
trap 'rm -rf "$STAGE_ROOT"' EXIT

mkdir -p "$OUT_DIR"
mkdir -p "$STAGE_ROOT/qcue"

# Prevent macOS AppleDouble (._*) metadata files inside the Linux Mint archive
export COPYFILE_DISABLE=1

rsync -a \
    --exclude='.git' \
    --exclude='.venv' \
    --exclude='__pycache__' \
    --exclude='*.pyc' \
    --exclude='*.pyo' \
    --exclude='.showcue_cache' \
    --exclude='*.autosave' \
    --exclude='dist' \
    --exclude='.DS_Store' \
    --exclude='._*' \
    "$REPO_ROOT/" "$STAGE_ROOT/qcue/"

(
    cd "$STAGE_ROOT"
    rm -f "$OUT_DIR/$ARCHIVE_NAME"
    zip -r -q "$OUT_DIR/$ARCHIVE_NAME" "qcue" -x '*/._*' '*/.DS_Store'
)

echo "Created $OUT_DIR/$ARCHIVE_NAME"
