# Équipe : AN2-21, « D'où vient chaque image »

Dépôt : https://github.com/Mr-osiriss/NkRef-Depart (fourche de Rihen-Universe/NkRef-Depart)
Kit : NKCanvasReseau 1.0.1, NKCode 1.7.1

| Membre | Matricule | Compte GitHub | Rôle dans le dépôt |
| --- | --- | --- | --- |
| GANGOUM JULES OSIRIS | 24P1048 | Mr-osiriss | propriétaire de la fourche |
| `<nom du binôme>` | `<matricule>` | `<compte>` | collaborateur |

## L'artiste

Brandon, étudiant en 3e année de cinéma d'animation à Polytechnique : dessin, animation et illustration.. Détail de la séance dans `docs/MANQUES.md`.

## Les manques et leur responsable

Arrêtés le 12 décembre 2026. Le rang vient du classement de `docs/MANQUES.md`.

| Rang | Manque | Responsable | Branche | Test qui échoue avant |
| --- | --- | --- | --- | --- |
| 1 | La fiche d'origine de chaque image (source ou « collée », auteur, date, licence), gardée dans le fichier de la planche | Osiris | `osiris/fiche-origine` | `tests/lancer_tests.sh` (test 5) |
| 2 | Les images WebP refusées par NkRef | Osiris | `osiris/webp` | `tests/lancer_tests.sh` (test 6) |
| `<n>` | La liste des crédits de la planche, exportée en fichier texte | `<binôme>` | `<binome>/export-credits` | `tests/test_export_credits.sh` |

## Comment on travaille

- Chaque manque vit dans sa branche ; on fusionne dans `main` par une pull request relue par l'autre membre.
- `tests/lancer_tests.sh` passe avant chaque fusion (sortie collée dans la pull request).
- Chaque membre pousse au moins un commit utile par semaine, au plus tard le samedi soir (heure de Douala), signé avec son adresse déclarée sur le portail.
