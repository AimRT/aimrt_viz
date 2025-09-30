#!/bin/bash

# exit on error and print each command
set -e


cmake -B build \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_INSTALL_PREFIX=./build/install \
    -DAIMRT_VIZ_INSTALL=ON \
    -DAIMRT_VIZ_BUILD_TESTS=ON \
    -DAIMRT_VIZ_BUILD_PLUGIN=ON \
    -DAIMRT_VIZ_BUILD_MODULE=ON \
    -DAIMRT_VIZ_BUILD_WEB=ON \
    -DAIMRT_VIZ_BUILD_EXAMPLES=ON \
    $@

cmake --build build --config Release --parallel $(nproc)

cmake --build build --config Release --target test