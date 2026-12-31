#!/usr/bin/env bash
set -euo pipefail
cd /workspace
SYSROOT=/opt/sysroot cmake -S /workspace/xiaoai-plus -B /workspace/build-native \
  -DCMAKE_TOOLCHAIN_FILE=/workspace/xiaoai-plus/armv7-linux-gnueabihf.cmake \
  -DCMAKE_BUILD_TYPE=Release -DXIAOAI_NATIVE_ONLY=ON
cmake --build /workspace/build-native --parallel 4 --target xiaoai_native_speaker xiaoai_native_probe
arm-linux-gnueabihf-strip --strip-unneeded /workspace/build-native/xiaoai_native_speaker /workspace/build-native/xiaoai_native_probe
rm -rf /workspace/dist-native
mkdir -p /workspace/dist-native/assets
cp /workspace/build-native/xiaoai_native_speaker /workspace/build-native/xiaoai_native_probe /workspace/dist-native/
cp /etc/ssl/certs/ca-certificates.crt /workspace/dist-native/assets/ca-certificates.crt
chmod -R a+rX /workspace/dist-native
cd /workspace
tar -czf xiaoai-native-lx06.tar.gz -C dist-native .
chmod 644 xiaoai-native-lx06.tar.gz
ls -lh /workspace/dist-native /workspace/dist-native/assets xiaoai-native-lx06.tar.gz
sha256sum xiaoai-native-lx06.tar.gz
