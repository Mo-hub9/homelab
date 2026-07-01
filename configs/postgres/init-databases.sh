#!/bin/bash
set -e
psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" <<-EOSQL
    CREATE DATABASE IF NOT EXISTS nextcloud;
    CREATE DATABASE IF NOT EXISTS gitea;
EOSQL
