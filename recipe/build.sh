#!/usr/bin/env sh

set -o xtrace -o nounset -o pipefail -o errexit

if [[ "$target_platform" == linux-* ]]; then
    export CFLAGS="${CFLAGS} -Wno-stringop-overflow"
    export CXXFLAGS="${CXXFLAGS} -Wno-stringop-overflow"
fi

if [[ "$target_platform" == osx-64 ]]; then
    export CMAKE_ARGS="${CMAKE_ARGS} -D_POSIX_C_SOURCE=199309L"
fi

cmake -B build -S . -G Ninja \
    ${CMAKE_ARGS} \
    -DCMAKE_INSTALL_PREFIX=${PREFIX} \
    -DCMAKE_INSTALL_LIBDIR=lib \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_VERBOSE_MAKEFILE=ON \
    -DUSE_SHARED_MBEDTLS_LIBRARY=ON \
    -DENABLE_PROGRAMS=OFF \
    -DENABLE_TESTING=OFF \
    -DCMAKE_POLICY_DEFAULT_CMP0125=NEW

cmake --build build
cmake --install build
