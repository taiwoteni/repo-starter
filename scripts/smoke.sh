#!/usr/bin/env bash
# Starts the stack, checks the health endpoint, and stops the stack again.
set -euo pipefail

port="${APP_PORT:-8080}"

docker compose up -d --wait
trap 'docker compose down' EXIT

body="$(curl -fsS "http://localhost:${port}/healthz")"
if [ "$body" != "ok" ]; then
  echo "smoke test failed: /healthz returned '${body}'" >&2
  exit 1
fi
echo "smoke test passed: /healthz is ok"
