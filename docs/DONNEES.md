# Données et confidentialité

L’application fonctionne localement. Le manifeste demande la caméra et ne déclare pas de permission Internet. My Cars utilise IndexedDB pour les photos, les notes et les choix du propriétaire. La désinstallation ou l’effacement du stockage peut détruire ces données. Le flou autour du cadre est un effet visuel. La photo originale peut rester enregistrée pour le recadrage.

Le dépôt contient les ressources de démonstration et un prénom dans le profil. Ne pas publier de photos personnelles, de plaques identifiables ou de clés de signature. Conserver le dépôt privé jusqu’à vérification des droits sur les photos, le lettrage, les modèles et les données de tiers.

## Sources

Les références détaillées, les adaptations et les liens vers les jeux de données sont dans [model.txt](../assets/model.txt). Consulter également les mentions [Apache](../assets/apache.txt), [ONNX Runtime](../assets/ort.txt), [composants tiers](../assets/notices.txt) et [Inter](../assets/InterLicense.txt).

Le catalogue, les caractéristiques et les prix sont trois couches distinctes. Les tarifs français proviennent des données ADEME Car Labelling et de pages de constructeurs. Une valeur de gamme peut concerner un autre millésime ou moteur. Les données intégrées ne se mettent pas à jour en ligne.

## Régénération facultative

Les tables livrées sont utilisables directement. Pour les recalculer, placer les sources dans specs/ en local et lancer les scripts depuis la racine sur une branche dédiée.

| Fichier attendu | Origine |
| --- | --- |
| base.csv | Car Specification Dataset 1945–2020 |
| ev.csv | Electric Vehicle Specifications Dataset 2025 |
| world.json | blanzh/carsBase |
| prices.csv | ADEME Car Labelling, séparateur point-virgule |

Utiliser Python en UTF-8. scripts/data.py réécrit assets/specs.js et scripts/prices.py réécrit assets/prices.js. Vérifier les correspondances et les totaux après chaque actualisation. Les données brutes ne sont pas incluses. Une modification de l’ordre des entrées du catalogue exige de synchroniser les références du moteur de reconnaissance.
