<div align="center">
<img src="assets/round.png" width="82" alt="WAiNK logo">

# WAiNK

**Identify a car from a photo, check its specs and save it to My Cars.**

Android 10+ · ARM64 · French interface · Offline recognition
</div>

## Install WAiNK

Look for **WAiNK.apk** under [Releases](https://github.com/chillaxnet/WAiNK/releases). If you already have the signed APK, open it on your phone. When Android offers an update, install it over the existing app to keep your collection.

You can also assemble the signed APK offline. Clone this repository or extract the entire GitHub ZIP. From the project root, run the command for your computer with Python 3.11 or later.

| Platform | Command |
| --- | --- |
| Windows | `py -3 scripts/restore.py` |
| macOS or Linux | `python3 scripts/restore.py` |

The script combines 31 parts, verifies the SHA-256 checksum and restores the recognition model and two ARM64 libraries. Transfer **release/WAiNK.apk** to your phone and open it.

> **Upgrading from 0.9?** Keep the old app installed if it contains photos you want to keep. It uses a different Android application ID, so its collection stays separate.

## Scan your first car

<img align="right" width="214" src="docs/fiche.png" alt="Porsche 718 Cayman GT4 RS with its photo, performance figures and starting price">

1. Allow camera access or pick a photo from your gallery.
2. Drag the crop handles around the car. The area outside the frame appears blurred.
3. Tap a suggestion or type a model name. Tap **Changer** (Change) to choose again.
4. Select the generation and engine. Until you confirm a version, the figures describe an example configuration.
5. Add a note and tap **Add to My Cars** to save the photo and details on your device.

Use **Discover** to browse without a photo. Select **Avec fiche technique uniquement** to see only entries with specifications.

<br clear="right">

## Catalog coverage

| Build 14 | Count |
| --- | ---: |
| Makes | 440 |
| Catalog entries, including generations and variants | 6,699 |
| Entries with engine specifications | 2,282 |
| Entries with a reference price, including model ranges | 296 |

Check the suggested model before saving. Similar cars can look alike, and the engine or trim may be impossible to identify from a photo. Prices refer to new cars in France. Several generations may share a starting price for the model range. Resale values depend on mileage, condition and other factors.

## Developer guides

- [Architecture, builds, signing and tests](docs/TECHNIQUE.md)
- [Data sources, licensing and privacy](docs/DONNEES.md)
- [GitHub releases and contributions](docs/GITHUB.md)
- [Build 14 release notes](docs/RELEASE.md)

Edit the HTML, CSS and JavaScript in [assets/index.html](assets/index.html). The Android layer includes compiled DEX and disassembled Smali. The original Java sources and signing key are outside this repository.
