# Architecture et reprise

| Emplacement | Rôle |
| --- | --- |
| AndroidManifest.xml, res/ | Autorisation caméra, lancement, présentation et icônes |
| assets/index.html | Écrans, recadrage, suggestions, recherche, génération et stockage IndexedDB |
| assets/labels.txt, refs.json | Catalogue et références de comparaison |
| assets/specs.js, prices.js | Fiches et prix déjà générés |
| assets/cars.onnx | Encodeur visuel du build 14, restauré depuis la release |
| assets/det.onnx, rec.onnx | Lecture de texte sur les badges |
| classes.dex, lib/arm64-v8a/ | Pont Android et bibliothèques ONNX Runtime |
| smali/fr/ahmed/waink/ | Main, Engine et Badge désassemblés avec Apktool 2.11.1 |

Le pont Wink relie la WebView locale à la caméra et au moteur d’analyse. Le modèle compare la sélection avec les références du catalogue. Le classement peut également exploiter les badges et les voitures déjà enregistrées. La photo ne suffit pas pour garantir la finition ou le moteur.

## Restaurer après un clone

Depuis la racine du dépôt, avec Python 3.11+.

```sh
python3 scripts/restore.py
```

Les fichiers de packages/ permettent une restauration hors ligne. Le script restaure les deux bibliothèques ARM64 et le modèle IA. Il vérifie l’empreinte avant extraction et protège les modifications locales.

## Tester

```sh
python3 -m pip install playwright==1.51.0
python3 -m playwright install chromium
python3 tests/interface.py
```

La variable CHROMIUM peut désigner un exécutable local. Le test utilise une photo de démonstration et simule le pont Android afin de contrôler le recadrage, le changement de moteur, les prix, le retour, la recherche et la persistance dans My Cars. Les captures restent dans build/. La configuration de test GitHub Actions est fournie avec le projet.

Sur téléphone, vérifier séparément la permission refusée puis accordée, la galerie, le flash, la reconnaissance en mode avion, la fermeture et la réouverture de la collection, puis la mise à jour sans perte de données.

## Construire

Linux ou WSL avec Bash, zip, JDK 17, Android SDK Platform 35 et Build Tools 35.0.0. Définir ANDROID_HOME vers le SDK et éventuellement BUILD_TOOLS vers le dossier contenant aapt, zipalign et apksigner.

```sh
bash scripts/build.sh
```

Sans clé, le résultat est build/aligned.apk, non installable. Avec WAiNK_KEYSTORE défini vers un keystore externe, apksigner demande le mot de passe et produit build/WAiNK.apk. Pour mettre à jour le build 14, conserver fr.ahmed.waink.details et le certificat de signature, et augmenter versionCode. Une nouvelle clé ne permettra pas de remplacer cette installation.

La compilation standard réutilise classes.dex. Les fichiers Smali sont une représentation issue du binaire. Pour les modifier, utiliser une chaîne Smali compatible, réassembler classes.dex puis reconstruire et tester le paquet. Les fichiers Java initiaux et le projet Gradle original ne sont pas disponibles ici.
