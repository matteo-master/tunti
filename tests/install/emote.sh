#!/bin/bash
# what a person does on a Mac out of the box: the command of tunti.eu, the account, the chat, an emote. Throw-away machine only.
[ "$GITHUB_ACTIONS" = true ] || exit 1
H="$(cd "$(dirname "$0")" && pwd)"; OUT="$(cd "$H/../.." && pwd)"; W="$(mktemp -d)"; D="$(mktemp -d)"; curl -fsSL "https://nodejs.org/dist/v22.24.0/node-v22.24.0-darwin-$(uname -m | sed s/x86_64/x64/).tar.gz" | tar xz -C "$D" --strip-components 1; N="$D/bin/node"
sudo mv /Library/Developer/CommandLineTools /Library/Developer/CLT-off 2>/dev/null; for x in /Applications/Xcode*.app; do sudo mv "$x" "$x.off"; done; sudo rm -f /var/db/xcode_select_link
sudo mv /opt/homebrew /opt/homebrew-off; [ -d /usr/local/bin ] && sudo mv /usr/local/bin /usr/local/bin-off; unset DEVELOPER_DIR; export PATH=/usr/bin:/bin:/usr/sbin:/sbin
xcode-select -p; export TUNTI_SITE=http://127.0.0.1:9100 TUNTI_LANG=it TUNTI_ROOT=1 LIVE=1
"$N" "$H/mock-supabase.mjs" 9101 http://127.0.0.1:9100 "$W/account-config.json" & P1=$!; sleep 1
"$N" "$H/site.mjs" "$W" "os=darwin&arch=$(uname -m)&ram=8000&libc=glibc&old=0" >"$W/site.log" & P2=$!; until grep -q ready "$W/site.log"; do sleep 1; done
script -q /dev/null sh -c "curl -fsSL $TUNTI_SITE/install | sh" </dev/null; ~/.local/bin/tunti stato | head -3
"$N" "$H/ask.mjs" "vorrei un emote in stile minimal, artistico, con colori tenui tendenti al pastello con le dimensioni standard di twitch, vorrei un simbolo che trasmette good vibes, riprendendo lo stile di una cima di erba"
screencapture -x "$OUT/chat-1.png"; "$N" "$H/ask.mjs" "con python calcola quanti giorni mancano al 25 dicembre 2027"
pkill -x Preview; osascript -e 'tell application "Safari" to activate' & sleep 12; screencapture -x "$OUT/chat-2.png"
sudo safaridriver --enable; safaridriver -p 4599 & sleep 2; "$N" "$H/page.mjs" "$OUT/chat-3.png"; ps ax | grep "Install Command Line" | grep -v grep && echo "APPLE WINDOW OPEN"
find ~/Tunti ~/Desktop \( -name "*.png" -o -name "*.svg" \) | while read -r f; do ls -l "$f"; cp "$f" "$OUT/emote--$(basename "$f")"; done
kill $P1 $P2; pkill safaridriver
