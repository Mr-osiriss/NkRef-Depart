# Crédits

Tout ce que l'équipe n'a pas fait elle-même, avec sa source.

## Le point de départ

- Les sources de NkRef et l'espace Jenga : dépôt de départ du formateur, https://github.com/Rihen-Universe/NkRef-Depart (ses lignes ne comptent pour aucun membre).
- Le moteur Nkentseu et le kit NKCanvasReseau 1.0.1 : Rihen Universe.

## Aide d'un outil d'IA

Outil : Claude (Anthropic), assistant de conversation.

| Date | Fichier ou partie | Ce que l'outil a produit | Ce que l'équipe a fait ensuite |
| --- | --- | --- | --- |
| 2026-12-07 | `EQUIPE.md`, `DECISIONS.md`, `docs/MANQUES.md`, `CREDITS.md` | les squelettes (titres, tableaux vides, questions à se poser) | `<rempli par Osiris : l'artiste, les mesures, les choix>` |
| 2026-12-07 | diagnostic WebP | lecture de `NkImage.cpp` et `NkWebPCodec.cpp`, et un petit programme d'essai | `<refait et vérifié par Osiris sur sa machine, le …>` |
| 2026-12-07 | `tests/moteur/test_webp_detection.cpp` | le programme d'essai (trois passes : chargement, détection, décodeur) | `<relu, compris, branché dans tests/lancer_tests.sh par Osiris>` |
| 2026-12-07 | `tests/moteur/*.webp` | deux images 16×16 fabriquées avec Pillow 13 / libwebp 1.6.0 | — |
| 2026-12-11 | `tests/lancer_tests.sh`, `tests/donnees/carre_bleu.png`, `.gitignore` | le script des 4 tests et une image PNG de test | lancé, relu et compris par Osiris le 2026-12-11 |
| 2026-12-12 | src/NkRef (NkRefBoard.h, NkRefFile.h, main.cpp) : fiche origine v2 | champs auteur/licence, format v2, crochet NK_AGENT_FICHE | construit, testé et expliqué par Osiris |
| 2026-12-23 | `src/NkRef/` : la date de la fiche, les champs Auteur/Licence/Date du panneau, le clavier donné au panneau | le code, morceau par morceau, et le repérage dans le moteur (InputText, PushChar, inputId) | placé, construit, testé à la main et expliqué par Osiris ; trouvé et corrigé l'oubli de la protection des raccourcis |
