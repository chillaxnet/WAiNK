# Architecture and development

The local WebView uses the Wink bridge to access the camera and recognition engine. The engine compares the cropped image with catalog references. Badge text and saved cars can also affect the ranking. The user confirms the model, generation and engine.

| Location | Purpose |
| --- | --- |
| `AndroidManifest.xml`, `res/` | Camera permission, launch screen, theme and icons |
| `assets/index.html` | Screens, crop controls, suggestions, search, generation selection and IndexedDB storage |
| `assets/labels.txt`, `assets/refs.json` | Catalog labels and comparison references |
| `assets/specs.js`, `assets/prices.js` | Generated specifications and reference prices |
| `assets/cars.onnx` | Visual encoder restored from build 14 |
| `assets/det.onnx`, `assets/rec.onnx` | Badge text detection and recognition |
| `classes.dex`, `lib/arm64-v8a/` | Android bridge and ONNX Runtime libraries |
| `smali/fr/ahmed/waink/` | Main, Engine and Badge disassembled with Apktool 2.11.1 |

## Restore a fresh clone

Run the following command from the project root with Python 3.11 or later.

```sh
python3 scripts/restore.py
```

The script assembles the signed APK offline from `packages/` if needed. It verifies the checksum before extracting the model and both ARM64 libraries. If a local file differs, the script stops to preserve your changes.

## Test the interface

```sh
python3 -m pip install playwright==1.51.0
python3 -m playwright install chromium
python3 tests/interface.py
```

Set `CHROMIUM` to use a local browser executable. The test uses a demo photo and a simulated Android bridge to check cropping, engine selection, prices, back navigation, search and saved selections in My Cars. Screenshots go to `build/`. The [GitHub Actions workflow](../.github/workflows/test.yml) runs the same scenario.

On a physical phone, deny and then grant camera access. Check gallery import, flash, offline recognition in airplane mode, collection persistence after restarting and data retention after an update.

## Build and sign

Use Linux or WSL with Bash, zip, JDK 17, Android SDK Platform 35 and Build Tools 35.0.0. Set `ANDROID_HOME` to the SDK directory. To use a different tool location, set `BUILD_TOOLS` to the folder containing aapt, zipalign and apksigner.

```sh
bash scripts/build.sh
```

Without a key, the script produces an unsigned file at `build/aligned.apk`. Android requires a signature before installation. Set `WAiNK_KEYSTORE` to the path of an external keystore to have apksigner prompt for its password and write `build/WAiNK.apk`.

To update build 14 in place, keep the application ID `fr.ahmed.waink.details`, sign with the same certificate and increase `versionCode`. A different signing key cannot replace the existing installation.

## Modify the Android layer

The build script reuses `classes.dex`. To apply Smali edits, use compatible Smali tools to assemble a new DEX file, replace `classes.dex`, rebuild the APK and test it. The original Java sources and Gradle project are unavailable.
