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
if [ "$OS" = darwin ]; then # first as on a new Mac, where the permission is missing: Tunti must say what to do; then the permission is given, as a person does in System Settings
  node "$H/do.mjs" "apri il blocco note e scrivi: ciao dal Mac nel cloud" | tee "$W/0"; shot use-permission; ok "says which permission is missing" 'grep -q "TUNTI:.*Accessibilità" "$W/0"'; pkill -f universalAccessAuthWarn; pkill -x TextEdit
  N="$(ps -axww -o args= | grep "[a]pp/core/src/headless.mjs" | head -1 | awk '{print $1}')"; echo "engine: $N"
  for d in "$HOME/Library" /Library; do for k in Accessibility ScreenCapture PostEvent; do sudo sqlite3 "$d/Application Support/com.apple.TCC/TCC.db" "INSERT OR REPLACE INTO access (service,client,client_type,auth_value,auth_reason,auth_version,indirect_object_identifier) VALUES ('kTCCService$k','$N',1,2,4,1,'UNUSED')" || echo "not written $d $k"; done; done; sleep 3
fi
node "$H/do.mjs" "apri il blocco note e scrivi: ciao dal Mac nel cloud" | tee "$W/2"; shot use-write; ok "program opened and written in" 'grep -q "ok Typed" "$W/2"'
if [ "$OS" = darwin ]; then # since macOS 15 the first picture of the screen asks once more: the person presses Allow
  node "$H/do.mjs" "apri paint e disegna una casa" | cut -c1-300; shot use-allow; osascript -e 'tell application "System Events" to tell process "UserNotificationCenter" to click button "Allow" of window 1' -e 'tell application "System Events" to tell process "UserNotificationCenter" to get entire contents of window 1' 2>&1 | cut -c1-300; pkill -f "Google Chrome"; sleep 3; fi
node "$H/do.mjs" "apri paint e disegna una casa" | tee "$W/3"; shot use-draw; ok "drawing" 'grep -q "TUNTI: Fatto" "$W/3"'
($T dive >"$W/dive" 2>&1 &); for i in $(seq 90); do ps -axww -o args= | grep "[w]indow-app/" | grep -qi "type=renderer" && break; sleep 2; done; pkill -f "Google Chrome"; sleep 12; cat "$W/dive"; shot use-dive; sleep 10; shot use-dive-2; tail -n 30 ~/.tunti/window/logs/*.log | cut -c1-400; tail -5 ~/.tunti/window/*.log 2>/dev/null; ps -axww -o pid,args | grep "[w]indow-app/" | cut -c1-260
[ "$OS" = darwin ] && osascript -e 'tell application "System Events" to get {name, position, size} of every window of (every process whose name contains "Tunti" or name contains "Electron" or name contains "Notification")' 2>&1 | cut -c1-500; ok "window and Tunti Dive" 'ps -axww -o args= | grep "[w]indow-app/" | grep -qi "type=renderer"'
grep -hE "WARN|ERROR" ~/.tunti/logs/*.log | tail -15 | sed 's/token=[0-9a-f]*/token=.../'
$T disinstalla | tail -3; sleep 2; ok "removed" '[ ! -e ~/.local/share/tunti/app ] && [ ! -e ~/.tunti/window-app ] && ! ps -axww -o args= | grep -q "[w]indow-app/"'
kill $P1 $P2; echo "RESULT $([ $BAD = 0 ] && echo OK || echo BAD)"; exit $BAD
