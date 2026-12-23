#!/bin/bash
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR/.."

if [ -f ".venv/bin/activate" ]; then
    source .venv/bin/activate
fi

# Only force i965 VA-API driver when explicitly requested or running on older Intel hardware
# (Crostini / newer Intel GPUs use iHD or software decoding).
if [ -n "${LIBVA_DRIVER_NAME:-}" ]; then
    export LIBVA_DRIVER_NAME
fi
export GST_DEBUG=1
export PYTHONUNBUFFERED=1
exec python3 main.py "$@"
