#!/bin/sh
set -eu

PB_DATA_DIR="${PB_DATA_DIR:-/pb/pb_data}"
PB_MIGRATIONS_DIR="${PB_MIGRATIONS_DIR:-/pb/pb_migrations}"
PB_HTTP="${PB_HTTP:-0.0.0.0:8090}"

if [ -n "${POCKETBASE_SUPERUSER_EMAIL:-}" ] && [ -n "${POCKETBASE_SUPERUSER_PASSWORD:-}" ]; then
  echo "entrypoint: upserting superuser ${POCKETBASE_SUPERUSER_EMAIL}"
  /pb/pocketbase superuser upsert \
    "${POCKETBASE_SUPERUSER_EMAIL}" \
    "${POCKETBASE_SUPERUSER_PASSWORD}" \
    --dir "${PB_DATA_DIR}"
else
  echo "entrypoint: POCKETBASE_SUPERUSER_EMAIL/PASSWORD not set, skipping superuser upsert" >&2
fi

exec /pb/pocketbase serve \
  --http="${PB_HTTP}" \
  --dir="${PB_DATA_DIR}" \
  --migrationsDir="${PB_MIGRATIONS_DIR}" \
  "$@"
