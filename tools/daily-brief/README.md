# 每日速報產生工具

- `template-tw.html`、`template-en.html`：速報版型（含上中下三處浮水印），每天沿用版型、替換內容。
- `render.sh`：把 HTML 轉成 A4 PDF。執行前把網站根目錄的 `logo.png` 複製到 HTML 同一資料夾。
- 輸出：`insights/YYYY-MM-DD-tw.pdf`、`insights/YYYY-MM-DD-en.pdf`，並在 `insights.json` 最前面新增一筆。
