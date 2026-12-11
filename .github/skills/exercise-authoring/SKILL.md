---
name: exercise-authoring
description: Create or revise DB-1 learner exercise sheets in exercises/ for Pandoc PDF. Use when designing tasks, scenarios, expected results, or self-checks.
---

# Exercise authoring

1. Read `AGENTS.md` and `.github/instructions/exercises.instructions.md` before editing. If the work includes SQL, also read `.github/instructions/sql.instructions.md`.
2. Inspect the existing exercise sheets for the same chapter and check the matching textbook and slides. Reuse established terminology and build on previously taught concepts.
3. Write learner-facing content in Swiss Standard German: use `du`, write umlauts normally, and never use `ß`. Keep technical artifacts in English.
4. Follow the required Pandoc YAML front matter, ASCII filename convention, and section order in the exercise instructions. Use plain Pandoc Markdown, not MyST directives or Mermaid.
5. Start with a realistic scenario and a clear learning purpose. Increase difficulty gradually, preferably using the `verein` database, and give learners feedback they can check themselves (expected row counts, result columns, or check queries).
6. Do not add model solutions to this public repository. If a task requires creating or editing a solution, ask the maintainer where it belongs; solutions should explain the reasoning, not only show final SQL.
7. Render the changed sheet to PDF using the Pandoc command in `AGENTS.md`. Check that the output is readable and that generated files are not committed.
