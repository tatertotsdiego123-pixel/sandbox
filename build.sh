#!/bin/bash
# Puts the sandbox page together for the website.
# The page comes packed in the site's settings (P1, P2, ...); an index.html in this folder wins if there is one.
mkdir -p site
if [ -f index.html ]; then cp index.html site/index.html; exit; fi
all=""
for i in $(seq 1 "${PARTS:-0}"); do
  v="P$i"; part="${!v}"; echo "part $i: ${#part} characters"; all+="$part"
done
printf %s "$all" | base64 -d 2>/dev/null | gunzip > site/index.html 2>/dev/null
sum=$(sha256sum < site/index.html | cut -d' ' -f1)
echo "page: $(wc -c < site/index.html) bytes $sum"
if [ "$sum" != "$SUM" ]; then
  echo "page not complete, showing the waiting page"
  echo '<!DOCTYPE html><meta charset="utf-8"><meta http-equiv="refresh" content="20"><title>sandbox</title><body style="background:#06070b;color:#fcfcfc;font:16px system-ui;display:grid;place-items:center;height:100vh;margin:0">Almost ready. This page reloads by itself.' > site/index.html
fi
exit 0
