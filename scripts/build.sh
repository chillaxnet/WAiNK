#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
SDK=${ANDROID_HOME:?Définir ANDROID_HOME}
BT="${BUILD_TOOLS:-$SDK/build-tools/35.0.0}"
mkdir -p build
if [[ ! -s assets/cars.onnx ]] || [[ ! -s lib/arm64-v8a/libonnxruntime.so ]] || [[ ! -s lib/arm64-v8a/libonnxruntime4j_jni.so ]]; then python3 scripts/restore.py; fi
"$BT/aapt" package -0 onnx -f -M AndroidManifest.xml -I "$SDK/platforms/android-35/android.jar" -S res -A assets -F build/base.apk
zip -q build/base.apk classes.dex lib/arm64-v8a/*.so
"$BT/zipalign" -f 4 build/base.apk build/aligned.apk
if [[ -z "${WAiNK_KEYSTORE:-}" ]]; then
  echo 'APK non signée dans build/aligned.apk'
  exit 0
fi
"$BT/apksigner" sign --ks "$WAiNK_KEYSTORE" --out build/WAiNK.apk build/aligned.apk
"$BT/apksigner" verify --verbose build/WAiNK.apk
