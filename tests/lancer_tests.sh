#!/usr/bin/env bash
# Les tests de non-regression de NkRef.
# A lancer depuis la racine du depot, dans Git Bash :   bash tests/lancer_tests.sh
# Il faut avoir construit NkRef avant (jenga build --config Debug).

EXE=./Build/Bin/Debug-Windows/NkRef/NkRef.exe
WEBP=./Build/Bin/Debug-Windows/TestWebp/TestWebp.exe   # le petit programme de tests/moteur
IMAGE=tests/donnees/carre_bleu.png        # petite image PNG 64x64, faite pour les tests
V1=tests/donnees/planche_v1.nkref         # la planche de reference, faite avec la version d'origine
SORTIE=tests/sortie                       # les fichiers que les tests fabriquent (ignores par git)

reussis=0
rates=0
ok()   { echo "  OK   : $1"; reussis=$((reussis + 1)); }
rate() { echo "  RATE : $1"; rates=$((rates + 1)); }

# Lance NkRef fenetre cachee, avec les crochets donnes, et rend tout ce qu'il ecrit.
# timeout 60 : si NkRef reste bloque, on l'arrete au bout de 60 secondes.
nkref() {
	env NK_FENETRE_CACHEE=1 "$@" timeout 60 "$EXE" 2>&1
}

if [ ! -f "$EXE" ]; then
	echo "NkRef.exe introuvable : construis d'abord (jenga build --config Debug)."
	exit 1
fi
rm -rf "$SORTIE"
mkdir -p "$SORTIE"

echo "Test 1 : deposer une image puis enregistrer"
sortie=$(nkref NK_AGENT_DROP="5:200:200:$IMAGE" NK_AGENT_SAVEAS="20:$SORTIE/a.nkref" NK_AGENT_EXIT=30)
if echo "$sortie" | grep -qF "[NkRef] planche enregistree -> $SORTIE/a.nkref" && [ -s "$SORTIE/a.nkref" ]; then
	ok "la planche a.nkref est ecrite"
else
	rate "pas de ligne 'planche enregistree' ou fichier vide"
fi

echo "Test 2 : rouvrir la planche enregistree"
sortie=$(nkref NK_AGENT_OPEN="5:$SORTIE/a.nkref" NK_AGENT_EXIT=15)
if echo "$sortie" | grep -qF "[NkRef] planche ouverte <- $SORTIE/a.nkref (1 images)"; then
	ok "a.nkref se rouvre avec 1 image"
else
	rate "a.nkref ne se rouvre pas avec 1 image"
fi

echo "Test 3 : deux enregistrements de la meme planche donnent les memes octets"
nkref NK_AGENT_DROP="5:200:200:$IMAGE" NK_AGENT_SAVEAS="20:$SORTIE/b.nkref" NK_AGENT_EXIT=30 > /dev/null
if cmp -s "$SORTIE/a.nkref" "$SORTIE/b.nkref"; then
	ok "a.nkref et b.nkref sont identiques"
else
	rate "a.nkref et b.nkref sont differents"
fi

echo "Test 4 : l'ancienne planche (version 1) s'ouvre toujours"
sortie=$(nkref NK_AGENT_OPEN="5:$V1" NK_AGENT_EXIT=15)
ligne=$(echo "$sortie" | grep -F "[NkRef] planche ouverte <- $V1")
if echo "$ligne" | grep -q "([1-9][0-9]* images)"; then
	ok "planche_v1 s'ouvre : $ligne"
else
	rate "planche_v1 ne s'ouvre pas (ou 0 image)"
fi

echo "Test 5 : la fiche d'origine survit a l'enregistrement (branche osiris/fiche-origine)"
# NK_AGENT_FICHE="image:auteur:licence" remplit la fiche de l'image active.
nkref NK_AGENT_DROP="5:200:200:$IMAGE" NK_AGENT_FICHE="10:Brandon:CC-BY" \
	NK_AGENT_SAVEAS="20:$SORTIE/c.nkref" NK_AGENT_EXIT=30 > /dev/null
sortie=$(nkref NK_AGENT_OPEN="5:$SORTIE/c.nkref" NK_AGENT_EXIT=15)
if echo "$sortie" | grep -qF "[NkRef] fiche 0 : source=$IMAGE auteur=Brandon licence=CC-BY"; then
	ok "la fiche (source, auteur, licence) est retrouvee apres reouverture"
else
	rate "la fiche est perdue apres reouverture"
fi

echo "Test 6 : le moteur lit les images WebP (branche osiris/webp)"
# On lance le programme de tests/moteur sur les deux .webp ; il rend 0 seulement s'il lit les deux.
if [ ! -f "$WEBP" ]; then
	rate "TestWebp.exe introuvable (il se construit avec NkRef, voir NkRef.jenga)"
else
	"$WEBP" tests/moteur/rouge_sans_perte.webp tests/moteur/rouge_avec_perte.webp
	code=$?   # 0 = lus, 1 = refuses par le moteur, 126 ou 127 = le programme n'a meme pas demarre
	if [ "$code" -eq 0 ]; then
		ok "les deux WebP sont lus"
	elif [ "$code" -eq 1 ]; then
		rate "le moteur refuse encore le WebP (attendu tant que NKImage n'est pas corrige)"
	else
		rate "TestWebp.exe ne demarre pas (code $code) : antivirus ? voir Securite Windows"
	fi
fi

echo
echo "Bilan : $reussis reussi(s), $rates rate(s)"
[ "$rates" -eq 0 ]
