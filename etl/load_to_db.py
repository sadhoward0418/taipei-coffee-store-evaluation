import os
from pathlib import Path
import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine, text

load_dotenv()
DB_URL = os.getenv("PRIMARY_DB_URL")
DATA_DIR = Path("data")

engine = create_engine(DB_URL)

def main():
    with engine.begin() as conn:
        conn.execute(text("SET FOREIGN_KEY_CHECKS = 0;"))
        for tbl in [
            "mrt_stations",
            "bus_stations",
            "population_age_yearly",
            "population_monthly",
            "store_registry",
            "store_brand_comparison",
            "district_master",
        ]:
            conn.execute(text(f"TRUNCATE TABLE {tbl};"))
        conn.execute(text("SET FOREIGN_KEY_CHECKS = 1;"))

    df_master = pd.read_csv(DATA_DIR / "clean_district_master.csv", encoding="utf-8-sig")
    df_master["district_code"] = df_master["district_code"].astype(str)
    df_master.to_sql("district_master", engine, if_exists="append", index=False)
    print(f"[OK] district_master: {len(df_master)} rows")

    df_mrt = pd.read_csv(DATA_DIR / "clean_mrt_stations.csv", encoding="utf-8-sig")
    df_mrt.to_sql("mrt_stations", engine, if_exists="append", index=False)
    print(f"[OK] mrt_stations: {len(df_mrt)} rows")

    df_bus = pd.read_csv(DATA_DIR / "clean_bus_stations.csv", encoding="utf-8-sig")
    df_bus.to_sql("bus_stations", engine, if_exists="append", index=False)
    print(f"[OK] bus_stations: {len(df_bus)} rows")

    df_pop_age = pd.read_csv(DATA_DIR / "clean_population_age_110_114.csv", encoding="utf-8-sig")
    df_pop_age["district_code"] = df_pop_age["district_code"].astype(str)
    df_pop_age.to_sql("population_age_yearly", engine, if_exists="append", index=False)
    print(f"[OK] population_age_yearly: {len(df_pop_age)} rows")

    df_pop_11510 = pd.read_csv(DATA_DIR / "clean_population_11510.csv", encoding="utf-8-sig")
    df_pop_11510.to_sql("population_monthly", engine, if_exists="append", index=False)
    print(f"[OK] population_monthly: {len(df_pop_11510)} rows")

    df_reg = pd.read_csv(DATA_DIR / "clean_registry_taipei3.csv", encoding="utf-8-sig")
    df_reg["head_office_no"] = df_reg["head_office_no"].astype(str).str.zfill(8)
    df_reg["branch_no"] = df_reg["branch_no"].astype(str).str.zfill(8)
    df_reg["est_date"] = pd.to_datetime(df_reg["est_date"], errors="coerce").dt.date
    df_reg.to_sql("store_registry", engine, if_exists="append", index=False)
    print(f"[OK] store_registry: {len(df_reg)} rows")

    df_comp = pd.read_csv(DATA_DIR / "clean_store_comparison.csv", encoding="utf-8-sig")
    df_comp.to_sql("store_brand_comparison", engine, if_exists="append", index=False)
    print(f"[OK] store_brand_comparison: {len(df_comp)} rows")

    print("\n全部匯入完成！")

if __name__ == "__main__":
    main()
