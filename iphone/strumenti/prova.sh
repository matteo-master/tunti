#!/bin/sh
# Opens the app in a virtual iPhone and checks that Tunti runs inside it. Leaves pictures in build/prova
set -e; cd "$(dirname "$0")/.."; app=$1; mkdir -p build/prova; id=eu.tunti.app
d=$(xcrun simctl list devices available | grep -E "iPhone [0-9]+" | tail -1 | grep -oE '[0-9A-F-]{36}'); xcrun simctl boot "$d" || true; xcrun simctl bootstatus "$d" >/dev/null
xcrun simctl install "$d" "$app"; xcrun simctl launch "$d" $id -AppleLanguages "(it)"; c=$(xcrun simctl get_app_container "$d" $id data)
for i in $(seq 60); do k=$(plutil -extract token raw "$c/Library/Preferences/$id.plist" 2>/dev/null || true); [ -n "$k" ] && curl -fs -m 3 -H "cookie: tunti_web=$k" http://127.0.0.1:20300/api/health && break; sleep 1; done; echo " after $i s"
get() { curl -s -m 30 -H "cookie: tunti_web=$k" "$@"; echo; }
get http://127.0.0.1:20300/api/device/hardware; get http://127.0.0.1:20300/api/device/license; get -X POST -H 'content-type: application/json' -d '{}' http://127.0.0.1:20300/api/device/account/link | cut -c1-11
sleep 8; xcrun simctl io "$d" screenshot build/prova/1.png; cat "$c/tmp/prova.json" || true; echo; ps aux | grep "Tunti.app/Tunti" | grep -v grep | awk '{print "memory MB", $6/1024}'
xcrun simctl terminate "$d" $id; xcrun simctl launch "$d" $id -AppleLanguages "(it)"; sleep 12; xcrun simctl io "$d" screenshot build/prova/2.png
get -X POST -H 'content-type: application/json' -d '{"url":"https://tunti.eu"}' http://127.0.0.1:20300/api/device/open; sleep 8; xcrun simctl io "$d" screenshot build/prova/3.png
echo "--- log"; tail -40 "$c/Library/Application Support/Tunti/motore.log"
