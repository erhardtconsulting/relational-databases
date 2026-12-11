---
name: textbook-authoring
description: Create or revise DB-1 textbook chapters and pages in docs/ using MyST and Jupyter Book. Use when changing textbook content, structure, citations, diagrams, or navigation.
---

# Textbook authoring

1. Read `AGENTS.md` and `.github/instructions/textbook.instructions.md` before editing. If the work includes SQL, also read `.github/instructions/sql.instructions.md`.
2. Inspect the target chapter's introduction, neighboring pages, and conclusion. Check the related slides and exercises when changing a topic so the teaching material stays consistent.
3. Write learner-facing content in Swiss Standard German: use `du`, write umlauts normally, and never use `ß`. Keep technical artifacts in English.
4. Build the topic from a practical reason to learn it, explain foundations clearly, guide learners through examples, and include relevant transfer or edge cases. Do not use these stages as rigid section headings.
5. Explain concepts visually where useful. Prefer maintainable MyST Mermaid diagrams, tables, and annotated SQL examples with expected results. Keep SQL valid for PostgreSQL and prefer the `verein` database.
6. Cite externally sourced facts, statistics, quotes, and non-trivial historical or technical claims immediately with `{cite}`key``. Add or update the matching entry in `docs/references.bib`; do not invent citations.
7. Add every new page to the appropriate location in `docs/myst.yml` and keep its chapter title and ordering consistent with the existing navigation.
8. Build the book from `docs/` with `jupyter book build --html`. Resolve new build warnings, broken references, or unknown citation keys before finishing.
