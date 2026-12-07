#!/usr/bin/env bash
set -euo pipefail
BASE="${BASE:-http://127.0.0.1:8080}"

check() {
  local path="$1" expect="$2" out code
  out=$(curl -s -w '\n%{http_code}' "$BASE$path")
  code=$(echo "$out" | tail -n1)
  [ "$code" = "200" ] || { echo "FAIL $path -> HTTP $code"; exit 1; }
  echo "$out" | grep -q "$expect" || { echo "FAIL $path missing '$expect'"; exit 1; }
  echo "PASS $path (200)"
}

check /health '"ok"'
check /api/products 'Docker in Practice'
check '/api/products?q=docker' 'Docker in Practice'
check / 'Nile Market'

code=$(curl -s -o /dev/null -w '%{http_code}' "$BASE/does-not-exist")
[ "$code" = "404" ] || { echo "FAIL unknown path -> HTTP $code"; exit 1; }
echo "PASS unknown path (404)"
code=$(curl -s -o /dev/null -w '%{http_code}' -X POST "$BASE/api/cart/smoke/items" \
  -H 'Content-Type: application/json' -d '{"productId":2,"qty":1}')
[ "$code" = "201" ] || { echo "FAIL cart add -> HTTP $code"; exit 1; }
echo "PASS cart add (201)"
echo "ALL SMOKE TESTS PASSED"
