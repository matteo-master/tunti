#!/bin/sh
# Puts beside the project what it needs: Node for iPhone and Tunti's published package (checked). Usage: prepara.sh <package address> <sha256>
set -e; cd "$(dirname "$0")/.."; rm -rf build; mkdir -p build/motore build/t
sum() { shasum -a 256 "$1" | cut -d' ' -f1; }
curl -fsSL -o build/n.zip https://github.com/nodejs-mobile/nodejs-mobile/releases/download/v18.20.4/nodejs-mobile-v18.20.4-ios.zip
[ "$(sum build/n.zip)" = "$(cat strumenti/node.sha256)" ] || { echo "Node: wrong file"; exit 1; }
curl -fsSL -o build/t.tgz "$1"; [ "$(sum build/t.tgz)" = "$2" ] || { echo "Tunti: wrong file"; exit 1; }
unzip -q build/n.zip -d build; tar -xzf build/t.tgz -C build/t; cp -R build/t/tunti/core build/t/tunti/VERSION build/motore/; cp app/avvio.cjs build/motore/
cd build/motore/core/src; mv hw.mjs hw-base.mjs; cp ../../../../app/hw-ios.mjs hw.mjs
