# Export des crédits d'images (NkRef)

## Objectif
Exporter la liste des crédits d'images d'une planche (`.nkref`) dans un fichier texte lisible, avec un formatage déterministe.

## Format attendu
- Pour une planche contenant 1 image, le fichier exporté produit 4 lignes (en-tête / champs de la fiche d'origine et métadonnées associées).
- Les champs manquants affichent `non renseignee` :
  - `Auteur : non renseignee`
  - `Licence : non renseignee`
  - `Date : non renseignee`

## Définition du champ `Date`
- `Date` correspond à la date d'ajout de l'image sur la planche (et non à la date du fichier source d'origine), afin de refléter l'historique réel de la planche.
- Si cette information est absente, le libellé `non renseignee` est utilisé.

## Points de contrôle
- Les champs vides affichent bien `non renseignee`.
- L'export reste déterministe entre deux exécutions sur la même planche.

## Statut technique (S3)
- Spécification rédigée sur mobile ; la compilation Jenga, l'ajout du test minimal (1 image -> 4 lignes) et l'exécution de `./tests/lancer_tests.sh` restent à faire sur ordinateur.
- Implémentation prévue avec les types du moteur (`NkString`, `NkVector`, sans `std`).
