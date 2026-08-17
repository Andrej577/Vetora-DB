FROM mysql:8.4

COPY schema.sql /docker-entrypoint-initdb.d/001_schema.sql
COPY migrations/001_update_asset_paths.sql /docker-entrypoint-initdb.d/002_update_asset_paths.sql
