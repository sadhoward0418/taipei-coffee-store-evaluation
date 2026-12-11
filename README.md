# 臺北市連鎖咖啡店展店評估系統

聚焦臺北市中山區、大安區、信義區，整合連鎖咖啡品牌門市分布、人口年齡結構與大眾運輸站點資料，建立展店評估資料庫、RESTful API 與互動式視覺化分析系統。

## 專案目錄結構
- data/：清洗完成之 8 份標準化 CSV 資料集
- sql/schema.sql：MariaDB 資料庫建表語法（7 張實體表 + 1 個動態檢視表）
- etl/load_to_db.py：Python 批次資料匯入腳本

## 階段一：資料庫建置與匯入步驟
1. 建立資料庫與資料表：sudo mariadb < sql/schema.sql
2. 複製 .env.example 為 .env 並填入實際連線資訊。
3. 安裝套件並執行匯入：pip install pandas sqlalchemy pymysql python-dotenv && python etl/load_to_db.py
