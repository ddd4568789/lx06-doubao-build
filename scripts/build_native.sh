#!/usr/bin/env bash
set -euo pipefail
cd /workspace
SYSROOT=/opt/sysroot cmake -S xiaoai-plus -B build-native \
  -DCMAKE_TOOLCHAIN_FILE=/workspace/xiaoai-plus/armv7-linux-gnueabihf.cmake \
  -DCMAKE_BUILD_TYPE=Release \
  -DXIAOAI_NATIVE_ONLY=ON
cmake --build build-native --parallel 4 --target xiaoai_native_speaker xiaoai_native_probe
arm-linux-gnueabihf-strip --strip-unneeded build-native/xiaoai_native_speaker build-native/xiaoai_native_probe
mkdir -p dist-native/assets
cp build-native/xiaoai_native_speaker build-native/xiaoai_native_probe dist-native/
ls -lh dist-native/
