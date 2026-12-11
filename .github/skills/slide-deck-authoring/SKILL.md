---
name: slide-deck-authoring
description: Create or revise DB-1 Marp lecture slide decks in slides/. Use when changing slide content, lecturer notes, visuals, or the lesson flow.
---

# Slide deck authoring

1. Read `AGENTS.md` and `.github/instructions/slides.instructions.md` before editing. If the work includes SQL, also read `.github/instructions/sql.instructions.md`.
2. Inspect the corresponding textbook chapter and exercises, plus a nearby deck with a similar topic. Keep terminology, examples, and chapter numbering aligned.
3. Write learner-facing content in Swiss Standard German: use `du`, write umlauts normally, and never use `ß`. Keep technical artifacts in English.
4. Follow the established Marp front matter, HFTM title-slide markup, footer, and theme. Use ASCII filenames and respect existing layouts; do not introduce inline styles or a new theme.
5. Keep slides concise, visual, and discussion-oriented: one main idea per slide, with short text, diagrams, tables, or readable SQL snippets instead of dense prose.
6. Put useful lecturer explanations in HTML comments directly below each content-slide heading. Keep the lesson flow practical: opening and objectives, alternating explanation and activity, then reflection and outlook.
7. Render with `npm run slides:pdf` and address rendering issues before finishing. Do not commit generated output.
