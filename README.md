# YUDY Holding Limited website

- `index.html` 首頁（英／繁中切換）
- `insights.html` 每日資訊：日期清單，點開為當日速報 PDF
- `insights/YYYY-MM-DD-tw.pdf`、`insights/YYYY-MM-DD-en.pdf`：中文、英文速報
- `insights.json`：清單資料，每日新增一筆（最新放最前面）：
  `{"date":"YYYY-MM-DD","tw":{"label":"…","headline":"…","pdf":"insights/YYYY-MM-DD-tw.pdf"},"en":{"label":"…","headline":"…","pdf":"insights/YYYY-MM-DD-en.pdf"}}`
