#!/bin/bash
# whole installation with a test account: no plan at first, active after a while; then the icon, a second run, the removal
[ -z "$FAKE" ] || PATH="$FAKE:$PATH"; H="$(cd "$(dirname "$0")" && pwd)"; W="$(mktemp -d)"; export TUNTI_SITE=http://127.0.0.1:9100 TUNTI_LANG=it TUNTI_ROOT=1
node "$H/mock-supabase.mjs" 9101 http://127.0.0.1:9100 "$W/account-config.json" & P1=$!; sleep 1
OS=$(uname -s | tr A-Z a-z); node "$H/site.mjs" "$W" "os=$OS&arch=$(uname -m)&ram=8000&libc=glibc&old=0" >"$W/site.log" & P2=$!
until grep -q ready "$W/site.log"; do sleep 1; done
set_() { curl -s -XPOST http://127.0.0.1:9101/test/set -d "$1"; echo; }
api() { K="$(sed -n 's/.*"token": *"\([^"]*\)".*/\1/p' ~/.tunti/settings.json | head -1)"; curl -s -m 30 -H "cookie: tunti_web=$K" -H 'content-type: application/json' -XPOST "http://127.0.0.1:20300/api/device/$1" -d "$2"; }
set_ '{"plan":null}'
( until curl -s http://127.0.0.1:20300/api/health >/dev/null; do sleep 1; done; sleep 45; echo "[$(date +%T)] PLAN ON" >>"$W/ev"; set_ '{"plan":"pro"}' >/dev/null ) &
echo "[$(date +%T)] start"; C="curl -fsSL $TUNTI_SITE/install | sh"
if [ "$OS" = darwin ]; then script -q /dev/null sh -c "$C"; else script -qec "$C" /dev/null; fi </dev/null
echo "[$(date +%T)] end"; cat "$W/ev"; cat ~/.local/share/tunti/tunti-icons
if [ "$OS" = darwin ]; then ls -la ~/Desktop /Applications/Tunti.app/Contents/*; codesign -dv /Applications/Tunti.app 2>&1 | head -4
  sleep 3; ps ax | grep -iE "20300|safari" | head -4; osascript -e 'tell application "Safari" to get URL of every document' 2>&1 | sed 's/token=.*/token=.../'
  ~/.local/bin/tunti ferma; sleep 2; echo "--- icon"; open /Applications/Tunti.app; echo "open: $?"; sleep 25; curl -s http://127.0.0.1:20300/api/health | head -c 200; echo; log show --last 1m --predicate 'process == "syspolicyd" OR eventMessage CONTAINS "eu.tunti"' 2>/dev/null | grep -i tunti | tail -8 | cut -c1-250
  screencapture -x "${SHOT:-/tmp/shot.png}" || true
else cat "${OPENED:-/dev/null}"; cat ~/.local/share/applications/tunti.desktop; ls -la ~/Desktop ~/Scrivania 2>/dev/null; ~/.local/bin/tunti ferma; echo "--- icon"; sh ~/.local/share/tunti/tunti-app; echo "icon: $?"; cat "${OPENED:-/dev/null}"; fi
echo "--- logout, icon again"; api account/logout '{}'; echo; if [ "$OS" = darwin ]; then open /Applications/Tunti.app; else (sh ~/.local/share/tunti/tunti-app &) ; fi; sleep 35; cat "${OPENED:-/dev/null}"; ~/.local/bin/tunti stato | head -2
echo "--- second run"; rm -rf ~/Desktop/Tunti ~/Desktop/tunti.desktop; if [ "$OS" = darwin ]; then script -q /dev/null sh -c "$C"; else script -qec "$C" /dev/null; fi </dev/null | tail -8; ls ~/Desktop
echo "--- removal"; ~/.local/bin/tunti disinstalla; ls -d /Applications/Tunti.app ~/Desktop/* ~/.local/share/tunti ~/.local/share/applications/* 2>/dev/null
kill $P1 $P2
