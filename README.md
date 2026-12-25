# Alliancica

**Alliancica** is a standalone web browser for Windows x86_64, developed by **Kaushik S God Developer**.

Built for everyday browsing with a clean interface, flexible tab layouts, built-in privacy controls, and a customizable look. Alliancica ships as a self-contained application with its own profile system, built-in pages, themes, PDF viewer, and dedicated helper processes for rendering, networking, images, media, and GPU work.

**Current status:** Beta (2026.52.0) · **Alliancica True** source build available (2026-12-25)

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

## Alliancica True (source build)

**Alliancica True** is a fresh release build compiled from the open web-engine source tree (Rust + C++), published on **2026-12-25**, with Alliancica branding throughout the interface (window titles, welcome/About pages, icons, menus, dialogs, default bookmarks) and Alliancica-named processes (`Alliancica.exe`, `allianca-*.exe`). It reports version **2026.52.0 Beta**.

- **Source commit:** `f7bdcace96cae2afe35ea39265f250ccecab6304` — [view tree](https://github.com/LadybirdBrowser/ladybird/tree/f7bdcace96cae2afe35ea39265f250ccecab6304)
- **Toolchain:** Clang-CL 22.1.8 + MSVC 14.44 (Visual Studio 2022 Build Tools), Windows SDK 10.0.26100, Rust 1.98.0, vcpkg libraries (Qt 6.11.3, Skia, ANGLE, ICU 78.3, FFmpeg, OpenSSL 3.6.5), CMake 4.5.1 + Ninja, Release build, portable x86-64 CPU baseline.
- **Windows fix:** the network process trusts the bundled `bin\cacert.pem` (Mozilla root certificates) alongside the Windows certificate store.
- **Verified:** fresh first-run window title (`Welcome - Alliancica Beta`), branded about pages with no visible engine-brand text, local JavaScript page, HTTPS (`https://example.com/`), GUI launch, and Speedometer 3.1 + page-load benchmarks all pass.
- **Portable ZIP:** `Alliancica-True-2026.52.0-win64-portable.zip` from the [v2026.52.0-true release](https://github.com/selfindiamasterpassport-commits/Alliancica/releases/tag/v2026.52.0-true) — extract anywhere and run `bin\Alliancica.exe --profile-path "<folder>\Profile"` (helper processes are `allianca-*.exe`). The release ZIP was refreshed with the branded build.
- **Size:** 227 MB extracted, 345 files (`bin\`, `share\`, `licenses\`).

## Benchmarks

Measured on Windows 10 x86_64 (Intel Core i7-6700, NVIDIA GeForce G210) on 2026-12-25. Full methodology, raw data, and limitations: [BENCHMARKS.md](BENCHMARKS.md).

- **Local page-load test (60 cold-cache loads per browser):**
  - Alliancica 2026.52.0 beta: **101.95 ms** full load, **68.90 ms** FCP, **88.45 ms** DCL.
  - Alliancica True source build: **101.35 ms** full load, **73.15 ms** FCP, **88.15 ms** DCL — same performance level as the previous build.
  - The fastest median FCP belongs to Alliancica (Chrome 88.0 ms, Firefox 92.0 ms, Brave 100.0 ms). Full load is faster than Brave (106.9 ms) and Firefox (122.0 ms), slower than Chrome (92.3 ms).
- **Speedometer 3.1 (3 runs per browser, median):**
  - Alliancica 2026.52.0 beta: **6.50** (6.90, 6.50, 6.40).
  - Alliancica True source build: **6.55** (6.53, 6.65, 6.55) — within run-to-run variation of the previous build.
  - Both remain below Chrome (17.5), Brave (16.5), and Firefox (15.3).

Alliancica is not universally faster across workloads; see [BENCHMARKS.md](BENCHMARKS.md) for the scope of these results.

## Download and install

Grab the latest release from the [Releases page](https://github.com/selfindiamasterpassport-commits/Alliancica/releases/latest):

- **Installer:** `Alliancica-Setup-2026.52.0-beta.exe` — installs Alliancica for the current user, creates a Start Menu shortcut (and an optional desktop shortcut), and includes an uninstaller.
- **Portable ZIP:** `Alliancica-2026.52.0-beta-win64-portable.zip` — extract anywhere and run `bin\Alliancica.exe`.
- **Alliancica True (source build, 2026-12-25):** `Alliancica-True-2026.52.0-win64-portable.zip` — branded portable folder with `bin\Alliancica.exe` (`allianca-*.exe` helpers), `Alliancica.cmd`, `README.txt`, `BENCHMARK.txt`, and `licenses\`. This release is marked as the latest release.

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
