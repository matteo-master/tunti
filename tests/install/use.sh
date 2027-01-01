#!/bin/bash
# Tunti at work on the screen: the menu of the models, a program opened and written in, a drawing, its own window, Tunti Dive, the removal. Throw-away machine only.
[ "$GITHUB_ACTIONS" = true ] || [ -n "$FORCE" ] || exit 1
H="$(cd "$(dirname "$0")" && pwd)"; OUT="${OUT:-$(cd "$H/../.." && pwd)}"; W="$(mktemp -d)"; export TUNTI_SITE=http://127.0.0.1:9100 TUNTI_LANG=it TUNTI_ROOT=1 LIVE=1; T=~/.local/bin/tunti; BAD=0
OS=$(uname -s | tr A-Z a-z); shot() { if [ "$OS" = darwin ]; then screencapture -x "$OUT/$1.png"; else import -window root "$OUT/$1.png"; fi; }; ok() { if eval "$2"; then echo "PASS $1"; else echo "FAIL $1"; BAD=1; fi; }
node "$H/mock-supabase.mjs" 9101 http://127.0.0.1:9100 "$W/account-config.json" >/dev/null & P1=$!; sleep 1
node "$H/site.mjs" "$W" "os=$OS&arch=$(uname -m)&ram=8000&libc=glibc&old=0" >"$W/site.log" & P2=$!; until grep -q ready "$W/site.log"; do sleep 1; done
C="curl -fsSL $TUNTI_SITE/install | sh"; if [ "$OS" = darwin ]; then script -q /dev/null sh -c "$C"; else script -qec "$C" /dev/null; fi </dev/null | tail -4; cat ~/.local/share/tunti/app/VERSION
node "$H/menu.mjs" | cut -c1-700; M="$(node "$H/menu.mjs" | grep -o '"id":"kilo|[^"]*lightning[^"]*"' | head -1 | cut -d'"' -f4)"; [ -z "$M" ] || node "$H/menu.mjs" "$M" | cut -c1-120
node "$H/do.mjs" "Quanto fa 17 per 23? Rispondi solo con il numero." | tee "$W/1"; ok "question" 'grep -q "TUNTI:.*391" "$W/1"'; node "$H/menu.mjs" auto | cut -c1-60
$T permessi mouse on | tail -1; $T strumenti | head -30
node "$H/do.mjs" "apri il blocco note e scrivi: ciao dal Mac nel cloud" | tee "$W/2"; shot use-write; ok "program opened and written in" 'grep -q "ok Typed" "$W/2"'
node "$H/do.mjs" "apri paint e disegna una casa" | tee "$W/3"; shot use-draw; ok "drawing" 'grep -q "TUNTI: Fatto" "$W/3"'
($T dive >"$W/dive" 2>&1 &); for i in $(seq 90); do ps -axww -o args= | grep "[w]indow-app/" | grep -qi "type=renderer" && break; sleep 2; done; sleep 8; cat "$W/dive"; shot use-dive; ok "window and Tunti Dive" 'ps -axww -o args= | grep "[w]indow-app/" | grep -qi "type=renderer"'
grep -hE "WARN|ERROR" ~/.tunti/logs/*.log | tail -15 | sed 's/token=[0-9a-f]*/token=.../'
$T disinstalla | tail -3; sleep 2; ok "removed" '[ ! -e ~/.local/share/tunti/app ] && [ ! -e ~/.tunti/window-app ] && ! ps -axww -o args= | grep -q "[w]indow-app/"'
kill $P1 $P2; echo "RESULT $([ $BAD = 0 ] && echo OK || echo BAD)"; exit $BAD
