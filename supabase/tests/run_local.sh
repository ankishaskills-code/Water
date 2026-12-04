#!/usr/bin/env bash
# Runs supabase/tests/rls_test.sql against a throwaway local PostgreSQL
# database. Usage: PGHOST=... PGPORT=... PGUSER=postgres supabase/tests/run_local.sh
set -euo pipefail
cd "$(dirname "$0")/../.."
psql -qc "drop database if exists hydra_test" -c "create database hydra_test"
psql -d hydra_test -q -f supabase/tests/rls_test.sql
