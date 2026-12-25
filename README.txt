Alliancica 2026.52.0 beta for Windows x86_64 - standalone browser by Kaushik S God Developer

Alliancica is a standalone Windows web browser developed by Kaushik S God Developer.
It is built for everyday browsing with flexible tab layouts, built-in privacy and content
controls, customizable themes, a PDF viewer, extension support, and a self-contained profile
system.

Features:
  * Modern multi-process browsing (interface, web content, network, image, media, GPU helpers)
  * Flexible tab layouts: tabs on top, vertical sidebar, or everything in the sidebar
  * Built-in privacy controls, content blocking, and site permission management
  * Customizable color themes, search engines, and search suggestions
  * Bookmarks, history, downloads, session restore, new-tab page, PDF viewer, extensions
  * Separate self-contained profiles via --profile-path

Under the hood:
  * Hybrid C++/Rust browser shipped as compiled Windows binaries
  * C++ core browser, interface, and engine libraries
  * Rust components in the web-engine libraries, networking (Tokio), WebRTC (rustls/DTLS),
    image decoding (jxl-rs), and several helper processes
  * Source code and build toolchains are not included in this distribution

Alliancica True (source build, 2026-12-25):
  Fresh release build compiled from engine source commit f7bdcace96cae2afe35ea39265f250ccecab6304
  Toolchain: Clang-CL 22.1.8 + MSVC 14.44, Windows SDK 10.0.26100, Rust 1.98.0, vcpkg libraries
  (Qt 6.11.3, Skia, ANGLE, ICU 78.3, FFmpeg, OpenSSL 3.6.5), CMake 4.5.1 + Ninja, Release, portable x86-64 baseline
  Benchmarks: Speedometer 3.1 median 6.55 (previous build 6.50); local page load median 101.35 ms
  (previous 101.95 ms), FCP 73.15 ms, DCL 88.15 ms -- speed maintained at the same level
  UI branded throughout as Alliancica; version 2026.52.0 Beta; executables Alliancica.exe / allianca-*.exe
  Portable ZIP: Alliancica-True-2026.52.0-win64-portable.zip (run bin\Alliancica.exe --profile-path "<folder>\Profile")

Benchmarks:
  See BENCHMARKS.md for Speedometer 3.1 and local page-load comparisons against
  Chrome, Brave, and Firefox.

Status: Beta (2026.52.0). Some rough edges or crashes are expected.

Date:      2026-12-23 (Alliancica True source build: 2026-12-25)
Version:   2026.52.0 beta

Run bin\Alliancica.exe

For a separate, self-contained profile:
  bin\Alliancica.exe --profile-path "C:\Users\Self India Workspace\Desktop\Alliancica\Profile"

Folders:
  bin\        program files and helper processes
  share\      built-in pages, themes and resources
  licenses\   license texts for bundled third-party software

Developer: Kaushik S God Developer

Third-party components remain under their respective licenses; see the licenses folder.
