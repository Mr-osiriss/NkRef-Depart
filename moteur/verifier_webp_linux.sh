#!/usr/bin/env bash
# Vérifie moteur/webp.diff sous Linux (Ubuntu 24.04, clang 18), sans Jenga :
#   1. reconstruit NKImage depuis les sources du moteur AVANT le correctif (= le kit 1.0.1),
#   2. puis APRÈS le correctif (moteur/webp.diff appliqué),
#   3. lie tests/moteur/test_webp_detection.cpp aux deux, avec les autres bibliothèques du kit Linux 1.0.1.
# Attendu : AVANT rend 1 (deux refus), APRÈS rend 0 (deux images 16x16 rouges).
# À lancer depuis la racine du dépôt :   bash moteur/verifier_webp_linux.sh
# Il faut : clang++, lld, git, curl, unzip.
set -e
DEPOT=$(pwd)
TRAVAIL=${TRAVAIL:-/tmp/verif-webp}
KIT_ZIP=NKCanvasReseau-1.0.1-linux-x86_64-clang18-libstdcxx-statique.zip
KIT_URL=https://github.com/Rihen-Universe/Nkentseu-Kits/releases/download/nkcanvasreseau-v1.0.1/$KIT_ZIP
KIT_SHA=545822202999bde26bbb51c1d0ec6ab854291a707c928ba384178ee7cad3803f
AVANT=49a3f71   # dernier commit du moteur avant le correctif ; ses sources NKImage = celles du kit 1.0.1

mkdir -p "$TRAVAIL" && cd "$TRAVAIL"
if [ ! -d kit/NKCanvasReseau ]; then
	curl -sL -o kit.zip "$KIT_URL"
	echo "$KIT_SHA  kit.zip" | sha256sum -c -
	unzip -q kit.zip -d kit
fi
K=$TRAVAIL/kit/NKCanvasReseau
[ -d nkentseu ] || git clone -q --filter=blob:none https://github.com/Rihen-Universe/Nkentseu nkentseu

# Les sources de NKImage avant, et après le correctif.
rm -rf avant apres && mkdir avant apres
git -C nkentseu archive $AVANT Kernel/Runtime/NKImage Kernel/Runtime/NKMedia | tar -x -C avant
git -C nkentseu archive $AVANT Kernel/Runtime/NKImage Kernel/Runtime/NKMedia | tar -x -C apres
(cd apres && git apply "$DEPOT/moteur/webp.diff")

# Construit NKImage.a à partir d'un dossier de sources (les fichiers listés dans NKImage.jenga).
construire() {
	local racine=$1/Kernel/Runtime/NKImage obj=$1/obj
	mkdir -p "$obj"
	for f in $(grep -oE '"src/NKImage/[^"]+\.cpp"' "$racine/NKImage.jenga" | tr -d '"'); do
		[ -f "$racine/$f" ] || continue   # NKImage.jenga cite quelques fichiers absents du dépôt
		clang++ -std=c++17 -g -O0 -D_DEBUG -I"$racine/src" -I"$K/include" -c "$racine/$f" -o "$obj/$(echo "$f" | tr / _).o" &
	done
	wait
	ar rcs "$1/NKImage.a" "$obj"/*.o
}

L=$K/lib/Debug-Linux
for v in avant apres; do
	construire $v
	clang++ -std=c++17 -g -I"$v/Kernel/Runtime/NKImage/src" -I"$K/include" \
		-c "$DEPOT/tests/moteur/test_webp_detection.cpp" -o $v/test.o
	clang++ -fuse-ld=lld $v/test.o -Wl,--start-group $v/NKImage.a $L/NKStream.a $L/NKFileSystem.a $L/NKLogger.a \
		$L/NKMath.a $L/NKThreading.a $L/NKContainers.a $L/NKMemory.a $L/NKCore.a $L/NKPlatform.a -Wl,--end-group \
		-lpthread -lm -o $v/TestWebp
	echo "== NKImage $v le correctif"
	set +e
	$v/TestWebp "$DEPOT/tests/moteur/rouge_sans_perte.webp" "$DEPOT/tests/moteur/rouge_avec_perte.webp"
	echo "code de sortie : $?"
	set -e
done
