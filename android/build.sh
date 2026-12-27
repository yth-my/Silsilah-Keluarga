#!/bin/bash
# Build APK Silsilah Keluarga tanpa Gradle: aapt2 + javac + d8 + zipalign + apksigner
# Butuh tools/jdk + tools/sdk (atau symlink ke toolchain lokal), dan
# KS_PASS di environment atau file .keystore-pass lokal (TIDAK masuk repo).
# Jalankan hanya saat Kang meminta build APK.
set -euo pipefail
cd "$(dirname "$0")"
if [ -z "${KS_PASS:-}" ] && [ -f .keystore-pass ]; then
  KS_PASS="$(cat .keystore-pass)"
fi
: "${KS_PASS:?Set KS_PASS atau buat .keystore-pass lokal}"
export JAVA_HOME="$PWD/tools/jdk"
export PATH="$JAVA_HOME/bin:$PATH"
BT="$PWD/tools/sdk/build-tools/34.0.0"
ANDROID_JAR="$PWD/tools/sdk/platforms/android-34/android.jar"
OUT="$PWD/build"
rm -rf "$OUT"; mkdir -p "$OUT/classes" "$OUT/dex" "$OUT/compiled"
"$BT/aapt2" compile --dir res -o "$OUT/compiled/res.zip"
"$BT/aapt2" link -o "$OUT/unsigned.apk" -I "$ANDROID_JAR" \
  --manifest AndroidManifest.xml -A assets "$OUT/compiled/res.zip" \
  --min-sdk-version 24 --target-sdk-version 34 --version-code 1 --version-name 1.0
"$JAVA_HOME/bin/javac" -source 8 -target 8 -bootclasspath "$ANDROID_JAR" \
  -d "$OUT/classes" src/id/edunusa/silsilahkeluarga/MainActivity.java
"$BT/d8" --lib "$ANDROID_JAR" --min-api 24 --output "$OUT/dex" \
  $(find "$OUT/classes" -name '*.class')
(cd "$OUT/dex" && zip -q ../unsigned.apk classes.dex)
"$BT/zipalign" -f 4 "$OUT/unsigned.apk" "$OUT/aligned.apk"
if [ ! -f keystore.jks ]; then
  "$JAVA_HOME/bin/keytool" -genkeypair -keystore keystore.jks -alias silsilah \
    -keyalg RSA -keysize 2048 -validity 10000 \
    -storepass "$KS_PASS" -keypass "$KS_PASS" \
    -dname "CN=Silsilah Keluarga, O=Edunusa, C=ID"
fi
"$BT/apksigner" sign --ks keystore.jks --ks-key-alias silsilah \
  --ks-pass pass:"$KS_PASS" --key-pass pass:"$KS_PASS" \
  --out "$OUT/silsilah-keluarga-v1.0.apk" "$OUT/aligned.apk"
"$BT/apksigner" verify --verbose "$OUT/silsilah-keluarga-v1.0.apk"
mkdir -p "$HOME/workspace/your_files"
cp "$OUT/silsilah-keluarga-v1.0.apk" "$HOME/workspace/your_files/silsilah-keluarga-v1.0.apk"
ls -la "$HOME/workspace/your_files/silsilah-keluarga-v1.0.apk"
