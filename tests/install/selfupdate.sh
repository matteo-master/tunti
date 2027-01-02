#!/bin/bash
# the published update: an older version installed, then nobody touches it and the public feed must bring the new one. Throw-away machine only.
[ "$GITHUB_ACTIONS" = true ] || [ -n "$FORCE" ] || exit 1
H="$(cd "$(dirname "$0")" && pwd)"; W="$(mktemp -d)"; export TUNTI_SITE=http://127.0.0.1:9100 TUNTI_LANG=it TUNTI_ROOT=1 LIVE=1 TUNTI_UPDATE_EVERY=20000; A=~/.local/share/tunti/app
WANT=$(curl -fsSL https://huggingface.co/datasets/masterbudz01/tunti/resolve/main/update.json | node -e 'let s="";process.stdin.on("data",c=>s+=c).on("end",()=>console.log(JSON.parse(s).packages.universal.version))'); OS=$(uname -s | tr A-Z a-z)
node "$H/mock-supabase.mjs" 9101 http://127.0.0.1:9100 "$W/account-config.json" >/dev/null & P1=$!; sleep 1
node "$H/site.mjs" "$W" "os=$OS&arch=$(uname -m)&ram=8000&libc=glibc&old=0" >"$W/site.log" & P2=$!; until grep -q ready "$W/site.log" 2>/dev/null; do sleep 1; done
C="curl -fsSL $TUNTI_SITE/install | sh"; if [ "$OS" = darwin ]; then script -q /dev/null sh -c "$C"; else script -qec "$C" /dev/null; fi </dev/null | tail -2
echo "installed $(cat $A/VERSION), published $WANT"; echo mine >~/Tunti/mine.txt; for i in $(seq 200); do [ "$(cat $A/VERSION 2>/dev/null)" = "$WANT" ] && break; sleep 2; done; sleep 15
cat ~/.tunti/logs/update.log; R=0; [ "$(cat $A/VERSION)" = "$WANT" ] && curl -fs http://127.0.0.1:20300/api/health && [ -f ~/Tunti/mine.txt ] && echo " PASS updated by itself to $WANT" || { echo " FAIL"; R=1; }
kill $P1 $P2; exit $R
