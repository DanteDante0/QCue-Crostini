# QCue-Crostini

> [!NOTE]
> **No Remote Access:** This ChromeOS Crostini (Debian 13 trixie) build has **no LAN/remote access**. Due to ChromeOS Crostini NAT isolation and firewall restrictions, the built-in Web Remote is only reachable locally on the Chromebook (`http://localhost:7777` / `http://100.115.92.26:7777`), not from other devices on your Wi-Fi network, and the container cannot broadcast a Wi-Fi hotspot or Layer-2 Art-Net DMX UDP broadcasts.

QCue is a cross-platform live show control application built with Python, PySide6, GStreamer, and Art-Net DMX. This repository (`QCue-Crostini`) is a fork of [DanteDante0/QCUE](https://github.com/DanteDante0/QCUE) adapted for **ChromeOS Crostini (Debian 13 trixie)**.

## Features

- **Audio Cues**: Waveform viewer, start/end trimming, pitch/speed control, looping & devamp slices, EQ/compressor/delay/filter DSP (with right-click reset to defaults on EQ bands, width, and HPF/LPF at `150 Hz` / `6000 Hz`, clamped to GStreamer's `[-24, +12]` dB range), per-cue main and aux bus sends in the **`Routing`** tab, and per-output latency delay compensation (adjusting delay time auto-enables the toggle).
- **Video, Image & Text Cues**: Multi-point projection mapping (inline surface renaming, integrated output display & Fullscreen/Windowed mode, aspect-locked `16:9`/display-matched mesh canvas with zoom/pan outside the perimeter, automatic Stage Output window for **Test Pattern**), compacted **Cue** / **Transform** / **Filters** sub-tabs, global transform/crop & color filters (with individual `0–100%` blend sliders for B&W, Sepia, Invert, and Colorize both globally and per-cue), per-cue bypass toggle, and vignette masking.
- **Lighting & Art-Net DMX (40 Hz)**:
  - Clean empty patch on new shows with a proactive **`Load patch from show:`** bar to import fixtures, groups, and custom profiles from existing `.cueshow` files; plus CSV/JSON patch export/import.
  - Fixture Groups with 1-click checkable membership and individual fixture selection directly from the Groups tab.
  - HSV color wheel with **21-slot (3×7) persistent favorite colors** underneath (click any empty slot to save the current color; right-click to clear in place without shifting other slots), expanded dimmer/RGBWAUV/extra channel sliders with numeric `%` or `0–255` entry, and 16-bit pan/tilt 2D Stage Pad with editable moving head presets.
  - **Record Cue** & **Update Cue** directly from the Lighting panel (`Duration` drives the transition fade time; edits stage live without autosaving until **Update Cue** is clicked).
- **Chase Library & Effects**:
  - Persistent `ChasePreset` library saved with the show (`+ New`, `- Del`, `Target:` selector, and `Default` pin toggle).
  - Step builder with per-step channel editor (`Step Channels:`), `0 ms`–`60000 ms` step duration (set `0 ms` for nonstop crossfading), configurable crossfade time, live **`▶ Preview Chase`** / **`■ Stop Chase`**, and live slider feedback.
  - Quick **`+ Chase Step`** button next to `● Record Cue` with visual confirmation so you can build looks from any tab without switching panels.
  - Smooth DMX handoff when a `LightCue` triggers while a chase is running.
- **Fade Cues**:
  - No separate Fade tab—select a `FadeCue` and adjust all target parameters directly in the **`Audio`** or **`Video`** tabs (opacity, zoom/scale, position, rotation, crop, color FX, gain, pan, and bus sends).
  - **`Stop Target When Fade Completes`** toggle lives in the **`Basics`** tab.
  - `0 ms` duration fades execute and complete instantly; faded image/text opacity and transforms persist after the fade finishes.
- **Cards Inspector Tab**:
  - Customizable responsive card grid (up to **8 rows × 6 columns**) that expands to fill available space, with auto-shrinking, word-wrapped labels, per-card color picking (saved in `.cueshow`), and **smart reflow** when shrinking rows/columns (original placement restores automatically when expanding back).
  - Click a card to trigger its linked cue immediately (including opening Stage Output for Video/Image/Text cues).
  - Toggle **Edit Mode** to assign cues, edit labels/colors, or drag-and-drop cards to rearrange them. Full undo/redo support.
- **OSC Inspector & Console Library**:
  - Two-card **OSC** tab (**OSC Cue** + **OSC Patches**) with **`New Patch` / `Add` / `Update` / `Remove`** workflow and `Esc` cancel support (overrides Panic shortcut while typing).
  - Bundled offline library (`core/osc_profiles.json`) with **21 mainstream console & VJ presets**: Behringer X32/M32 & Wing, Midas PRO, Yamaha Rivage & CL/QL/TF, DiGiCo SD/Quantum, PreSonus StudioLive, Allen & Heath SQ/dLive/Avantis, REAPER, ETC Eos, grandMA3, ChamSys MagicQ, QLab 5, Resolume Arena/Avenue, TouchDesigner, MadMapper, Millumin, VDMX, Isadora, ArKaos GrandVJ, and Generic OSC.
  - Console-filtered command templates (auto-recalled on reload, including wildcard matching like `/ch/05/mix/fader`), live **dB / % → OSC argument slider**, discrete preset dropdown (e.g. Mute/Unmute), and plain-English inline helper tips on every template.
- **Local-Network Web Remote (No Remote Access on Crostini)**:
  - On ChromeOS Crostini, the Web Remote has **no remote/LAN access** from other devices due to Crostini NAT isolation (only reachable locally on the Chromebook itself at `http://localhost:7777`).
  - Features **GO `[Space]`**, **Pause / Resume `[P]`**, and **Stop `[Esc]`** controls, live **elapsed / remaining** cue timers, per-cue **`×`** fade-out stop buttons (using `Stop Fade Duration`), **row coloring** synced from QCue, collapsible/expandable **Group Cues**, scroll-position preservation across refreshes, and a collapsible responsive **Cards** view matching desktop card colors (up to `8×6`).
  - Debounced disconnect detection (1-second polls, 3 failed attempts) with a full-screen offline warning overlay and no queued/replayed triggers on reconnect.
- **Show Management & Safety**:
  - Unified single-row transport bar with tall **`GO` / `STOP`** buttons (live amber **`Safety On (Xs)`** countdown during double-tap debounce, up to `9999 ms`).
  - Two-card **Basics** inspector tab with **per-row background coloring** (8 swatches + `Custom…` + `Clear`) and **multi-select batch editing** for Armed, Skip when disarmed, Row Color, Pre-Wait, Duration, Post-Wait, Follow Mode, and Fade Stop Target.
  - Saved Shows manager on launch with root-folder autoscanning.
  - Unsaved-changes exit confirmation prompt (**Save & Exit**, **Exit Without Saving**, **Cancel**).
  - Collapsible/expandable **Timeline & Playlist Group cues** with flexible drag-and-drop anywhere inside or outside a group (full undo/redo).
  - Active / Running Cues sidebar with per-cue **`×`** fade-out stop buttons (using `Stop Fade Duration`) and **`Pause / Resume All`**.
  - Persistent cue-table column widths (`QSettings`), live **`All Systems OK`** / preflight checker (including broken Card link validation), Show Lock, Audition mode, `V` preview restart, and smooth/hard **Stop** blackout (`Esc`).

## OS Compatibility & Build Files

Each standalone build script must be run on its target OS/architecture (PyInstaller does not cross-compile).

| OS | Launcher | Build File | Underlying Script | Icon | Output |
| --- | --- | --- | --- | --- | --- |
| **macOS 12+ (Intel & Apple Silicon)** | `Start QCue MacOS.command` | `Build QCue.command` | `scripts/build_mac_app.sh` | `QCue pixel tears icon.icns` | `dist/QCue.app` |
| **Windows** | `Start QCue Windows.bat` | `Build QCue Windows.bat` | `scripts/build_win_app.bat` | `QCue pixel tears icon.ico` | `dist\QCue\QCue.exe` |
| **Linux Mint** | `Start ShowCue Linux.desktop` | `Build QCue Linux.sh` | `scripts/build_linux_app.sh` | `QCue pixel tears icon.png` | `dist/QCue/QCue` (+ `QCue.desktop`) |

## Quick Start (macOS 12+ Intel / Apple Silicon)

1. Copy or clone this repository to your Mac:
   ```bash
   git clone https://github.com/DanteDante0/QCUE.git
   ```
2. If macOS blocks the `.command` launchers on first run, run the whitelist command from [scripts/macOS_whitelist_command.txt](scripts/macOS_whitelist_command.txt):
   ```bash
   xattr -cr "Start QCue MacOS.command" "Build QCue.command" scripts/setup_mac.sh scripts/start_mac.sh scripts/build_mac_app.sh && chmod +x "Start QCue MacOS.command" "Build QCue.command" scripts/setup_mac.sh scripts/start_mac.sh scripts/build_mac_app.sh
   ```
3. Double-click **`Start QCue MacOS.command`**. On the first run it will automatically:
   - Check for and install **Homebrew** if missing
   - Run `scripts/setup_mac.sh` to install `python@3.12`, `gstreamer`, `pygobject3`, `ffmpeg`, create `.venv`, and install `requirements.txt`
   - Launch QCue via `scripts/start_mac.sh`

After first-time setup, QCue runs fully offline.

### Building a Standalone Offline `.app`

Double-click **`Build QCue.command`** (or run `./scripts/build_mac_app.sh`) on the target Mac architecture. It uses PyInstaller to bundle Python, Qt, `fixtures/`, GStreamer plugins, GI typelibs, and `QCue pixel tears icon.icns` into `dist/QCue.app`.

- Build on an **Intel Mac** for Intel Macs, or on an **Apple Silicon Mac** for Apple Silicon Macs.
- If copied to another Mac of the same architecture and blocked by Gatekeeper, run `xattr -cr QCue.app` once.

## Quick Start (Windows)

- Double-click **`Start QCue Windows.bat`** to set up (via `scripts/setup_win.bat`) and launch QCue.
- Double-click **`Build QCue Windows.bat`** (or run `scripts\build_win_app.bat`) to build `dist\QCue\QCue.exe` with `QCue pixel tears icon.ico`.

## Quick Start (Linux Mint)

```bash
chmod +x scripts/setup.sh scripts/start.sh "Build QCue Linux.sh" scripts/build_linux_app.sh
./scripts/setup.sh
./scripts/start.sh
```

To build a standalone binary, double-click **`Build QCue Linux.sh`** (or run `./scripts/build_linux_app.sh`), which outputs `dist/QCue/QCue` along with `QCue.desktop` using `QCue pixel tears icon.png`.

## Keyboard Shortcuts

| Shortcut | Action |
| --- | --- |
| `Space` | GO (fire standby cue) |
| `Esc` | Panic (fade out; double-tap for hard blackout) |
| `L` | Load selected cue |
| `P` | Pause / Resume selected cue |
| `S` | Stop selected cue |
| `V` | Preview selected cue |
| `C` | Cycle Follow Mode |
| `G` / `Ctrl+F` | Jump to cue |
| `Ctrl+S` (`Cmd+S` on macOS) | Save show |
| `Ctrl+Z` / `Ctrl+Y` | Undo / Redo |
| `Ctrl+G` | Group selected cues (Timeline) |
| `Ctrl+B` | Toggle Blackout |
| `Ctrl+L` | Toggle Show Lock |
| `Ctrl+O` / `F11` | Toggle Stage Output window |

## Project Structure

- `main.py` — Application entry point
- `core/` — Show data model (`show_model.py`), Cue Engine (`engine.py`), Art-Net DMX engine (`artnet.py`), OSC/MIDI, OSC console library (`osc_profiles.json`), Web Remote (`web_remote.py`), preflight checker (`preflight.py`)
- `media/` — GStreamer audio engine (`audio_engine.py`), OpenGL/Qt video stage & mapping (`video_gl.py`), waveform generator
- `ui/` — Main booth window (`main_window.py`), Lighting & Chase inspector (`light_inspector.py`), Audio inspector (`waveform_widget.py`), Video/Surface editor (`surface_editor.py`), Cue table, Group inspector, theme
- `fixtures/` — Built-in and custom DMX fixture profiles (`profiles.json`)
- `tests/` — Unit test suite

## Running Tests

```bash
.venv/bin/python3 -m unittest tests/test_engine.py tests/test_artnet.py tests/test_custom_fixtures_and_groups.py tests/test_show_model.py tests/test_preflight_and_ui.py -v
```
