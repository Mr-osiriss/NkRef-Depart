# Export des credits de la planche

## A quoi ca sert et pour qui
Quand un illustrateur de presse rassemble plusieurs images sur une planche NkRef, il a besoin de savoir d'ou vient chaque image et s'il a le droit de l'utiliser.
L'export en fichier texte permet de sortir toutes ces infos dans un simple fichier .txt lisible partout. Ca sert a l'illustrateur pour garder une trace propre de ses sources, et a la redaction ou l'editeur pour verifier les droits avant de publier.

## Exemple de fichier exporte (3 images)
Planche : illustration-economie.nkref
Total images : 3

[1] port-douala.jpg
Source : C:/Users/Artiste/Refs/port-douala.jpg
Auteur : Marc Kamga
Date : 12/11/2026
Licence : CC BY 4.0

[2] image-collee-2
Source : collee
Auteur : Aline Ngo
Date : 03/12/2026
Licence : Autorisation redaction

[3] marche-central.webp
Source : C:/Users/Artiste/Refs/marche-central.webp
Auteur : Paul Mvondo
Date : 09/12/2026
Licence : Domaine public
Si l'auteur n'est pas rempli sur une image, le fichier écrit : `Auteur : non renseignee`.
Si la licence n'est pas remplie, le fichier écrit : `Licence : non renseignee`.

## Quand l'auteur ou la licence manque
Si l'auteur n'est pas rempli sur une image, le fichier ecrit : `Auteur : non renseigne`.
Si la licence n'est pas remplie, le fichier ecrit : `Licence : manquante`.
Le but est de ne rien inventer et de montrer clairement ce qu'il reste a completer avant de rendre l'illustration.

## Comment je vais verifier que l'export est juste
Je vais creer une planche test avec 3 images : une image prise depuis un dossier, une image collee directement, et une image ou je laisse l'auteur ou la licence vide.
- les champs vides affichent bien `non renseignee`.
-
- Ensuite je lance l'export texte et j'ouvre le fichier genere pour verifier trois choses :
- toutes les images de la planche sont bien listees ;
- les chemins, auteurs, dates et licences correspondent exactement a ce qui a ete saisi ;
J'ai choisi cette date plutôt que celle du fichier d'origine afin de refléter l'historique réel de la planche.

## Statut technique (S3)
- Spécification rédigée sur mobile ; la compilation Jenga, l'ajout du test d'export (1 image -> 4 lignes) et la vérification `./tests/lancer_tests.sh` restent à exécuter sur ordinateur.
- Implémentation prévue avec les types du moteur (`NkString`, `NkVector`, sans `std`).
-
- - les champs vides affichent bien `non renseigne` ou `manquante`.
## Ce que represente le champ Date
Le champ `Date` correspond au jour ou l'image a ete ajoutee sur la planche.
J'ai choisi cette date plutot que celle de creation du fichier ou de prise de vue parce que le travail porte sur la planche elle-meme : cela aide l'illustrateur a suivre quand chaque element a ete integre a sa composition et a verifier ce qui a ete ajoute recemment. Si cette date n'est pas connue ou absente, l'export affiche `Date : non renseignee`.
