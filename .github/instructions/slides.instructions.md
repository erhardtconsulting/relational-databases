---
applyTo: "slides/**"
---

# Slide rules (Marp)

- One deck per chapter, file name `<n>[a-z] - <Titel>.md` (ASCII only, e.g. `2 - Uebersicht Datenbankensysteme.md`); text inside slides uses normal umlauts, no `ß`.
- Front matter: `theme: hftm` and a German `footer`. Start with the lead title slide using the existing `header-box` markup (`fachbereich`, `h1`, `date-author`).
- Respect the HFTM theme (`slides/themes/hftm.css`) and existing styling; do not add inline styles or new themes unless required.
- Slides are concise and discussion-oriented: short bullets, one idea per slide, visuals (images, tables, short SQL snippets) over prose.
- Put lecturer explanations in HTML comments (`<!-- ... -->`) directly below the slide heading. Every content slide should have notes; the `7*` decks currently lack them.
- Follow the lesson rhythm: opening (prior knowledge, practical example, objectives), main part alternating theory and mini-challenges, closing (key points, reflection, outlook).
- Keep slide content consistent with the matching textbook chapter and exercises.
- Images go into `slides/img/`; reference them relatively.
- Validate with `npm run slides:pdf` (or `npm run slides:serve` for preview).
