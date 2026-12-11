---
applyTo: "docs/**"
---

# Textbook rules (MyST / Jupyter Book)

- Content language: Swiss Standard German, no `ß`, umlauts written normally, professional "du". See `AGENTS.md`.
- Structure per chapter: `docs/<n>_<topic>/0_intro.md` (motivation, Mermaid overview, learning objectives in a `:::{important} Lernziele` admonition), numbered subpages, and a closing `*_conclusion.md` with key points, reflection, and outlook.
- Every new page must be added to the `toc` in `docs/myst.yml`; keep the chapter title there in German.
- Apply the four-level didactic model (relevance → foundations → application → transfer) without using the level names as headings.
- Explain concepts step by step and visually: prefer ```` ```{mermaid} ```` diagrams, tables, and annotated SQL examples with expected result sets. Learner feedback asks for more visual SQL explanations.
- Use MyST admonitions already in use: `important`, `tip`, `seealso` (`:::{...}` syntax).
- Citations: ``{cite}`key` `` directly after the claim; add the entry to `docs/references.bib`. No citations for basic SQL syntax or general knowledge.
- SQL examples must be valid PostgreSQL and preferably run against the `verein` sample database.
- Images go into the chapter's `img/` folder with ASCII, lowercase, underscore file names and meaningful German alt text.
- Validate with `cd docs && jupyter book build --html`; do not introduce new build warnings (broken references, unknown citation keys).
