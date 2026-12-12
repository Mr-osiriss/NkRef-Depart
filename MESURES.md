# Mesure de référence de NkRef

> Rien dans ce fichier n'est inventé : chaque chiffre vient des commandes ci-dessous, lancées par Osiris sur sa
> machine le 12 décembre 2026. C'est le point de départ : on refera les mêmes mesures après nos changements.

## Quand, où, avec quoi

| Point | Valeur |
| --- | --- |
| Date | samedi 12 décembre 2026, vers 16 h (heure de Douala) |
| Machine | Dell XPS 15 9570, Intel Core i5-8300H 2,30 GHz, 16 Go de RAM, NVIDIA GeForce GTX 1050 (4 Go), Windows 64 bits |
| NkRef | construit en **Debug** (`jenga build --config Debug`), branche `main` au commit `a83c341` |
| Terminal | Git Bash |
| Planche | `brandon.nkref` : les **5 images** de Brandon (1 PNG, 4 JPG), venues de Pinterest, utilisées avec son accord |
| Taille | 3 496 971 octets d'images (3,5 Mo), planche de 3 497 583 octets |

Les images et la planche restent **hors du dépôt** (dossier `~/mesures-nkref`) : elles ne sont pas à nous, on ne
publie que les chiffres.

## 1. Temps d'ouverture de la planche

**Méthode.** NkRef est lancé fenêtre cachée 5 fois sans planche, puis 5 fois en ouvrant `brandon.nkref`, avec les
crochets d'essai. La commande `time` de Git Bash donne la durée de chaque lancement. Un premier lancement « à vide »
(non compté) met les fichiers dans le cache du disque. La différence entre les deux séries est le temps d'ouverture.

```
cd ~/mesures-nkref
EXE=~/NkRef-Depart/Build/Bin/Debug-Windows/NkRef/NkRef.exe
TIMEFORMAT='%R s'
time (NK_FENETRE_CACHEE=1 NK_AGENT_EXIT=15 "$EXE" > /dev/null 2>&1)                                   # sans planche
time (NK_FENETRE_CACHEE=1 NK_AGENT_OPEN="5:brandon.nkref" NK_AGENT_EXIT=15 "$EXE" 2>&1 | grep "planche ouverte")
```

Les 5 ouvertures ont écrit `[NkRef] planche ouverte <- brandon.nkref (5 images)`.

| Essai | Sans planche | Avec `brandon.nkref` | Différence |
| --- | --- | --- | --- |
| 1 | 3,192 s | 7,973 s | 4,781 s |
| 2 | 3,844 s | 5,566 s | 1,722 s |
| 3 | 2,897 s | 5,256 s | 2,359 s |
| 4 | 2,615 s | 5,409 s | 2,794 s |
| 5 | 3,568 s | 5,881 s | 2,313 s |
| **Médiane** | **3,192 s** | **5,566 s** | **2,359 s** |

**Résultat : ouvrir la planche de Brandon (5 images) prend environ 2,4 s** (médiane des différences ; de 1,7 à 4,8 s
selon l'essai). On garde la médiane parce que l'essai 1 avec planche (7,97 s) est nettement plus lent que les autres.

## 2. Mémoire utilisée

**Méthode.** NkRef est lancé avec sa fenêtre, une fois sans planche, une fois en ouvrant `brandon.nkref`. Après
10 secondes, PowerShell lit la mémoire du processus, puis NkRef est arrêté (`taskkill`).

```
MEM='Get-Process NkRef | ForEach-Object { "{0:N1} Mo (travail), {1:N1} Mo (privee)" -f ($_.WorkingSet64/1MB), ($_.PrivateMemorySize64/1MB) }'
NK_AGENT_OPEN="5:brandon.nkref" "$EXE" > /dev/null 2>&1 &
sleep 10; powershell -NoProfile -Command "$MEM"; taskkill //F //IM NkRef.exe
```

| Cas | Mémoire de travail | Mémoire privée |
| --- | --- | --- |
| Sans planche | 113,4 Mo | 204,7 Mo |
| Avec `brandon.nkref` (5 images) | 157,2 Mo | 281,9 Mo |
| **Coût de la planche** | **+43,8 Mo** | **+77,2 Mo** |

Une seule mesure par cas.

## 3. Sa tâche habituelle

Pendant la séance du 10 décembre (`docs/MANQUES.md`), Brandon a mis **35 min** pour préparer une planche de
**5 images**, dont près de **10 min** pour essayer de donner l'auteur d'une seule image (réponse fausse).

## Limites (ce qu'on n'a pas)

- **5 images, pas 200.** Le guide conseillait une planche d'environ deux cents images ; Brandon en avait 5. On ne
  sait donc pas encore comment le temps et la mémoire grandissent avec beaucoup d'images.
- **Construction Debug**, sans optimisation : une construction Release serait sans doute plus rapide.
- **Mesure de bout en bout** : le temps compte aussi le démarrage et l'arrêt de NkRef, d'où la soustraction. Une
  seule série de 5 essais, sur une seule machine.
- **Le nombre de `.webp` refusés** pendant la séance n'est pas encore compté (à relever sur l'enregistrement).
