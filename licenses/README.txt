This package bundles third-party libraries built with vcpkg from the manifest (vcpkg.json) and the overlay
ports (Meta/CMake/vcpkg/overlay-ports) of Allianca at commit 839165a3e293f736395ac4268ce3c5ea1f489e99:
https://github.com/AlliancaBrowser/allianca/tree/839165a3e293f736395ac4268ce3c5ea1f489e99

Each file in this folder is the license of one of them. Some, such as Qt and FFmpeg, are licensed under the
GNU Lesser General Public License. They are linked dynamically (the .dll files in bin\), so you may replace
them with your own builds. Their source code is available from the upstream projects at the versions that
manifest pins, and on request from the publisher of this package: https://github.com/ElRobaMichis/allianca-browser-windows/issues

Bundled libraries: abseil, angle, brotli, bzip2, cpptrace, curl, dav1d, dirent, dlfcn-win32, double-conversion, egl-registry, expat, fast-float, ffmpeg, ffmpeg-bin2c, freetype, giflib, harfbuzz, icu, jhasse-poly2tri, libavif, libdwarf, libjpeg-turbo, liblzma, libpng, libpsl, libspng, libvpx, libwebp, libyuv, llvm-libc, md4c, mimalloc, nghttp2, nghttp3, ngtcp2, opengl, opengl-registry, openssl, opus, pcre2, pdfjs, pkgconf, qtbase, qtpositioning, qtserialport, sdl3, sfparse, simdjson, simdutf, skia, sqlite3, tiff, vcpkg-cmake, vcpkg-cmake-config, vcpkg-cmake-get-vars, vcpkg-get-python-packages, vcpkg-make, vcpkg-msbuild, vcpkg-pkgconfig-get-modules, vcpkg-tool-meson, wuffs, zlib, zmij, zstd

bin\cacert.pem is Mozilla's list of trusted root certificates, as extracted by the curl project
(https://curl.se/docs/caextract.html). It is licensed under the Mozilla Public License 2.0
(https://www.mozilla.org/MPL/2.0/).
