# tests/moteur : le WebP dans NKImage

- `rouge_sans_perte.webp` : 16×16 rouge, WebP sans perte (chunk `VP8L`).
- `rouge_avec_perte.webp` : 16×16 rouge, WebP avec perte (chunk `VP8 `), le format courant sur le web.

Fabriqués avec Pillow 13 / libwebp 1.6.0 (déclaré dans CREDITS.md). À compléter par de vrais `.webp` de l'artiste,
avec son accord.

Lancer : `test_webp_detection rouge_sans_perte.webp rouge_avec_perte.webp`. Avant correction, il doit échouer.
