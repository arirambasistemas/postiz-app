#!/bin/sh
set -eu

mkdir -p "${UPLOAD_DIRECTORY:-/uploads}" /config

if [ "${SKIP_DB_PUSH:-false}" != "true" ]; then
  pnpm run prisma-db-push
fi

nginx
exec pnpm run start:container
