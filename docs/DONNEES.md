# Data sources, licensing and privacy

## What stays on the device

WAiNK processes photos locally. Its [Android manifest](../AndroidManifest.xml) requests camera access and declares no Internet permission. **My Cars** stores photos, notes and vehicle selections in IndexedDB. Uninstalling the app or clearing its storage can erase the collection.

The blur outside the frame is a display effect. WAiNK may keep the original photo so you can crop it again. Check the original for faces, plates and other identifying details before sharing it.

## Distribution and attribution

The repository includes demo assets and a first name in the profile. Keep personal photos, identifiable license plates and signing keys out of commits. Review the rights to photographs, lettering, models and third-party data before redistributing any of those materials.

See [model and dataset credits](../assets/model.txt) for sources and adaptations. The repository also includes the [Apache license](../assets/apache.txt), [ONNX Runtime license](../assets/ort.txt), [third-party notices](../assets/notices.txt) and [Inter license](../assets/InterLicense.txt).

## How to read the data

Catalog entries, specifications and prices come from separate tables. French new-car reference prices come from ADEME Car Labelling and vehicle manufacturers. The starting price for a range may refer to a different engine or model year. The app uses a bundled snapshot and does not refresh it online.

## Rebuild the tables

The app already includes generated tables. To refresh them, create a working branch and place the raw inputs in a local `specs/` directory. The repository excludes these inputs.

| Local file | Source |
| --- | --- |
| `base.csv` | Car Specification Dataset 1945–2020 |
| `ev.csv` | Electric Vehicle Specifications Dataset 2025 |
| `world.json` | blanzh/carsBase |
| `prices.csv` | ADEME Car Labelling, semicolon-delimited |

Run these commands from the repository root with UTF-8 enabled.

```sh
python3 -X utf8 scripts/data.py
python3 -X utf8 scripts/prices.py
```

The first command replaces `assets/specs.js` and the second replaces `assets/prices.js`. Review model matches and coverage totals after each update. If you reorder the catalog, update the recognition references to match.
