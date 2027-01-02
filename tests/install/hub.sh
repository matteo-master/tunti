#!/bin/bash
# The Model Hub and the training, from the published package: the engine comes down, a small model is taught, it answers what it was taught.
#   TUNTI_PKG=<address of Tunti-Universal-*.tar.gz> bash hub.sh
set -u; H="$(cd "$(dirname "$0")" && pwd)"; W="$(mktemp -d)"; export HOME="$W/home" TUNTI_PORT=20566 TUNTI_NO_OPEN=1 TUNTI_LANG=it; mkdir -p "$HOME"
curl -fsSL -o "$W/t.tgz" "$TUNTI_PKG" && tar xzf "$W/t.tgz" -C "$W" || { echo "FAIL download"; exit 1; }
# the computer of the test is small: it says it has 8 cores and 16 GB, to go through the same way as a real Mac
echo 'const os=require("os"),c=os.cpus;os.cpus=()=>{const l=c();while(l.length<8)l.push({...l[0]});return l};os.totalmem=()=>17179869184;' >"$W/big.cjs"
NODE_OPTIONS="--require $W/big.cjs" node "$W/tunti/core/src/headless.mjs" >"$W/log" 2>&1 & P=$!
for i in $(seq 40); do curl -fs http://127.0.0.1:20566/api/health >/dev/null && break; sleep 1; done; tail -2 "$W/log"
node "$H/hub.mjs" "$HOME/.tunti/settings.json"; R=$?; if kill -0 $P 2>/dev/null; then echo "PASS Tunti is still on"; else wait $P; echo "FAIL Tunti is gone, exit $?"; R=1; fi; cat "$HOME"/.tunti/models/engine-*/tried.json 2>/dev/null; echo; echo "--- what Tunti said"; grep -v "^$" "$W/log" | tail -25 | cut -c1-300; grep -hE "WARN|ERROR" "$HOME"/.tunti/logs/*.log | cut -c1-600 | tail; kill $P; exit $R
