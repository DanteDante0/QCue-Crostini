#!/bin/bash
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR/.."

if [ ! -d ".venv" ]; then
    echo "Virtual environment not found. Running scripts/setup.sh first..."
    ./scripts/setup.sh
fi

source .venv/bin/activate

if ! python3 -c "import PyInstaller" >/dev/null 2>&1; then
    echo "Installing PyInstaller in .venv..."
    pip install pyinstaller
fi

ICON_ARGS=()
if [ -f "QCue pixel tears icon.png" ]; then
    ICON_ARGS+=("--icon" "QCue pixel tears icon.png")
fi

echo "=== Building standalone QCue for Linux ($(uname -m)) ==="
pyinstaller \
    --noconfirm \
    --clean \
    --windowed \
    --name "QCue" \
    "${ICON_ARGS[@]}" \
    --add-data "fixtures:fixtures" \
    --hidden-import ui.main_window \
    --hidden-import ui.theme \
    --hidden-import gi \
    --hidden-import gi.repository.Gst \
    --hidden-import gi.repository.GLib \
    --hidden-import gi.repository.GObject \
    --hidden-import pythonosc \
    --hidden-import mido \
    --hidden-import rtmidi \
    --hidden-import OpenGL \
    --exclude-module PySide6.QtWebEngineCore \
    --exclude-module PySide6.QtWebEngineWidgets \
    --exclude-module PySide6.QtPdf \
    --exclude-module PySide6.QtPdfWidgets \
    main.py

if [ -f "QCue pixel tears icon.png" ]; then
    cp "QCue pixel tears icon.png" "dist/QCue/QCue.png"
    cat > "dist/QCue/QCue.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=QCue
Comment=Show Control System
Exec=$(pwd)/dist/QCue/QCue
Icon=$(pwd)/dist/QCue/QCue.png
Terminal=false
Categories=AudioVideo;
EOF
    chmod +x "dist/QCue/QCue.desktop"
fi

echo "=== Built dist/QCue/QCue ($(uname -m)) ==="
