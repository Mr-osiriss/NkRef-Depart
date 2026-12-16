# moteur/ : le correctif WebP de NKImage

## Ce que contient ce dossier

| Fichier | Ce que c'est |
| --- | --- |
| `webp.diff` | Le correctif du moteur, à appliquer à la racine des sources de Nkentseu (`git apply moteur/webp.diff`). |
| `verifier_webp_linux.sh` | La preuve : reconstruit NKImage avant et après le correctif, et lance `TestWebp` sur les deux. |

## D'où vient le correctif (à déclarer dans CREDITS.md)

`webp.diff` **n'est pas écrit par l'équipe**. C'est le commit `00ae3c5` du moteur
(https://github.com/Rihen-Universe/Nkentseu, 12 décembre 2026, auteur TEUGUIA TADJUIDJE Rodolf Séderis) :
« NKImage : lecture complète du WebP, pertes et transparence comprises ». Le diff garde les parties NKImage et
NKMedia de ce commit, sans l'archive de l'ancien décodeur ni l'application de test du moteur.

Ce que l'équipe a fait : le test qui échoue avant (`tests/moteur/test_webp_detection.cpp`, avec la 4e passe qui
vérifie que le pixel du milieu est bien rouge), la preuve avant/après, et le branchement dans NkRef.

## Ce que le correctif change

1. **La détection** (`NkImage.h`, `NkImage.cpp`, 27 lignes) : la valeur `NK_WEBP` dans `NkImageFormat`, la signature
   `RIFF....WEBP` dans `DetectFormat`, et le `case NK_WEBP` dans le chargeur. C'est ce qui manquait pour que
   `LoadFromMemory` envoie le fichier au décodeur (avant : `format=0`).
2. **Le décodeur** (`NkWebPDecodeur.cpp`, nouveau) : sans perte (`VP8L`), avec perte (`VP8 `), transparence (`ALPH`).
   Le décodeur `VP8` descend de NKMedia dans NKImage (`Codecs/VP8/`), et NKMedia y renvoie.

## Le résultat (Linux, Ubuntu 24.04, clang 18.1.3, kit NKCanvasReseau 1.0.1 Linux, 14 décembre 2026)

```
== NKImage avant le correctif
[webp] rouge_sans_perte.webp (5804 octets) : LoadFromMemory=REFUS format=0 | Decode direct=REFUS 0x0 | milieu=(-1,-1,-1) PAS ROUGE
[webp] rouge_avec_perte.webp (5840 octets) : LoadFromMemory=REFUS format=0 | Decode direct=REFUS 0x0 | milieu=(-1,-1,-1) PAS ROUGE
code de sortie : 1
== NKImage apres le correctif
[webp] rouge_sans_perte.webp (5804 octets) : LoadFromMemory=OK format=14 | Decode direct=OK 16x16 | milieu=(255,0,0) rouge
[webp] rouge_avec_perte.webp (5840 octets) : LoadFromMemory=OK format=14 | Decode direct=OK 16x16 | milieu=(255,1,0) rouge
code de sortie : 0
```

Et dans NkRef lui-même (branche `osiris/webp`, lié au NKImage corrigé, lancé sous Xvfb) : en déposant
`rouge_avec_perte.webp`, NkRef écrit `[NkRef] image posee` au lieu de `[NkRef] image illisible`, et la planche
enregistrée passe de 32 à 5 986 octets.

## Sous Windows : ce qui reste à faire

Le kit est fait de bibliothèques déjà compilées : appliquer le diff ne suffit pas, il faut **reconstruire NKImage**.
Le kit 1.1.0 (construit le 11 décembre) est antérieur au correctif : il refuse encore le WebP.
Deux chemins : un kit qui contient le correctif (à demander au formateur), ou construire NKImage corrigé
dans `NkRef.jenga` (un projet de bibliothèque statique, lié avant le `NKImage.lib` du kit).
