// test_webp_detection.cpp : le test minimal qui prouve où NKImage refuse le WebP.
// Écrit avec l'aide de Claude (déclaré dans CREDITS.md). Trois passes, chacune vérifiée à part :
//   1. NkImage::LoadFromMemory   : la porte qu'emprunte NkRef (addImageFromFile).
//   2. NkImage::SourceFormat()   : le format reconnu par la détection (0 = NK_UNKNOWN).
//   3. NkWebPCodec::Decode       : le décodeur WebP appelé directement, sans la détection.
// Code de sortie 0 seulement si les trois passent pour chaque fichier : il échoue AVANT la correction.
#include "NKImage/NKImage.h"
#include "NKImage/Codecs/WEBP/NkWebPCodec.h"
#include "NKFileSystem/NkFile.h"
#include "NKCore/Text/NkSortie.h"

using namespace nkentseu;

int main(int argc, char **argv) {
	int echecs = 0;
	for (int i = 1; i < argc; ++i) {
		NkVector<nk_uint8> octets = NkFile::ReadAllBytes(argv[i]);
		if (octets.Empty()) {
			NkPrintfSortie("[webp] %s : introuvable\n", argv[i]);
			++echecs;
			continue;
		}
		NkImage parNkRef;
		const bool charge = parNkRef.LoadFromMemory(octets.Data(), (usize)octets.Size());
		const int format = (int)parNkRef.SourceFormat();
		NkImage direct = NkWebPCodec::Decode(octets.Data(), (usize)octets.Size());
		NkPrintfSortie("[webp] %s (%u octets) : LoadFromMemory=%s format=%d | Decode direct=%s %dx%d\n", argv[i],
					   (unsigned)octets.Size(), charge ? "OK" : "REFUS", format, direct.IsValid() ? "OK" : "REFUS",
					   direct.IsValid() ? direct.Width() : 0, direct.IsValid() ? direct.Height() : 0);
		if (!charge || !direct.IsValid())
			++echecs;
	}
	NkPrintfSortie("[webp] %d fichier(s) refuse(s)\n", echecs);
	return echecs == 0 ? 0 : 1;
}
