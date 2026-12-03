#!/bin/sh
set -eu

: "${DOOP_OWNER_PASSWORD:?Doop startup requires DOOP_OWNER_PASSWORD}"
: "${BETTER_AUTH_SECRET:?Doop startup requires BETTER_AUTH_SECRET}"
: "${DOOP_ENCRYPTION_SEED:?Doop startup requires DOOP_ENCRYPTION_SEED}"
if [ "${#DOOP_OWNER_PASSWORD}" -lt 24 ] || [ "${#BETTER_AUTH_SECRET}" -lt 32 ] || [ "${#DOOP_ENCRYPTION_SEED}" -lt 32 ]; then
  echo 'Doop startup requires a 24-character owner password and 32-character auth and encryption secrets.' >&2
  exit 1
fi
: "${DATABASE_URL:?Doop startup requires DATABASE_URL}"
: "${BETTER_AUTH_URL:?Doop startup requires BETTER_AUTH_URL}"
export SECRETS_ENCRYPTION_KEYS="k1:$(node -p "require('node:crypto').createHash('sha256').update(process.env.DOOP_ENCRYPTION_SEED).digest('base64')")"

mkdir -p /app/data
chown node:node /app/data
exec setpriv --reuid=node --regid=node --init-groups "$@"
