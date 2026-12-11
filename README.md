# 臺北市連鎖咖啡店展店評估系統

聚焦臺北市**中山區、大安區、信義區**，整合連鎖咖啡品牌門市分布、人口年齡結構與大眾運輸站點資料，建立展店評估資料庫、RESTful API 與互動式視覺化分析系統。

## 專案目錄結構
- data/：清洗完成之 8 份標準化 CSV 資料集
- sql/schema.sql：MariaDB 資料庫建表語法（7 張實體表 + 1 個動態檢視表）
- etl/load_to_db.py：Python 批次資料匯入腳本
- requirements.txt：Python 專案相依套件清單

## 組員首次接手與環境建置步驟

1. **複製專案到本地**
   git clone https://github.com/sadhoward0418/taipei-coffee-store-evaluation.git
   cd taipei-coffee-store-evaluation

2. **建立並啟動 Python 虛擬環境**
   - Linux / macOS：
     python3 -m venv .venv && source .venv/bin/activate
   - Windows (PowerShell)：
     python -m venv .venv; .\.venv\Scripts\Activate.ps1

3. **安裝所需套件**
   pip install -r requirements.txt

4. **設定資料庫連線 (.env)**
   複製 .env.example 為 .env，並選擇以下其中一種連線模式：
   - **模式 A（直接連主資料庫，需在同網段）：** 將 Host 設為 192.168.1.101，帳號 coffee_user，密碼 1234。
   - **模式 B（在自己電腦建本地庫）：** 執行 sudo mariadb < sql/schema.sql 與 python etl/load_to_db.py 即可一鍵建立完整資料。

## 團隊協作與分支規範
- 請勿直接推送到 main 分支，開發新功能前請先建立個人功能分支：
  - 雲端備援與資料庫：feat/cloud-backup
  - 後端 FastAPI：feat/fastapi
  - 互動式 Dashboard：feat/dashboard
- 完成功能後請發起 Pull Request (PR) 合併至 main。
