<div align="center">
<img src="assets/round.png" width="82" alt="WAiNK logo">

# WAiNK

**Spot a car. Find its model. Build your garage.**

WAiNK is an offline Android app that identifies cars from photos. Compare suggested models, explore engine specifications and French new-car prices, then save your finds to **My Cars**.

<img src="https://img.shields.io/badge/Android-10%2B-3DDC84" alt="Android 10 and later">
<img src="https://img.shields.io/badge/CPU-ARM64-5373EB" alt="ARM64">
<img src="https://img.shields.io/badge/Inference-ONNX%20Runtime-8160CC" alt="ONNX Runtime">
<img src="https://img.shields.io/badge/Interface-English-E14DA0" alt="English interface">

[Install](#install-waink) · [How it works](#scan-your-first-car) · [Contribute](CONTRIBUTING.md) · [Report a bug](https://github.com/chillaxnet/WAiNK/issues/new/choose)

</div>

<p align="center">
  <img src="docs/crop-en.png" width="29%" alt="Adjusting the crop around a Porsche">
  <img src="docs/fiche-en.png" width="29%" alt="Cayman GT4 RS specifications and price">
  <img src="docs/catalog-en.png" width="29%" alt="Finding Porsche 911 variants in Discover">
</p>

<p align="center"><em>English interface preview · Build 15</em></p>

## From sketch to scan

Google Lens was our starting point. What if you could frame a car in a photo, identify it offline and save it to your own garage?

In a short hackathon-style sprint, we turned a Figma sketch into an Android prototype. We focused on the challenge of going from a street photo to a saved car in just a few taps.

## Install WAiNK

Look for **WAiNK.apk** under [Releases](https://github.com/chillaxnet/WAiNK/releases). If you already have the signed APK, open it on your phone. When Android offers an update, install it over the existing app to keep your collection.

The offline restore script assembles **build 14**, which has a French interface. Clone this repository or extract the entire GitHub ZIP. From the project root, run the command for your computer with Python 3.11 or later.

| Platform | Command |
| --- | --- |
| Windows | `py -3 scripts/restore.py` |
| macOS or Linux | `python3 scripts/restore.py` |

The script combines 31 parts, verifies the SHA-256 checksum and restores the recognition model and two ARM64 libraries. Transfer **release/WAiNK.apk** to your phone and open it.

> **Upgrading from 0.9?** Keep the old app installed if it contains photos you want to keep. It uses a different Android application ID, so its collection stays separate.

## Scan your first car

1. Allow camera access or pick a photo from your gallery.
2. Drag the crop handles around the car and tap **Analyze**. The area outside the frame appears blurred.
3. Tap a suggestion or type a model name. Tap **Change** to choose again.
4. Select the generation and engine. Until you confirm a version, the figures describe an example configuration.
5. Add a note and tap **Add to My Cars** to save the photo and details on your device.

Use **Discover** to browse without a photo. Select **Only cars with specifications** to see only entries with specifications.

## Catalog coverage

| Builds 14 and 15 | Count |
| --- | ---: |
| Brands | 440 |
| Catalog entries, including generations and variants | 6,699 |
| Entries with engine specifications | 2,282 |
| Entries with a reference price, including model ranges | 296 |

Check the suggested model before saving. Similar cars can look alike, and the engine or trim may be impossible to identify from a photo. Prices refer to new cars in France. Several generations may share a starting price for the model range. Resale values depend on mileage, condition and other factors.

## Want to contribute to the design?

[**Open WAiNK in Figma ↗**](https://www.figma.com/design/QGXCYjAEnIrcGwMqAomwxP/WAiNK--Copy-?node-id=0-1)

Duplicate the file, try out your changes, then [open a GitHub issue](https://github.com/chillaxnet/WAiNK/issues/new/choose) with a screenshot or a link to your design. Tell us what you changed and why.

## Privacy and support

The recognition model runs on your phone. The app does not request Internet access. Your garage stays on the device, so clearing app storage or uninstalling WAiNK can erase it. The blur around a crop is only a preview effect. The original image may still be saved for later cropping.

- [Report an incorrect match or suggest a feature](https://github.com/chillaxnet/WAiNK/issues/new/choose)
- [Report a security issue privately](SECURITY.md)
- [Contribute a fix or catalog correction](CONTRIBUTING.md)

## Developer guides

- [Architecture, builds, signing and tests](docs/TECHNIQUE.md)
- [Data sources, licensing and privacy](docs/DONNEES.md)
- [GitHub releases and contributions](docs/GITHUB.md)
- [Build 14 release notes](docs/RELEASE.md)

Edit the HTML, CSS and JavaScript in [assets/index.html](assets/index.html). The Android layer includes compiled DEX and disassembled Smali. The original Java sources and signing key are outside this repository.

---

## Credits and rights

[Google Lens](https://lens.google/) inspired the visual search and the adjustable frame you use after taking a photo. The WAiNK name comes from [Rockstar Games’ fictional app in *Grand Theft Auto VI*](https://support.rockstargames.com/articles/2Xfk96a8GyQSMKFrogTzNL/gtavi-title-update-930-087-001-notes-ps5-xbox-series-x-or-s).

This is an independent fan project. We claim no ownership of the WAiNK name, in-game branding or artwork. All rights remain with their respective owners. Grand Theft Auto and Rockstar Games are trademarks of Take-Two Interactive Software, Inc. Neither Rockstar Games nor Take-Two Interactive sponsors or endorses this project.
