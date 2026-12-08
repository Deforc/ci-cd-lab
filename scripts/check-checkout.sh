#!/usr/bin/env bash
set -euo pipefail

response_file=$(mktemp)
trap 'rm -f "$response_file"' EXIT

status=$(curl --silent --show-error --max-time 10 --output "$response_file" \
  --write-out '%{http_code}' "http://127.0.0.1:${CHECKOUT_PORT:-8080}/api/checkout")
printf 'GET /api/checkout returned HTTP %s\n' "$status"
jq . "$response_file"
test "$status" = 200
jq -e '.total == 1250' "$response_file"
