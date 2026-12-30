<div align="center">
<img src="assets/round.png" width="82" alt="Logo WAiNK">

# WAiNK

**Identifier une voiture depuis une photo, vérifier sa fiche et la garder dans My Cars.**

Android 10+ · ARM64 · Français · Analyse hors ligne
</div>

## Installer sur Android

Depuis un clone ou le ZIP GitHub décompressé, exécuter `python3 scripts/restore.py` (Windows avec Python 3.11+ : `py -3 scripts/restore.py`). Le script assemble les 31 parties et vérifie le fichier **release/WAiNK.apk** avant de restaurer le modèle IA et les deux bibliothèques ARM64. Dans l’archive de transfert, le même fichier se trouve dans `release/`. Vérifier au besoin son empreinte avec `sha256sum -c SHA256SUMS`. Ouvrir le fichier sur le téléphone. Si Android propose une mise à jour, la valider sans désinstaller l’application. La collection est stockée sur l’appareil.

> La branche 0.9 utilise un identifiant différent. Conserver cette installation si elle contient des photos. Il n’existe pas de transfert automatique entre les deux branches.

## Premier scan

<img align="right" width="214" src="docs/fiche.png" alt="Fiche du Cayman GT4 RS avec photo, performances et prix">

1. Autoriser la caméra ou choisir une photo de la galerie.
2. Ajuster le cadre après la capture. L’extérieur de la sélection est flouté à l’écran.
3. Toucher une suggestion ou saisir un modèle. Utiliser **Changer** si nécessaire.
4. Préciser la génération et le moteur. Les chiffres affichés avant confirmation décrivent une version d’exemple.
5. Ajouter une note et toucher **Add to My Cars**. La fiche reste consultable dans la collection.

**Discover** permet aussi de rechercher une voiture sans photo et de filtrer les résultats avec fiche technique.

### Couverture du build 14

| Données | Couverture |
| --- | ---: |
| Marques | 440 |
| Entrées du catalogue, générations et variantes incluses | 6 699 |
| Entrées avec motorisations | 2 282 |
| Entrées avec un prix de référence, gamme comprise | 296 |

Le prix correspond à un tarif neuf français de référence. Plusieurs générations peuvent partager le même montant de gamme. La valeur de revente dépend notamment de l’état et du kilométrage. La reconnaissance propose des candidats à confirmer et peut confondre deux modèles.

<br clear="right">

## Développer et publier

- [Publier les versions sur GitHub](docs/GITHUB.md)
- [Architecture, compilation, tests et signature](docs/TECHNIQUE.md)
- [Données, droits et confidentialité](docs/DONNEES.md)
- [Notes de version](docs/RELEASE.md)

L’interface HTML, CSS et JavaScript est modifiable dans [assets/index.html](assets/index.html). La partie Android est fournie en DEX et en Smali extrait. Le code Java original et la clé de signature ne figurent pas dans le dépôt.
