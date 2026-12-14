#!/bin/bash
set -euo pipefail

(
  for prefix in AUTH PREDICTIONS; do
    user_var="${prefix}_DB_USER"
    pass_var="${prefix}_DB_PASSWORD"
    db_var="${prefix}_DB_NAME"

    psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname postgres \
      -v u="${!user_var}" -v p="${!pass_var}" -v d="${!db_var}" <<'SQL'
  CREATE ROLE :"u" LOGIN PASSWORD :'p';
  CREATE DATABASE :"d" OWNER :"u";
  REVOKE CONNECT ON DATABASE :"d" FROM PUBLIC;
  SQL
  done
)