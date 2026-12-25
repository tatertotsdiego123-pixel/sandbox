#!/bin/bash
# Puts the flamyboy website together. The page and its pictures come packed in the site's settings (P1, P2, ...).
# If those are empty, a flamyboy.html in this folder is used.
mkdir -p site
all=""
for i in $(seq 1 "${PARTS:-0}"); do
  v="P$i"; part="${!v}"; echo "part $i: ${#part} characters"; all+="$part"
done
printf %s "$all" | base64 -d > pack.tgz 2>/dev/null
sum=$(sha256sum < pack.tgz | cut -d' ' -f1)
echo "pack: $(wc -c < pack.tgz) bytes $sum"
if [ "$sum" = "$SUM" ] && tar xzf pack.tgz -C site; then ls -l site; exit 0; fi
if [ -f flamyboy.html ]; then cp flamyboy.html site/index.html; echo "using flamyboy.html"; exit 0; fi
echo "nothing to show yet, using the waiting page"
echo '<!DOCTYPE html><meta charset="utf-8"><meta http-equiv="refresh" content="20"><title>flamyboy</title><body style="background:#06070b;color:#fcfcfc;font:16px system-ui;display:grid;place-items:center;height:100vh;margin:0">Almost ready. This page reloads by itself.' > site/index.html
exit 0
