#!/usr/bin/env bash
set -euo pipefail
cd /workspace
SYSROOT=/opt/sysroot cmake -S /workspace/xiaoai-plus -B /workspace/build-native \
  -DCMAKE_TOOLCHAIN_FILE=/workspace/xiaoai-plus/armv7-linux-gnueabihf.cmake \
  -DCMAKE_BUILD_TYPE=Release -DXIAOAI_NATIVE_ONLY=ON
cmake --build /workspace/build-native --parallel 4 --target xiaoai_native_speaker xiaoai_native_probe
arm-linux-gnueabihf-strip --strip-unneeded /workspace/build-native/xiaoai_native_speaker /workspace/build-native/xiaoai_native_probe
mkdir -p /workspace/dist-native/assets
cp /workspace/build-native/xiaoai_native_speaker /workspace/build-native/xiaoai_native_probe /workspace/dist-native/
ls -lh /workspace/dist-native/
arm-linux-gnueabihf-readelf -h /workspace/dist-native/xiaoai_native_speaker | head -20
