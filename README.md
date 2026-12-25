# Alliancica

**Alliancica** is a standalone web browser for Windows x86_64, developed by **Kaushik S God Developer**.

Built for everyday browsing with a clean interface, flexible tab layouts, built-in privacy controls, and a customizable look. Alliancica ships as a self-contained application with its own profile system, built-in pages, themes, PDF viewer, and dedicated helper processes for rendering, networking, images, media, and GPU work.

**Current status:** Beta (2026.52.0)

## Features

- **Modern multi-process browsing** — separate processes handle the interface, web content, networking, image decoding, media, and GPU rendering for stability and responsiveness.
- **Flexible tab layouts** — keep tabs on top, use a vertical tab bar, or move everything into a sidebar.
- **Built-in privacy and content controls** — content blocking, cookie and site-data controls, permission management, and configurable security settings.
- **Personalization** — multiple built-in color themes, light/dark support, custom search engines, and search suggestions.
- **Everyday browser tools** — bookmarks, history, downloads, session restore, new-tab page, built-in PDF viewer, and extension support.
- **Self-contained profiles** — each profile keeps its own settings, history, bookmarks, cache, and sessions; run a separate profile with `--profile-path`.
- **Custom identity** — Alliancica logo, icons, themes, built-in pages, and user-agent.

> Alliancica is beta software. Features may change, and some rough edges or crashes are expected.

## Built with C++ and Rust

Alliancica is a hybrid **C++/Rust** browser shipped as compiled Windows binaries.

- **C++** powers the core browser, interface, and engine libraries in `bin\`.
- **Rust** is compiled into the shipped binaries for memory-safe systems components, including the web-engine libraries (`lagom-web.dll`, `lagom-webview.dll`), networking (`allianca-net.exe`), WebRTC (`allianca-webrtc.exe`), image decoding (`lagom-imagedecoders.dll` with `jxl-rs` for JPEG XL), and several helper processes.
- Rust crates present in the binaries include `tokio`, `rustls`, `serde_json`, `rayon`, `brotli`, `icu_calendar`, `zlib-rs`, and `jxl-rs`.
- This repository distributes compiled binaries and license texts; the C++/Rust source code and build toolchains are not included.

## Download and install

Grab the latest release from the [Releases page](https://github.com/selfindiamasterpassport-commits/Alliancica/releases/latest):

- **Installer:** `Alliancica-Setup-2026.52.0-beta.exe` — installs Alliancica for the current user, creates a Start Menu shortcut (and an optional desktop shortcut), and includes an uninstaller.
- **Portable ZIP:** `Alliancica-2026.52.0-beta-win64-portable.zip` — extract anywhere and run `bin\Alliancica.exe`.

## Run

```powershell
bin\Alliancica.exe
```

For a separate, self-contained profile:

```powershell
bin\Alliancica.exe --profile-path "C:\Users\Self India Workspace\Desktop\Alliancica\Profile"
```

## Contents

- `bin\` — main executable, helper processes, and runtime libraries
- `share\` — built-in pages, themes, icons, fonts, and resources
- `licenses\` — license texts for bundled third-party software
- `Alliancica-512.png` / `Alliancica.ico` — application logo and icon

## System

- Platform: Windows x86_64
- Version: 2026.52.0 beta

## Developer

**Kaushik S God Developer**

## Licensing

Bundled third-party components remain under their respective licenses; see the `licenses\` folder for details.
