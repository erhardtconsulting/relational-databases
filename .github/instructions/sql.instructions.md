---
applyTo: "postgres/**,**/*.sql"
---

# SQL and sample database rules

- Target dialect is PostgreSQL 17 (the version pinned in `postgres/verein.Dockerfile`). Mention dialect differences explicitly when teaching portable SQL.
- The `verein` database is created by `postgres/sql/verein/0-schema.sql` (role, database, tables: `Funktion`, `Status`, `Person`, `Funktionsbesetzung`, `Anlass`, `Teilnehmer`, `Sponsor`, `Spende`, `Sponsorenkontakt`) and seeded by `1-data.sql`. Scripts run in file-name order via `docker-entrypoint-initdb.d`.
- Keep the existing German, PascalCase table naming and uppercase SQL keywords.
- Schema or data changes are breaking for course material: update all affected book examples, slides, and exercises (including stated expected results) in the same change.
- Scripts must run cleanly on a fresh container: `podman build -f postgres/verein.Dockerfile -t vereindb postgres && podman run --rm vereindb`.
- Default credentials (`hftm_admin`, `vereinuser`) are intentional for teaching; never add real secrets.
- Do not bump the base image tag or digest manually; Renovate manages it.
