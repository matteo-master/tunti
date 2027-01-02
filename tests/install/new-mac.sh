#!/bin/bash
# a Mac as it comes out of the box: no command line tools, no Homebrew (only on a throw-away machine of GitHub)
[ "$GITHUB_ACTIONS" = true ] || exit 1
H="$(cd "$(dirname "$0")" && pwd)"; N="$(mktemp -d)"; curl -fsSL "https://nodejs.org/dist/v22.24.0/node-v22.24.0-darwin-$(uname -m | sed s/x86_64/x64/).tar.gz" | tar xz -C "$N" --strip-components 1; N="$N/bin/node"; W="$(mktemp -d)"; cp "$H"/*.mjs "$H/emote.svg" "$W"; cd "$W"; npm i --silent @resvg/resvg-wasm@2.6.2
cat >t.mjs <<'J'
import { appleToolsMissing, appleShim, openAppleWindow } from "./apple-tools.mjs"; import { spawnSync } from "node:child_process"; import fs from "node:fs";
console.log("missing:", appleToolsMissing(), "| python3 ->", appleShim("which python3 && python3 --version") || "works", "| pip3 ->", appleShim("pip3 install svgwrite") || "works", "| git ->", appleShim("git status") || "works");
const r = spawnSync("/usr/bin/python3", ["--version"], { timeout: 20000 }); console.log("python3 for real:", r.status, String(r.stdout) + String(r.stderr).slice(0, 300));
if (process.argv[2]) { try { openAppleWindow(); } catch (e) { console.log("asked:", e.message.slice(0, 90)); } }
const m = await import("@resvg/resvg-wasm"); await m.initWasm(fs.readFileSync("node_modules/@resvg/resvg-wasm/index_bg.wasm"));
for (const s of [112, 56, 28]) { const i = new m.Resvg(fs.readFileSync("emote.svg", "utf8"), { fitTo: { mode: "width", value: s } }).render(); console.log("png", i.width, i.height, i.asPng().length, "corner alpha", i.pixels[3]); }
J
echo "--- with the tools"; "$N" t.mjs
sudo mv /Library/Developer/CommandLineTools /Library/Developer/CLT-off 2>/dev/null; for x in /Applications/Xcode*.app; do sudo mv "$x" "$x.off"; done; sudo rm -f /var/db/xcode_select_link
sudo mv /opt/homebrew /opt/homebrew-off; [ -d /usr/local/bin ] && sudo mv /usr/local/bin /usr/local/bin-off; unset DEVELOPER_DIR; export PATH=/usr/bin:/bin:/usr/sbin:/sbin
echo "--- new Mac"; xcode-select -p; echo "exit $?"; "$N" t.mjs window; sleep 6; ps ax | grep -i "Install Command Line" | grep -v grep; screencapture -x "$H/../../new-mac.png"; true
