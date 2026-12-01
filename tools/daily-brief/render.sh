#!/bin/bash
# 用法：bash render.sh <輸入.html> <輸出.pdf>
# 需與 logo.png 位於同一資料夾（template 以 logo.png 引用）
set -e
IN="$1"; OUT="$2"
CHROME=$(command -v google-chrome || command -v chromium || command -v chromium-browser || true)
if [ -z "$CHROME" ]; then
  pip install --break-system-packages -q playwright >/dev/null 2>&1 && python3 -m playwright install chromium >/dev/null 2>&1
  python3 - "$IN" "$OUT" <<'PY'
import sys,pathlib
from playwright.sync_api import sync_playwright
with sync_playwright() as p:
    b=p.chromium.launch(); pg=b.new_page()
    pg.goto(pathlib.Path(sys.argv[1]).resolve().as_uri()); pg.wait_for_load_state('networkidle')
    pg.pdf(path=sys.argv[2], format='A4', print_background=True, prefer_css_page_size=True); b.close()
PY
else
  "$CHROME" --headless=new --no-sandbox --disable-gpu --no-pdf-header-footer --print-to-pdf="$OUT" "$IN" 2>/dev/null
fi
test -s "$OUT" && echo "OK $OUT"
