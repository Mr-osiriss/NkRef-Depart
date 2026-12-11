# Équipe : AN2-21, « D'où vient chaque image »

Dépôt : https://github.com/Mr-osiriss/NkRef-Depart (fourche de Rihen-Universe/NkRef-Depart)
Kit : NKCanvasReseau 1.0.1, NKCode 1.7.1

| Membre | Matricule | Compte GitHub | Rôle dans le dépôt |
| --- | --- | --- | --- |
| Thierry De NGANGOUM | `<matricule>` | Mr-osiriss | propriétaire de la fourche |
| `<nom du binôme>` | `<matricule>` | `<compte>` | collaborateur |

## L'artiste

`<prénom, ce qu'il ou elle dessine / peint / conçoit>`. Détail de la séance dans `docs/MANQUES.md`.

## Les manques et leur responsable

Arrêtés le `<date>`. Le rang vient du classement de `docs/MANQUES.md`.

| Rang | Manque | Responsable | Branche | Test qui échoue avant |
| --- | --- | --- | --- | --- |
| `<n>` | La fiche d'origine de chaque image (source ou « collée », auteur, date, licence), gardée dans le fichier de la planche | Thierry | `thierry/fiche-origine` | `tests/test_fiche_origine.sh` |
| `<n>` | Les images WebP refusées par NkRef | Thierry | `thierry/webp` | `tests/moteur/test_webp_detection` |
| `<n>` | La liste des crédits de la planche, exportée en fichier texte | `<binôme>` | `<binome>/export-credits` | `tests/test_export_credits.sh` |

## Comment on travaille

- Chaque manque vit dans sa branche ; on fusionne dans `main` par une pull request relue par l'autre membre.
- `tests/lancer_tests.sh` passe avant chaque fusion (sortie collée dans la pull request).
- Chaque membre pousse au moins un commit utile par semaine, au plus tard le samedi soir (heure de Douala), signé avec son adresse déclarée sur le portail.
