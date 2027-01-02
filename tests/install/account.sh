#!/bin/bash
# A new Mac without an account: the chat in Safari must explain how to connect it, never "Error: HTTP 402".
#   TUNTI_PKG=<address of Tunti-Universal-*.tar.gz> bash account.sh
set -u; H="$(cd "$(dirname "$0")" && pwd)"; W="$(mktemp -d)"; mkdir -p "$W/home"
curl -fsSL -o "$W/t.tgz" "$TUNTI_PKG" && tar xzf "$W/t.tgz" -C "$W" || { echo "FAIL download"; exit 1; }
HOME="$W/home" TUNTI_PORT=20566 TUNTI_NO_OPEN=1 TUNTI_LANG=it node "$W/tunti/core/src/headless.mjs" >"$W/log" 2>&1 & P=$!
for i in $(seq 40); do curl -fs http://127.0.0.1:20566/api/health >/dev/null && break; sleep 1; done; tail -2 "$W/log"
sudo safaridriver --enable; safaridriver -p 4599 & S=$!; sleep 3
node "$H/account.mjs" "$W/home/.tunti/settings.json" "${SHOT:-/tmp/shot.png}"; R=$?; kill $P $S; exit $R
