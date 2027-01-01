#!/usr/bin/env sh

set -o xtrace -o nounset -o pipefail -o errexit

export CFLAGS="${CFLAGS} -Wno-stringop-overflow"
export CXXFLAGS="${CXXFLAGS} -Wno-stringop-overflow"

if [[ "$target_platform" == osx-64 ]]
    export CMAKE_ARGS="${CMAKE_ARGS} -D_POSIX_C_SOURCE=199309L"
fi

cmake -B build -S -G Ninja . \
    ${CMAKE_ARGS} \
    -DCMAKE_INSTALL_PREFIX=${PREFIX} \
    -DCMAKE_INSTALL_LIBDIR=lib \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_VERBOSE_MAKEFILE=ON \
    -DUSE_SHARED_MBEDTLS_LIBRARY=ON \
    -DENABLE_PROGRAMS=OFF \
    -DENABLE_TESTING=OFF

cmake --build build
cmake --install build
