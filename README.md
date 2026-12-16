# Cossypha

**A cross-platform screen recorder, screenshot tool, and video editor for the desktop** — built with Tauri v2 (Rust) and React. Record your screen, a window, or a custom region with system audio and microphone, overlay your webcam, then trim, caption, and export — all in one app.

> Formerly **Linux Capture**. Currently available for **Linux** (X11/XWayland); **Windows support is in progress** — see the [roadmap](#roadmap).

[![CI](https://github.com/mahlamusa/cossypha/actions/workflows/ci.yml/badge.svg)](https://github.com/mahlamusa/cossypha/actions/workflows/ci.yml)
[![License: GPL-3.0](https://img.shields.io/badge/License-GPL--3.0-blue.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Linux%20%7C%20Windows%20(planned)-lightgrey)]()
[![Built with Tauri](https://img.shields.io/badge/built%20with-Tauri%20v2-24C8D8)](https://tauri.app)

---

## Why "Cossypha"?

*Cossypha* (KOSS-ih-fuh) is the scientific name of the African robin-chats, a group of songbirds found in gardens and forests across Africa. The name comes from the Ancient Greek *kossyphos*, "blackbird", and was given to the genus in 1825.

Robin-chats are some of Africa's best mimics. The red-capped robin-chat copies the songs of around 40 other bird species, and can even reproduce two birds singing a duet. The chorister robin-chat copies dogs, people and car alarms. A bird that hears something and plays it back faithfully seemed the right namesake for an app that records your screen and audio and plays them back.

## Features

- **Screen recording** — full screen, specific window, or drag-to-select region, at up to 60 FPS with configurable bitrate
- **Audio** — system audio and/or microphone, with live mic level meter and per-source controls
- **Webcam overlay** — draggable bubble with shapes (square/circle/rounded), positions, borders, and real-time **background effects** (blur / replace, powered by MediaPipe)
- **Screenshots** — full screen, window, or region, opening straight into a built-in editor
- **Video editor** — multi-track timeline: trim, captions with styling, music tracks, and export presets
- **Countdown overlay** — configurable 3/5/10 s delay before recording starts
- **Global shortcuts** — start/stop, pause/resume, screenshot, toggle webcam, mute mic, show/hide — all rebindable
- **System tray** — recording indicator and quick actions
- **Encoder choice** — software (libx264) and hardware (VAAPI / NVENC; AMF & QSV planned for Windows)
- **Pause/resume** — segment-based recording merged into a single file on stop

## Screenshots

| | |
|---|---|
| ![Main window — screenshot mode](screenshots/01-main-screenshot.png) | ![Main window — screen recording](screenshots/02-main-recording.png) |
| Screenshot capture with window/screen/region selection and webcam overlay | Screen recording with delay picker, audio sources and overlay controls |
| ![Settings — General](screenshots/03-settings-general.png) | ![Settings — Video Quality](screenshots/04-settings-video-quality.png) |
| General recording preferences and shortcuts summary | Resolution, frame rate, bitrate, format and hardware encoder |
| ![Settings — Shortcuts](screenshots/05-settings-shortcuts.png) | ![Settings — Storage](screenshots/06-settings-storage.png) |
| Rebindable global keyboard shortcuts | Save location, auto-save and disk space management |
| ![Settings — Audio](screenshots/07-settings-audio.png) | ![Settings — About](screenshots/08-settings-about.png) |
| System audio, microphone and boost controls | Version, license and update checks |
| ![Region selector](screenshots/09-region-selector.png) | ![Screenshot editor](screenshots/10-screenshot-editor.png) |
| Drag-to-select capture region on any monitor | Annotate screenshots with pen, shapes, text and highlights |

## Tech Stack

| Layer | Technology |
|---|---|
| Desktop shell | [Tauri v2](https://tauri.app) (Rust) |
| Frontend | React 18 + Vite |
| Styling | Tailwind CSS v4 |
| State | Zustand |
| Capture engine | ffmpeg CLI (`x11grab` + PulseAudio on Linux; `gdigrab` + WASAPI loopback planned on Windows) |
| Background effects | MediaPipe Tasks Vision |

## Getting Started (Linux)

**Prerequisites:** X11 or XWayland session, plus system packages (ffmpeg, wmctrl, WebKitGTK, etc.) and the Rust toolchain.

```bash
# Install system dependencies (Debian/Ubuntu and Fedora/RHEL supported)
npm run setup

# Install JS dependencies
npm install

# Run in development mode
npm run tauri dev
```

> **Note:** Wayland-only sessions are not supported yet — run the app under XWayland.

## Building

```bash
# Production frontend build
npm run build

# Full desktop bundle (.deb / .rpm / AppImage), collected into ./releases/
npm run release
```

Raw bundler output also stays under `src-tauri/target/release/bundle/`; the
installable artifacts are copied to the gitignored `releases/` folder.

### Print Screen as the screenshot key (optional)

The packages ship a standalone helper, `print-screen-setup.sh`, that binds the
**Print** key to `cossypha --screenshot` (launching the app if needed).
X11 sessions only: on Wayland the helper leaves Print with the desktop. The
binding belongs to your user, not the session, so run `remove` before
switching that desktop to a Wayland session.

- **.deb / .rpm** — the install never asks; it prints how to opt in. Off by
  default; each user opts in (or out) with:
  ```bash
  sh /usr/share/cossypha/print-screen-setup.sh install   # undo: ... remove
  ```
- **AppImage / running from source** — run the helper from a checkout and
  point `COSSYPHA_BIN` at the AppImage or the built binary (absolute
  path; the old `LINUX_CAPTURE_BIN` still works for one release):
  ```bash
  COSSYPHA_BIN=$HOME/Applications/Cossypha_0.2.0_amd64.AppImage \
    sh src-tauri/bundle/linux/print-screen-setup.sh install   # undo: ... remove
  ```
  The helper refuses to bind Print to a path that isn't executable. Run
  `install` again to point Print at a moved AppImage.

GNOME and XFCE are configured automatically. On GNOME, Print is also taken
out of GNOME's own screenshot shortcut (the shell would grab it first), so
GNOME's interactive screenshot UI has no key while it's installed;
`<Shift>Print` and `<Alt>Print` keep working. Removing the package restores
the previous bindings for every user who opted in whose home is available,
logged in or not (or run `... remove` yourself). Cinnamon, KDE Plasma and other desktops get
manual steps printed instead.

Print Screen captures the window or screen selected under Capture Area, or
the full screen when nothing is selected, without asking. The in-app
screenshot shortcut does the same while it is set to Print (the default); set
to another key, it and the tray's Take Screenshot work like the button. Turn on
**Settings → General → Print Screen follows capture mode** to make it work
like the Take Screenshot button instead: Region opens the selector, and
Window or Screen ask you to pick one first. While the app is running,
its own rebindable global shortcuts (Settings → Shortcuts) work independently
of this system keybinding.

### Release tooling

Standalone scripts extracted from the Windows-support release pipeline
([#9](https://github.com/mahlamusa/cossypha/issues/9)) — usable locally
and in CI:

```bash
scripts/check-version.sh [vX.Y.Z]   # manifests must agree (and match the tag)
scripts/fetch-ffmpeg.sh [--check]   # pinned Windows ffmpeg + SHA256 verify
```

`fetch-ffmpeg.sh` downloads the build pinned in `src-tauri/windows/ffmpeg.*`,
verifies its SHA256 and extracts `ffmpeg.exe`/`ffprobe.exe` for NSIS bundling.

## Upgrading from Linux Capture

- **Quit Linux Capture first**, including from the tray, before you start
  Cossypha for the first time.
- **Settings carry over.** On first launch Cossypha copies your settings,
  UI state, saved region and camera choice from `~/.config/com.linux-capture.app` and
  `~/.local/share/com.linux-capture.app`. The old folders are kept; you can
  delete them once you are happy.
- **If the copy fails**, Cossypha starts with defaults. Quit it, delete
  `~/.config/app.cossypha.desktop` and `~/.local/share/app.cossypha.desktop`,
  and start it again.
- **.deb / .rpm** — the `cossypha` package replaces the `linux-capture`
  package. Removing the old package also removes its Print Screen binding. If
  you had bound Print to Linux Capture, rebind it by running the helper's
  `install` as your desktop user:
  ```bash
  sh /usr/share/cossypha/print-screen-setup.sh install
  ```
- **AppImage** — the file is now named `Cossypha_<version>_amd64.AppImage`,
  and the Print Screen helper reads `COSSYPHA_BIN` (see
  [Print Screen](#print-screen-as-the-screenshot-key-optional)). Run its
  `install` again to point Print at the new file.

## Testing

```bash
# Frontend unit tests (vitest)
npm test

# Rust backend tests (includes ffmpeg-based recording tests; requires ffmpeg)
cd src-tauri && cargo test

# X11 integration tests (window picking, multi-monitor detection; needs Xvfb)
xvfb-run -a scripts/test-x11.sh
```

## Project Structure

```
src/                  React frontend (components, hooks, Zustand stores, utils)
src-tauri/            Rust backend (Tauri commands, ffmpeg recorder, X11/window
                      management, media server, video editor engine)
stitch/               UI design references
docs/                 Project docs (incl. naming due diligence)
scripts/              Setup, integration-test and release-tooling scripts
.specs/               Local specifications (gitignored; Windows spec lives here)
```

## Roadmap

- [x] Linux screen/window/region recording with audio
- [x] Screenshot + video editors
- [x] Webcam overlay with background effects
- [ ] **Windows support with full feature parity** — tracked in [#9](https://github.com/mahlamusa/cossypha/issues/9) (full specification embedded in the issue)
- [ ] Tag-driven releases: Windows NSIS installer + Linux packages + auto-updater
- [ ] SignPath code signing for Windows builds

## Contributing

Issues and pull requests are welcome. Please run `npm test` and `cargo test` before submitting, and keep Linux behavior intact when touching platform code (see the Windows spec in [#9](https://github.com/mahlamusa/cossypha/issues/9) for the platform-abstraction direction).

## License

[GPL-3.0](LICENSE) — free to use, modify, and distribute under the terms of the license. Windows builds bundle a GPL build of ffmpeg; see the About screen in the app for details.
