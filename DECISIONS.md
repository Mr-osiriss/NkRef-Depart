# Décisions

Au moins une par semaine. Chaque décision : le problème, deux options, le choix, la raison.

## S2 : où ranger les nouveaux champs dans le fichier `.nkref`

- **Date** : `<date>`
- **Problème** : la fiche d'origine (auteur, date, licence, source) doit survivre à l'enregistrement, et une planche enregistrée par la version d'origine (NKRF v1) doit toujours s'ouvrir, avec des fiches vides et sans erreur.
- **Option A** : insérer les champs dans chaque item, au milieu de l'enregistrement d'image. Lecture naturelle, mais le lecteur doit savoir sauter ou lire ces champs selon la version à chaque item.
- **Option B** : passer la version à 2 et ajouter une section à la fin du fichier, après les traits (une fiche par item, dans le même ordre). Un fichier v1 s'arrête avant : le lecteur laisse les fiches vides.
- **Choix** : `<A ou B>`
- **Raison** : `<à écrire par vous : modification la plus petite, test de l'ancienne planche, ce qu'on perd>`

## S2 : WebP, corriger le moteur ou rester dans l'outil

- **Date** : `<date>`
- **Problème** : un fichier `.webp` déposé est refusé (« image illisible »). Le refus ne vient pas de NkRef, qui envoie tout au décodeur.
- **Mesure** : `<ce que montre tests/moteur/test_webp_detection sur votre machine : détection, décodage VP8L, décodage VP8>`
- **Option A** : corriger `NKImage` (détection du format, puis décodeur), livré dans `moteur/*.diff` avec un test minimal.
- **Option B** : rester dans NkRef : refuser le WebP avec un message clair (« WebP pas encore lu : exportez en PNG »).
- **Choix** : `<…>`
- **Raison** : `<…>`

## S3 : `<…>`
