#!/bin/sh
# Builds work/itch-io/bee-rush-itch.zip: the production game in a compact
# layout for the itch.io frame, without portal files. Leaves dist/ alone.
set -eu
cd "$(dirname "$0")/.."
out=work/itch-io
rm -rf "$out/game" "$out/bee-rush-itch.zip"
mkdir -p "$out"
./node_modules/.bin/vite build --outDir "$out/game" --emptyOutDir --logLevel warn
rm -f "$out/game/game.json" "$out/game/cover.webp"
node -e '
  const fs = require("fs");
  const file = process.argv[1];
  const html = fs.readFileSync(file, "utf8");
  const css = fs.readFileSync("scripts/itch-compact.css", "utf8");
  if (html.split("</head>").length !== 2) throw new Error("Unexpected index.html");
  if (html.split("</body>").length !== 2) throw new Error("Unexpected index.html");
  // The player has just pressed "Run game", so browsers usually allow music at once.
  // If not, the first key or touch starts it, as before.
  const music = `<script>addEventListener("load", () => window.__AUDIO__?.init())</script>`;
  fs.writeFileSync(
    file,
    html
      .replace("</head>", () => `<style>\n${css}</style>\n</head>`)
      .replace("</body>", () => `${music}\n</body>`),
  );
' "$out/game/index.html"
{ echo "Bee Rush uses Phaser 3.90.0 (https://github.com/phaserjs/phaser):"; echo; cat node_modules/phaser/LICENSE.md; } > "$out/game/LICENSES.txt"
(cd "$out/game" && zip -qrXD ../bee-rush-itch.zip . -x '.*')
unzip -l "$out/bee-rush-itch.zip"
