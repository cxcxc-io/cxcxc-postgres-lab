# cxcxc-postgres-lab

雲育鏈「雲端必備技能 - 資料庫維運的主流路線-PostgreSQL」課程的練習環境。

這門課用 docker compose 把 PostgreSQL 開起來，從建表、權限、索引、備份還原，一路做到資料庫停掉會自動告警。

## 開始

1. 按右上角 **Use this template** → **Create a new repository**，建立你自己的 repo。
2. 在你的 repo 按 **Code** → **Codespaces** → **Create codespace on main**。
3. Codespace 開好後，跟著影片在最外層新增 `.env`，再把資料庫寫進 `compose.yaml`。

`compose.yaml` 一開始沒有任何服務，要先跟著影片加上 `cxcxc-db` 才能啟動。

## 資料夾

| 位置 | 內容 |
|---|---|
| `compose.yaml` | 服務設定，跟著影片一個一個加 |
| `seed/` | 產生 100 萬筆練習評論的 SQL |
| `bench/` | 壓測用的查詢與寫入 |
| `backup/` | 備份檔放這裡，內容不會進 Git |
| `prometheus/` | Prometheus 設定檔，監控那一段開始建立 |
| `solution/` | 完整版，卡住時對照用 |
| `solution/steps/` | 每一步要貼的設定檔，照動作編號排好，從這裡複製 |

練習評論由短句隨機組成，不是真實學員評論，來源欄一律標「練習資料」。

## 卡住時

`solution/` 裡是全部做完的樣子，可以打開對照自己哪裡不一樣。

想直接換成完整版（會蓋掉你自己的 `compose.yaml` 和 `.env`）：

```
cp solution/compose.yaml compose.yaml
cp solution/.env.example .env
cp solution/prometheus/*.yml prometheus/
docker compose up -d
```

評論表和資料庫帳號不在設定檔裡，還是要照影片建立；監控帳號還沒建立之前，告警會顯示資料庫連不上。

這裡的密碼都是練習用的，不要拿去正式環境。
