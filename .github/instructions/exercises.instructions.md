---
applyTo: "exercises/**"
---

# Exercise rules (Pandoc PDF)

- Location: `exercises/<n>_<topic>/<nr>[a-z] - <Titel>.md` (ASCII file names). Each file is rendered to PDF by CI with Pandoc and the `eisvogel` template.
- Required YAML front matter:

  ```yaml
  ---
  title: "<Kapitel> / Übung <nr>: <Titel>"
  author:
      - Simon Erhardt
  date: "DD.MM.YYYY"
  keywords:
      - SQL
  ---
  ```

- Use plain Pandoc Markdown only: no MyST directives, no `{cite}` roles, no Mermaid (it is not rendered in the PDF). Use images in a local `img/` folder instead.
- Established section order: `Lernziele`, `Relevanz für die Praxis`, `Theoretische Grundlagen`, `Vorbereitung der Umgebung`, `Aufgabenszenario` / `Aufgaben` (or `Praktische Übungen`), `Hinweise zur Bearbeitung`, `Herausforderungen und Erweiterungen` / `Zusatzaufgaben`, `Reflexion`.
- Increase complexity within a sheet and across `a`/`b`/`c` variants; use realistic scenarios, preferably on the `verein` sample database.
- Design for immediate feedback: state expected row counts, result columns, or check queries learners can run themselves.
- Model solutions: reviewing them is an open task, and learners asked for more explanation in them. A solution must explain the reasoning step by step (why this join, filter, or transaction boundary), not only show the final SQL, and must be checked against the `verein` container. Ask the maintainer where a new solution should be stored before adding it, since none are in this repository yet.
- Language: Swiss Standard German, no `ß`, umlauts written normally, professional "du".
- Validate by rendering the changed file with the Pandoc command from `AGENTS.md`.
