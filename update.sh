#!/bin/sh
# 최신 프로토타입(prototype/index.html)을 복사하고 PWA 태그를 넣어 pages/index.html을 만든다.
set -e
cd "$(dirname "$0")"
python3 - ../prototype/index.html index.html <<'PY'
import sys
src, dst = sys.argv[1], sys.argv[2]
h = open(src, encoding="utf-8").read()
head = ('<link rel="manifest" href="manifest.webmanifest">\n'
        '<meta name="theme-color" content="#0b1630">\n'
        '<meta name="mobile-web-app-capable" content="yes">\n'
        '<meta name="apple-mobile-web-app-capable" content="yes">\n'
        '<meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">\n'
        '<link rel="apple-touch-icon" href="icon-192.png">\n')
import datetime
kst = datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=9)))
ver = kst.strftime("v%Y.%m.%d %H:%M KST")
label = ('<div id="buildVer" style="position:fixed;left:50%;transform:translateX(-50%);'
         'bottom:calc(4px + env(safe-area-inset-bottom));z-index:99999;font:11px/1.2 system-ui,sans-serif;'
         'color:#fff;opacity:.55;text-shadow:0 0 3px #000;pointer-events:none;white-space:nowrap">' + ver + '</div>\n')
sw = label + "<script>if('serviceWorker' in navigator)addEventListener('load',()=>navigator.serviceWorker.register('sw.js'));</script>\n"
h = h.replace('<title>다같이 돌자 지구 프로토타입</title>', '<title>다같이 돌자 지구</title>', 1)
assert '</head>' in h and '</body>' in h
h = h.replace('</head>', head + '</head>', 1)
i = h.rfind('</body>'); h = h[:i] + sw + h[i:]
open(dst, "w", encoding="utf-8").write(h)
print("version:", ver)
PY
echo "pages/index.html updated"
