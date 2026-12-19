FROM docker.io/library/postgres:19.0@sha256:f8f9045d6c44914ba11f543c384de341695e210d2af440c6b82a409de20a80c6

# Set default admin password (hftm_admin)
ENV POSTGRES_PASSWORD=hftm_admin

COPY ./sql/verein/0-schema.sql /docker-entrypoint-initdb.d
COPY ./sql/verein/1-data.sql /docker-entrypoint-initdb.d