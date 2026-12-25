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

Benchmarks:
  See BENCHMARKS.md for Speedometer 3.1 and local page-load comparisons against
  Chrome, Brave, and Firefox.

Status: Beta (2026.52.0). Some rough edges or crashes are expected.

Date:      2026-12-23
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
