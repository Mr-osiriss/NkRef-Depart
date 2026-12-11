# Séance d'observation n°1

> Notes simples de la séance où un ami artiste a utilisé NkRef pour préparer une planche de références.
> Rien n'est inventé : tout vient de ce qu'Osiris a vu et noté. Ce qui n'a pas été noté reste entre `< >`.

## En bref

| Point | Ce qu'on a noté |
| --- | --- |
| Date | 10 décembre 2026 |
| Qui | un ami d'Osiris, Brandon (3e année de cinéma d'animation à Polytechnique : dessin, animation, illustration), hors de la classe |
| Ce qu'il faisait | préparer une planche de références dans NkRef |
| Accord pour la vidéo | **oui** : il accepte que l'enregistrement de son écran serve dans la vidéo du projet |
| Durée totale | **35 min** |
| Nombre d'images | **5** |
| D'où viennent ses images | **Pinterest**. Il ne sait pas d'où elles viennent avant ça (qui les a faites, site d'origine) |
| Formats des images | **PNG et JPG : acceptés**. **WebP : tous refusés** par NkRef, il a dû changer de planche. Nombre de `.webp` refusés : `<à vérifier sur l'enregistrement>` |
| Machine et version de NkRef | Dell XPS 15 9570, Intel Core i5-8300H, 16 Go de RAM, GTX 1050, Windows 64 bits ; NkRef en Debug au commit `f4828e3` |

## Ce qu'on a vu

1. **Le zoom lui fait perdre du temps.** Il voulait parfois zoomer sur une image, et ça ne se passait pas comme il voulait.
2. **Centrer une image est difficile.** Il avait du mal à placer l'image au milieu de l'interface de NkRef.
3. **Les images WebP sont toutes refusées.** Il a déposé des `.webp`, NkRef les a tous refusés, et il a dû changer de planche.
4. **Fausse alerte sur le glisser-déposer.** Pendant la séance, on a cru qu'une image glissée dans NkRef disparaissait de son ordinateur. Refait le 11 décembre : l'image ne disparaît pas.
5. **L'origine des images est perdue.** Ses 5 images viennent de Pinterest, mais il ne sait pas d'où elles viennent vraiment. Il ne sait pas non plus qui les a faites, ni s'il a le droit de les réutiliser, et il ne note cette information nulle part. Rien dans NkRef ne la garde non plus. Pour donner l'auteur d'une seule image, il a réfléchi **près de 10 min**, et sa réponse était **fausse**.

Ce qu'on peut encore aller chercher dans l'enregistrement : à quels moments il bute, combien de temps chaque fois, ses mots exacts, et combien de `.webp` ont été refusés.

## Pistes


- **Garder l'origine de chaque image** (le but du projet) : une fiche par image avec la source (lien, ou « collée »), l'auteur, la date et la licence, enregistrée dans le fichier `.nkref`. Cette séance le montre bien : même l'artiste ne sait plus d'où viennent ses images une fois prises sur Pinterest, et retrouver un auteur lui a pris près de 10 min pour une réponse fausse.
- **Lire les WebP** : la séance confirme que c'est un vrai blocage (il a dû changer de planche). Voir la décision WebP dans `DECISIONS.md`.
- **« Centrer et ajuster »** : un bouton ou un raccourci qui place l'image choisie au milieu de l'écran et règle le zoom pour qu'elle tienne entière dans la vue. Ça répondrait aux deux pertes de temps vues (zoom et centrage).

Le détail (grille, classement des manques) est dans [`MANQUES.md`](MANQUES.md).
