#!/bin/bash
# only the chat page, on a real Safari
export TUNTI_LANG=it; curl -fsSL "${TUNTI_SITE:-https://tunti.eu}/install?os=unix" | sh </dev/null 2>&1 | tail -3 &
until curl -s http://127.0.0.1:20300/api/health >/dev/null; do sleep 1; done; sleep 4
node "$(dirname "$0")/safari.mjs"
~/.local/bin/tunti apri; for i in 1 2 3; do sleep 8; screencapture -x "screen-$i.png"; done
kill %1
