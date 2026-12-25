# Alliancica Benchmarks

Benchmarks run on **2026-12-25** comparing **Alliancica 2026.52.0 beta**, the **Alliancica True source build (2026-12-25)**, and Google Chrome, Brave, and Mozilla Firefox on the same Windows machine.

Raw data: [Speedometer results (2026.52.0 beta)](benchmarks/speedometer_results.json) · [Page-load results (2026.52.0 beta)](benchmarks/pageload_results.json) · [Alliancica True results](benchmarks/alliancica_true_results.json)

## Test environment

| Component | Details |
| --- | --- |
| OS | Windows 10 Pro (build 19042), x86_64 |
| CPU | Intel Core i7-6700 @ 3.40 GHz (4 cores / 8 threads) |
| GPU | NVIDIA GeForce G210, driver 21.21.13.4201 |
| Display | 1600×900 @ 60 Hz |
| Power plan | Ultimate Performance |
| Alliancica | 2026.52.0 beta |
| Google Chrome | 159.0.8154.113 |
| Brave | 159.1.101.68 |
| Mozilla Firefox | 162.0.2 |

Browsers ran sequentially in maximized windows with a fresh temporary profile per run. Other desktop applications were left running, so results are a real-world snapshot rather than a dedicated lab measurement.

## Speedometer 3.1 (JavaScript / web-app responsiveness)

Official suite: <https://browserbench.org/Speedometer3.1/>. Default settings (10 iterations), 3 measured runs per browser, fresh profile each run. **Higher is better.**

| Browser | Run 1 | Run 2 | Run 3 | Median |
| --- | ---: | ---: | ---: | ---: |
| Chrome | 17.9 | 17.5 | 16.8 | 17.5 |
| Brave | 16.9 | 16.5 | 16.0 | 16.5 |
| Firefox | 15.3 | 15.5 | 13.9 | 15.3 |
| Alliancica | 6.90 | 6.50 | 6.40 | 6.50 |

Alliancica's median is about **2.4–2.7× lower** than the three comparison browsers on this workload. One initial Firefox launch was excluded because its first-run Terms of Use modal was open; first-run UI was disabled for measured Firefox runs.

## Local page-load benchmark

Synthetic page served from `127.0.0.1` with **25 ms simulated latency per request**. Each load requested a unique HTML page, CSS (52,805 bytes), deferred JS (11,885 bytes), and 8 unique PNG images (~14–17 KB each) with `Cache-Control: no-store`. Three sessions per browser × 20 cold-cache loads per session = **60 loads per browser**, pooled. **Lower is better.**

| Browser | Median load (ms) | Median FCP (ms) | Median DCL (ms) | Loads |
| --- | ---: | ---: | ---: | ---: |
| Alliancica | 101.95 | 68.90 | 88.45 | 60 |
| Chrome | 92.30 | 88.00 | 91.60 | 60 |
| Brave | 106.90 | 100.00 | 105.95 | 60 |
| Firefox | 122.00 | 92.00 | 74.50 | 60 |

- **Load** = `PerformanceNavigationTiming.loadEventEnd`
- **FCP** = `first-contentful-paint` paint entry
- **DCL** = `domContentLoadedEventEnd`

### What this shows

- **Alliancica had the fastest First Contentful Paint** — 68.9 ms vs Chrome 88.0 ms, Firefox 92.0 ms, and Brave 100.0 ms.
- **Alliancica completed full load faster than Brave and Firefox** — 102.0 ms vs 106.9 ms and 122.0 ms.
- **Chrome still completed full load about 9.5 ms (10.5%) faster than Alliancica** — 92.3 ms vs 102.0 ms.
- Alliancica's DOMContentLoaded was second-fastest; Firefox was fastest at 74.5 ms.

## Alliancica True source build (2026-12-25)

**Alliancica True** is a fresh release build compiled from the engine source tree at commit `f7bdcace96cae2afe35ea39265f250ccecab6304` with Clang-CL 22.1.8, MSVC 14.44, Windows SDK 10.0.26100, Rust 1.98.0, and vcpkg third-party libraries (Qt 6.11.3, Skia, ANGLE, ICU 78.3, FFmpeg, OpenSSL 3.6.5), using CMake 4.5.1 + Ninja in a Release build with the portable x86-64 CPU baseline. Raw data: [alliancica_true_results.json](benchmarks/alliancica_true_results.json).

The published build was subsequently rebuilt with Alliancica branding throughout the UI (window titles, welcome/About pages, icons, menus, dialogs, default bookmarks, user agent) and Alliancica-named executables (`Alliancica.exe` / `allianca-*.exe`), reporting version 2026.52.0 Beta. The engine code, compiler settings, and optimization level are unchanged; the benchmark runs below were measured on the pre-branding development build of the same source commit and toolchain.

### Speedometer 3.1

| Build | Run 1 | Run 2 | Run 3 | Median |
| --- | ---: | ---: | ---: | ---: |
| Alliancica 2026.52.0 beta | 6.90 | 6.50 | 6.40 | 6.50 |
| Alliancica True | 6.53 ± 0.19 | 6.65 ± 0.21 | 6.55 ± 0.20 | 6.55 |

Same suite, default settings (10 iterations), fresh profile per run, measured on the same machine after the first benchmark set. The difference between 6.50 and 6.55 is within run-to-run variation.

### Local page-load benchmark

| Build | Median load (ms) | Median FCP (ms) | Median DCL (ms) | Loads |
| --- | ---: | ---: | ---: | ---: |
| Alliancica 2026.52.0 beta | 101.95 | 68.90 | 88.45 | 60 |
| Alliancica True | 101.35 | 73.15 | 88.15 | 60 |

Three sessions × 20 cold-cache loads, same local synthetic page and 25 ms simulated latency per request. Session medians for Alliancica True: load 102.30 / 100.65 / 101.45 ms, FCP 70.25 / 75.70 / 72.70 ms, DCL 88.50 / 88.15 / 87.90 ms.

### What this shows

- **Speed is maintained:** Alliancica True's Speedometer median (6.55) is within run-to-run variation of the previous build (6.50); page-load full load (101.35 ms) and DOMContentLoaded (88.15 ms) match the previous build closely, while FCP is 4.25 ms higher (73.15 ms vs 68.90 ms).
- **Against the comparison browsers measured earlier the same day** (same machine, conditions, and methodology): Alliancica True's median FCP of 73.15 ms is still faster than Chrome (88.00 ms), Firefox (92.00 ms), and Brave (100.00 ms). Its full load is faster than Brave (106.90 ms) and Firefox (122.00 ms), but slower than Chrome (92.30 ms). Its Speedometer score remains below Chrome (17.5), Brave (16.5), and Firefox (15.3).
- Chrome, Brave, and Firefox were not re-run after the source build because the environment was unchanged; the comparison uses the same-day baseline from the tables above.

## Overall declaration

Alliancica is **not universally faster** than Chrome, Brave, or Firefox. On this machine:

- Alliancica (both the 2026.52.0 beta build and the Alliancica True source build) showed the **fastest initial paint** and faster **full page load than Brave and Firefox**, but Chrome had the fastest full load.
- Alliancica was **slower on Speedometer 3.1**, which stresses JavaScript execution, DOM updates, and web-app interaction. The Alliancica True source build keeps the same performance level as the previous build (6.55 vs 6.50 median, within run-to-run variation).

These workloads measure different things: a page can paint and finish loading quickly while still having slower script-driven interaction performance. This test does not measure real-internet page loading, repeated-visit cache behavior, or built-in content-blocking benefits.
