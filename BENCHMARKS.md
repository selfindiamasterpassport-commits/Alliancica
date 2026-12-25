# Alliancica Benchmarks

Benchmarks run on **2026-12-25** comparing **Alliancica 2026.52.0 beta** with Google Chrome, Brave, and Mozilla Firefox on the same Windows machine.

Raw data: [Speedometer results](benchmarks/speedometer_results.json) · [Page-load results](benchmarks/pageload_results.json)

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

## Overall declaration

Alliancica is **not universally faster** than Chrome, Brave, or Firefox. On this machine:

- Alliancica showed the **fastest initial paint** and faster **full page load than Brave and Firefox**, but Chrome had the fastest full load.
- Alliancica was **slower on Speedometer 3.1**, which stresses JavaScript execution, DOM updates, and web-app interaction.

These workloads measure different things: a page can paint and finish loading quickly while still having slower script-driven interaction performance. This test does not measure real-internet page loading, repeated-visit cache behavior, or built-in content-blocking benefits.
