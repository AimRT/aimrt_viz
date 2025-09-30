#!/bin/bash

# exit on error and print each command
set -e

echo "Building with CMake..."

if [ -d ./build/install ]; then
    rm -rf ./build/install
fi

cmake -B build \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_INSTALL_PREFIX=./build/install \
    -DAIMRT_VIZ_INSTALL=ON \
    -DAIMRT_VIZ_BUILD_TESTS=OFF \
    -DAIMRT_VIZ_BUILD_PLUGIN=ON \
    -DAIMRT_VIZ_BUILD_MODULE=ON \
    -DAIMRT_VIZ_BUILD_WEB=ON \
    -DAIMRT_VIZ_BUILD_EXAMPLES=ON \
    "${cmake_extra_args[@]}"

cmake --build build --config Release --target install --parallel $(nproc)

echo "CMake build completed successfully!"
