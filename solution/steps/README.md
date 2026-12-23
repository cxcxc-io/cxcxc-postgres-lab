# 每一步要貼的設定檔

檔名前面的數字是動作編號，和影片、講義一樣。

打開檔案後，按檔案內容右上角的複製圖示（滑鼠移上去會顯示 Copy raw file），不要用滑鼠拖選，不然容易漏掉第一行前面的空格。貼上時，游標先放在空白行的最前面。每行前面的空格要留著，不要刪。

| 動作 | 檔案 | 貼到哪裡 |
|---|---|---|
| 02 | [02-env.txt](02-env.txt) | 最外層的 `.env`（新增） |
| 03 | [03-compose.yaml](03-compose.yaml) | `compose.yaml`，整份換成這樣 |
| 05 | [05-pgadmin.yaml](05-pgadmin.yaml) | `compose.yaml`，貼在最下面 `volumes:` 的上方 |
| 36 | [36-db-restore.yaml](36-db-restore.yaml) | `compose.yaml`，貼在最下面 `volumes:` 的上方（演練完會刪掉） |
| 43 | [43-query-stats.yaml](43-query-stats.yaml) | `compose.yaml`，貼在 `cxcxc-db` 的 `image: postgres:18.7` 的下一行 |
| 48 | [48-env.txt](48-env.txt) | `.env`，在最後面加一行 |
| 48 | [48-exporter.yaml](48-exporter.yaml) | `compose.yaml`，貼在最下面 `volumes:` 的上方 |
| 50 | [50-prometheus.yml](50-prometheus.yml) | `prometheus/prometheus.yml`（新增） |
| 50 | [50-prometheus-service.yaml](50-prometheus-service.yaml) | `compose.yaml`，貼在最下面 `volumes:` 的上方 |
| 51 | [51-alert-rules.yml](51-alert-rules.yml) | `prometheus/alert-rules.yml`（新增） |
| 51 | [51-rule-files.yml](51-rule-files.yml) | `prometheus/prometheus.yml`，貼在 `evaluation_interval: 5s` 的下一行 |
