# Décisions

Au moins une par semaine. Chaque décision : le problème, deux options, le choix, la raison.

## S2 : où ranger les nouveaux champs dans le fichier `.nkref`

- **Date** : 2026-12-12
- **Problème** : la fiche d'origine (auteur, date, licence, source) doit survivre à l'enregistrement, et une planche enregistrée par la version d'origine (NKRF v1) doit toujours s'ouvrir, avec des fiches vides et sans erreur.
- **Option A** : insérer les champs dans chaque item, juste après les octets de l'image. Le lecteur lit la version une seule fois, au début, puis lit (v2) ou ne lit pas (v1) ces champs pour chaque item.
- **Option B** : passer la version à 2 et ajouter une section à la fin du fichier, après les traits (une fiche par item, dans le même ordre). Un fichier v1 s'arrête avant : le lecteur laisse les fiches vides.
- **Choix** : A.
- **Raison** :
  - C'est la modification la plus petite : 3 lignes à l'écriture (`PutString` ×3), 5 à la lecture, dans `NkRefFile.h`. La fiche reste collée à son image : pas d'ordre à garder aligné entre deux sections.
  - Le test 4 prouve que l'ancienne planche v1 s'ouvre toujours ; le test 5 prouve que la fiche revient après réouverture ; le test 3 que l'enregistrement reste identique à l'octet près.
  - Ce qu'on perd : une planche v2 ne s'ouvre plus dans l'ancienne NkRef (elle refuse toute version ≠ 1). Avec l'option B ce serait pareil, puisque la version change aussi.
  - Pas encore fait : la date. Elle s'ajoutera de la même façon (un 4e texte) en S3.

## S2 : WebP, corriger le moteur ou rester dans l'outil

- **Date** : 2026-12-12
- **Problème** : un fichier `.webp` déposé est refusé (« image illisible »). Le refus ne vient pas de NkRef, qui envoie tout au décodeur.
- **Mesure** : sur la machine d'Osiris (XPS 15, i5-8300H, Windows), `TestWebp` refuse les deux fichiers : `LoadFromMemory=REFUS format=0` (le format n'est pas détecté) et `Decode direct=REFUS 0x0`, pour le WebP sans perte (VP8L, 5804 octets) comme avec perte (VP8, 5840 octets)
- **Option A** : corriger `NKImage` (détection du format, puis décodeur), livré dans `moteur/*.diff` avec un test minimal.
- **Option B** : rester dans NkRef : refuser le WebP avec un message clair (« WebP pas encore lu : exportez en PNG »).
- **Choix** : `<…>`
- **Raison** : `<…>`

## S3 : `<…>`
