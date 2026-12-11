---
name: sample-database-changes
description: Change the PostgreSQL verein sample database schema or seed data and keep DB-1 examples consistent. Use when editing postgres/ or making a database change that affects course SQL.
---

# Sample database changes

1. Read `AGENTS.md` and `.github/instructions/sql.instructions.md` before editing. Also read the matching textbook, slide, or exercise instructions for every course-material area affected.
2. Inspect `postgres/sql/verein/0-schema.sql`, `postgres/sql/verein/1-data.sql`, and `postgres/verein.Dockerfile` before deciding how a change fits the initialization flow.
3. Preserve PostgreSQL 17 compatibility, the existing German PascalCase schema names, uppercase SQL keywords, and the teaching-only defaults. Keep initialization scripts valid in filename order on a fresh container.
4. Treat schema and seed-data changes as breaking for teaching content. Search affected chapters, slides, exercises, stated result sets, and check queries; update all affected examples in the same change.
5. Check that examples remain suitable for the learning level and that referenced sample rows exist. Avoid changing unrelated course material.
6. Validate with `podman build -f postgres/verein.Dockerfile -t vereindb postgres && podman run --rm vereindb`. If the runtime is unavailable, state that validation limitation explicitly.
