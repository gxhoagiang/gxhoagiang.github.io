#!/usr/bin/env bash
# Kiểm thử CSDL + RLS qua PostgREST bằng JWT thật. Cần: PostgreSQL 16, PostgREST, python3 (requests, PyJWT).
# Dùng:  bash supabase/tests/run_db_tests.sh
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
PGBIN="$(ls -d /usr/lib/postgresql/*/bin | tail -1)"
PGDATA=/tmp/gx_pgdata; PGPORT=54329; REST_PORT=3731
JWT_SECRET='test-secret-test-secret-test-secret-123456'
PGREST="${PGREST:-/opt/pgrst/postgrest}"
run_pg() { su postgres -c "$*"; }

cleanup() { [ -n "${REST_PID:-}" ] && kill "$REST_PID" 2>/dev/null || true; run_pg "$PGBIN/pg_ctl -D $PGDATA stop -m fast" >/dev/null 2>&1 || true; }
trap cleanup EXIT

rm -rf "$PGDATA"; mkdir -p "$PGDATA"; chown postgres "$PGDATA"
run_pg "$PGBIN/initdb -D $PGDATA -A trust -E UTF8 --locale=C.UTF-8" >/dev/null
run_pg "$PGBIN/pg_ctl -D $PGDATA -o '-p $PGPORT -k /tmp' -l /tmp/gx_pg.log -w start" >/dev/null
PSQL="psql -h /tmp -p $PGPORT -U postgres -v ON_ERROR_STOP=1 -q"
run_pg "$PSQL -d postgres -c 'create database gx_test'"
for f in supabase/tests/00_supabase_stub.sql supabase/migrations/20261213000001_schema.sql \
         supabase/migrations/20261213000002_rls.sql supabase/migrations/20261213000003_storage.sql supabase/seed.sql supabase/seed/legacy_posts.sql; do
  echo "· áp dụng $f"; run_pg "$PSQL -d gx_test -f $ROOT/$f" >/dev/null
done

cat > /tmp/gx_pgrst.conf <<CONF
db-uri = "postgres://authenticator:authenticator_pw@127.0.0.1:$PGPORT/gx_test"
db-schemas = "public"
db-anon-role = "anon"
jwt-secret = "$JWT_SECRET"
server-port = $REST_PORT
CONF
# PostgreSQL (TCP) cần mật khẩu cho authenticator
run_pg "$PSQL -d gx_test -c \"alter system set listen_addresses='127.0.0.1'\"" >/dev/null
run_pg "$PGBIN/pg_ctl -D $PGDATA -o '-p $PGPORT -k /tmp' -w restart" >/dev/null
echo "host all authenticator 127.0.0.1/32 md5" >> "$PGDATA/pg_hba.conf"; run_pg "$PGBIN/pg_ctl -D $PGDATA reload" >/dev/null
"$PGREST" /tmp/gx_pgrst.conf >/tmp/gx_pgrst.log 2>&1 & REST_PID=$!
sleep 2

export GX_REST="http://127.0.0.1:$REST_PORT" GX_JWT_SECRET="$JWT_SECRET" GX_PSQL_CMD="su postgres -c \"$PSQL -d gx_test -At\""
export GX_PGPORT=$PGPORT
export GX_ROOT="$ROOT"
python3 "$ROOT/${GX_TEST_SCRIPT:-supabase/tests/test_rls.py}"
