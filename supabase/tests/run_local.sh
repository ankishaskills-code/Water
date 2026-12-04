#!/usr/bin/env bash
# Runs the schema / RLS checks against a local PostgreSQL (15+).
# Uses PGHOST/PGPORT/PGUSER from the environment; needs a superuser.
set -euo pipefail
cd "$(dirname "$0")/../.."
# Older Supabase projects grant table privileges by default; newer ones don't.
for mode in true false; do
  echo "== default grants: $mode"
  psql -qc "drop database if exists hydra_test"
  # Roles are cluster-wide; recreate them so the script can be re-run.
  psql -qc "drop role if exists anon" -c "drop role if exists authenticated"
  psql -qc "create database hydra_test"
  psql -d hydra_test -q -v ON_ERROR_STOP=1 -v default_grants=$mode \
    -f supabase/tests/rls_test.sql
done
