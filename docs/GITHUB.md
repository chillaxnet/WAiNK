# Publier une version privée

Le dépôt de travail est [chillaxnet/WAiNK](https://github.com/chillaxnet/WAiNK). La branche principale est `main`.

## Télécharger le build 14

Depuis **Code → Download ZIP**, extraire le répertoire entier, puis y exécuter `py -3 scripts/restore.py` sous Windows ou `python3 scripts/restore.py` sous Linux et macOS. Le script produit **release/WAiNK.apk** à partir de **packages/**. Python 3.11 ou plus récent suffit.

## Publier la première release si elle est absente

Avec GitHub CLI connecté au dépôt privé, depuis un clone complet du projet après restauration, vérifier le dépôt et l’absence du tag avant de créer la release.

```sh
gh repo view --json nameWithOwner,visibility
gh release list
gh release create build-14 release/WAiNK.apk SHA256SUMS --target main --title WAiNK --notes-file docs/RELEASE.md
```

## Modifications suivantes

Créer une branche avec `git switch -c amelioration/fiche`, modifier l’interface et exécuter les tests. Après un commit, envoyer la branche avec `git push -u origin HEAD` puis ouvrir une pull request avec `gh pr create --web`. Contrôler les différences et les résultats des tests avant fusion. Conserver la release build-14 pour restaurer le modèle initial.
