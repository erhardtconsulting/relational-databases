# AGENTS.md – DB-1 "Relationale Datenbanken"

Guidance for AI coding agents working in this repository. Technical artifacts (this file, rule files, code comments in tooling, commit messages) are written in **English**. Course content is written in **German** (see [Language](#language)).

**Before editing any file, check [Path-specific rules](#path-specific-rules-mandatory) and read the matching file in `.github/instructions/`.**

## Project overview

DB-1 (`db1`) is the introductory relational databases module taught to IT students at HFTM (Höhere Fachschule für Technik Mittelland). This repository (`erhardtconsulting/relational-databases`) holds all public course material and is checked out as the `db-1` submodule of a larger course workspace (sibling modules such as `db-2` live outside this repository).

Published at <https://relational-databases.erhardt.consulting/> under CC-BY-SA 4.0.

| Path | Purpose | Tooling |
|---|---|---|
| `docs/` | Textbook (chapters `1_history` … `9_projektwerkstatt`), `myst.yml` (TOC, site nav), `references.bib` | MyST / Jupyter Book 2 (Poetry) |
| `slides/` | Lecture slides, one Marp file per chapter (`5 - SQL Basics.md`, `7a - …`), `themes/hftm.css`, `img/` | Marp CLI (npm) |
| `exercises/<n>_<topic>/` | Exercise sheets with YAML front matter, rendered to PDF | Pandoc + `eisvogel` template |
| `postgres/` | `verein.Dockerfile` + `sql/verein/0-schema.sql`, `1-data.sql`: the "Verein" (club) sample database used across exercises | PostgreSQL 17 container |
| `teacher/` | Private submodule (`erhardtconsulting/relational-databases-teacher`): exams, solutions, and internal materials. Never published. | Pandoc + `eisvogel` (see `teacher/AGENTS.md`) |
| `.github/workflows/` | `deploy-artifacts.yml` (book, PDFs, GitHub Pages), `build-pg-verein*.yml` / `build-container.yml` (container image) | GitHub Actions |
| `.github/ISSUE_TEMPLATE/` | German issue form for reporting errors in course material | — |

Chapter numbering is shared across book, slides, and exercises (1 history, 2 DBMS overview, 3 setup, 4 ACID/transactions, 5 SQL basics, 6 relations/normalization, 7 advanced SQL, 8 user management/DCL, 9 Verein project workshop). `exercises/8_exam_preparation` is exam preparation spanning chapters 4–8.

### Current status and known gaps

- Textbook and exercises are well advanced; slides and quizzes are partially open.
- Known gaps: rework SQL basics, slides for advanced SQL (`7*` decks have almost no speaker notes), Moodle training/quizzes, review of model solutions.
- Learner feedback to address: more visual SQL explanations, a gentler build-up of transactions, more explanation in exercise solutions.
- `docs/myst.yml` site nav only links exercises for chapters 4 and 5; add new exercise folders there when relevant.

## Commands

```bash
# Textbook (Python >= 3.12, Poetry)
poetry install
cd docs && jupyter book build --html      # CI build; `jupyter book start` for live preview

# Slides (Node 22)
npm install
npm run slides:serve                       # live preview on port 5001
npm run slides:pdf                         # PDFs into slides/_build/

# Exercise PDF (same as CI)
podman run --rm -v "$(pwd):/data" docker.io/pandoc/extra --template eisvogel \
  -f markdown -t pdf "/data/exercises/<dir>/<file>.md" -o "/data/<out>.pdf"

# Sample database
podman build -f postgres/verein.Dockerfile -t vereindb postgres
podman run --rm -p 5432:5432 vereindb      # db `verein`, user/password `vereinuser`
```

There is no automated test suite. Validate changes by building the affected artifact (book build must succeed without new warnings; slides must render; SQL must run against the `verein` container).

## Global rules

### Language

- Course material (book, slides, exercises, quizzes, solutions) and new project documentation are written in **German, Swiss Standard German** (Schweizer Hochdeutsch).
- **Never use `ß`**; always write `ss` (e.g. `gross`, `Strasse`, `schliessen`).
- German umlauts (`ä`, `ö`, `ü`, `Ä`, `Ö`, `Ü`) are allowed and must be written normally in content. Do not replace them with `ae`/`oe`/`ue` in prose.
- File and directory names stay ASCII (existing convention: `Uebersicht`, `Atomaritaet`, `Nebenlaeufigkeit`).
- Address learners with the professional informal "du".
- English is used only for technical metadata and tooling where existing files dictate it (README, workflows, `package.json`, `pyproject.toml`, `AGENTS.md`, `.github/instructions/`, commit messages). SQL keywords and identifiers follow the existing schema (German table names such as `Person`, `Anlass`).

### Didactics

Apply this four-level model to chapters, lessons, examples, and exercises. Use it to structure content; **do not** use the level names as literal headings.

1. **Personal relevance** – practical benefit, real-world trigger, learning gain.
2. **Foundations** – introduce terms, theory, and formal principles clearly.
3. **Application** – guided usage, examples, step-by-step explanations, best practices.
4. **Transfer** – edge cases, troubleshooting, scaling, alternatives, creative extensions.

Standard lesson rhythm (about 90–110 minutes):

- **Opening** 10–15 min: activate prior knowledge, practical example, learning objectives.
- **Main part** 60–75 min: alternate theory and practice, mini-challenges, joint analysis.
- **Closing** 15–20 min: key points, reflection, outlook.

Material types:

- **Textbook**: explanatory, visually supported, reference character.
- **Slides**: concise, discussion-oriented, lecturer notes in HTML comments.
- **Exercises**: increasing complexity, realistic scenarios, feedback as immediate as possible.
- **Quizzes / self-tests**: check understanding and expose knowledge gaps.

### Sources and citations

- Cite externally sourced facts, statistics, quotes, and non-trivial historical or technical claims with MyST syntax ``{cite}`key` `` directly after the claim.
- Add BibTeX entries to `docs/references.bib` (see `citation_guide.md`). Use descriptive keys (`dataversity_history`) and include `url` and `urldate` for online sources.
- Do **not** cite basic SQL syntax, self-created exercises, or common foundational knowledge.
- Never invent sources. If a claim cannot be sourced, rephrase or drop it.

### Diagrams

Prefer Mermaid (` ```{mermaid} ` in MyST) for ER diagrams, flowcharts, and sequence diagrams so they stay maintainable in Markdown. Use images in a local `img/` folder only when Mermaid is insufficient (e.g. screenshots).

### Consistency across artifacts

- When changing a topic, check the matching book chapter, slide deck, and exercise folder for consistency.
- Exercises and examples should use the `verein` sample database whenever possible. If you change `postgres/sql/verein/*.sql`, update every affected exercise and example.
- Keep chapter numbering aligned across `docs/`, `slides/`, and `exercises/`; register new book pages in `docs/myst.yml`.

### Repository hygiene

- Do not commit build output (`_build`, `slide-output`, `node_modules`) or `.DS_Store`.
- Do not edit `package-lock.json` / `poetry.lock` by hand; use `npm` / `poetry`.
- Docker image and GitHub Action versions are pinned by digest and managed by Renovate; do not bump them manually.
- `postgres/verein.Dockerfile` contains intentional teaching-only default credentials; do not treat them as production secrets and do not add real secrets anywhere.
- `teacher/` is a private submodule. Do not copy its content into public artifacts, do not enable recursive submodule checkout in CI, and never change its visibility without board approval.
- Commit messages follow Conventional Commits (`feat(...)`, `fix(...)`, `chore(...)`, `ci(...)`).

## Learning-content merge policy

Only the board may merge pull requests that change learning content, including textbook, slides, exercises, the `verein` SQL assets, quizzes, solutions, and lesson materials. Agents must not merge these pull requests. Agents may merge dependency-update pull requests only when they contain no learning-content changes; the board merges any mixed-content pull request.

## Path-specific rules (mandatory)

Additional rules for specific areas live in `.github/instructions/`. They apply to **every agent and tool**, not only GitHub Copilot. Copilot loads them automatically via their `applyTo` front matter. All other tools (Claude Code, Codex, Cursor, Gemini CLI, Aider, etc.) **must read the matching file before creating or editing files in that area**. When a change touches several areas, read every matching file.

| When you work on… | Read first |
|---|---|
| `docs/**` (textbook, `myst.yml`, `references.bib`) | [`.github/instructions/textbook.instructions.md`](.github/instructions/textbook.instructions.md) |
| `slides/**` (Marp decks, theme) | [`.github/instructions/slides.instructions.md`](.github/instructions/slides.instructions.md) |
| `exercises/**` (Pandoc exercise sheets, solutions) | [`.github/instructions/exercises.instructions.md`](.github/instructions/exercises.instructions.md) |
| `postgres/**`, any `*.sql` file, or SQL embedded in book, slides, or exercises | [`.github/instructions/sql.instructions.md`](.github/instructions/sql.instructions.md) |
| `teacher/**` (private course materials, exams) | [`teacher/AGENTS.md`](teacher/AGENTS.md) (inside the submodule) |

The global rules in this file always apply. If a path-specific rule conflicts with them, the path-specific rule wins for that area.

## Reusable skills

Task workflows are available in `.github/skills/` as portable Agent Skills (`SKILL.md` files):

- `textbook-authoring` – create or revise MyST textbook chapters.
- `slide-deck-authoring` – create or revise Marp lecture decks.
- `exercise-authoring` – create or revise learner exercise sheets.
- `sample-database-changes` – change the PostgreSQL `verein` schema or seed data and keep course examples consistent.

Use the matching skill when a task fits its description. Tools that do not automatically discover `.github/skills/` must read the matching `SKILL.md` directly. The skill format is portable; discovery locations can differ by tool.
