#!/bin/bash
set -e
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR/.."

echo "=== Configuring QCue for Linux ==="
sudo apt-get -o DPkg::Lock::Timeout=120 update
sudo apt-get -o DPkg::Lock::Timeout=120 install -y python3-venv python3-dev build-essential python3-gi \
    gir1.2-gstreamer-1.0 gir1.2-gst-plugins-base-1.0 gstreamer1.0-plugins-good \
    gstreamer1.0-plugins-bad gstreamer1.0-plugins-ugly gstreamer1.0-pipewire \
    gstreamer1.0-libav gstreamer1.0-vaapi i965-va-driver mesa-va-drivers \
    libgl1-mesa-dev libasound2-dev pkg-config libxcb-cursor0 \
    libxcb-icccm4 libxcb-image0 libxcb-keysyms1 libxcb-randr0 \
    libxcb-render-util0 libxcb-shape0 libxcb-xinerama0 libxcb-xfixes0 \
    libxkbcommon-x11-0 libegl1 libwayland-cursor0 libwayland-egl1 \
    ffmpeg

if apt-cache show cpufrequtils >/dev/null 2>&1; then
    sudo apt-get -o DPkg::Lock::Timeout=120 install -y cpufrequtils || true
fi

python3 -m venv --system-site-packages .venv
source .venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
# Optional Cython acceleration (best-effort; skipped cleanly if Python 3.12+ build fails)
pip install "PyOpenGL_accelerate>=3.1.7" || echo "Note: PyOpenGL_accelerate skipped; using pure PyOpenGL + VBOs."

chmod +x scripts/start.sh main.py scripts/package.sh scripts/build_linux_app.sh
echo "=== Setup Complete. Run ./scripts/start.sh or use Start ShowCue Linux.desktop ==="
