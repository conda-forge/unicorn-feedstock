#!/usr/bin/env bash
set -euxo pipefail

cd source

if [[ "${target_platform}" == linux-* ]]; then
    export LDFLAGS="-lrt ${LDFLAGS}"
fi

# conda-forge does not ship static libraries, so skip the v1-style
# all-in-one libunicorn.a archive.
cmake ${CMAKE_ARGS} -B build -LAH \
      -DCMAKE_BUILD_TYPE="Release"  \
      -DCMAKE_INSTALL_LIBDIR=lib \
      -DUNICORN_LEGACY_STATIC_ARCHIVE=OFF \
      -DUNICORN_BUILD_TESTS=OFF \
      -Wno-dev

cmake --build build -j${CPU_COUNT}
cmake --install build
