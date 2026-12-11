CREATE DATABASE IF NOT EXISTS coffee_eval_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE coffee_eval_db;

-- 1. 行政區主表
CREATE TABLE IF NOT EXISTS district_master (
    district VARCHAR(10) PRIMARY KEY,
    district_code VARCHAR(16) UNIQUE NOT NULL,
    total_pop_114 INT NOT NULL,
    age_20_39_114 INT NOT NULL,
    age_20_39_pct_114 DECIMAL(5, 2) NOT NULL,
    age_40_59_114 INT NOT NULL,
    age_60_plus_114 INT NOT NULL,
    households_11510 INT NOT NULL,
    total_pop_11510 INT NOT NULL,
    male_pop_11510 INT NOT NULL,
    female_pop_11510 INT NOT NULL,
    avg_household_size_11510 DECIMAL(4, 2) NOT NULL,
    mrt_line_stops INT NOT NULL,
    mrt_unique_stations INT NOT NULL,
    bus_stops INT NOT NULL,
    bus_unique_names INT NOT NULL,
    osm_85c INT NOT NULL,
    osm_cama INT NOT NULL,
    osm_ikari INT NOT NULL,
    osm_starbucks INT NOT NULL,
    osm_louisa INT NOT NULL,
    osm_coffee_total INT NOT NULL,
    registry_active_total INT NOT NULL,
    registry_active_unique_addr INT NOT NULL,
    pop_per_coffee_store DECIMAL(10, 2) NOT NULL,
    target_age_per_coffee_store DECIMAL(10, 2) NOT NULL
) ENGINE=InnoDB;

-- 2. 捷運站點表
CREATE TABLE IF NOT EXISTS mrt_stations (
    station_id VARCHAR(16) PRIMARY KEY,
    station_name VARCHAR(50) NOT NULL,
    address VARCHAR(200) NOT NULL,
    lat DECIMAL(9, 6) NOT NULL,
    lon DECIMAL(9, 6) NOT NULL,
    district VARCHAR(10) NOT NULL,
    line_code VARCHAR(10) NOT NULL,
    is_transfer_station BOOLEAN NOT NULL,
    INDEX idx_mrt_district (district),
    CONSTRAINT fk_mrt_district FOREIGN KEY (district) REFERENCES district_master(district)
) ENGINE=InnoDB;

-- 3. 公車站點表
CREATE TABLE IF NOT EXISTS bus_stations (
    stop_id INT PRIMARY KEY,
    stop_name VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL,
    lat DECIMAL(9, 6) NOT NULL,
    lon DECIMAL(9, 6) NOT NULL,
    district VARCHAR(10) NOT NULL,
    INDEX idx_bus_district (district),
    CONSTRAINT fk_bus_district FOREIGN KEY (district) REFERENCES district_master(district)
) ENGINE=InnoDB;

-- 4. 歷年人口年齡結構表（110-114年）
CREATE TABLE IF NOT EXISTS population_age_yearly (
    roc_year INT NOT NULL,
    ad_year INT NOT NULL,
    district_code VARCHAR(16) NOT NULL,
    district VARCHAR(10) NOT NULL,
    total_pop INT NOT NULL,
    male_pop INT NOT NULL,
    female_pop INT NOT NULL,
    age_0_19 INT NOT NULL,
    age_20_39 INT NOT NULL,
    age_40_59 INT NOT NULL,
    age_60_plus INT NOT NULL,
    age_20_39_pct DECIMAL(5, 2) NOT NULL,
    age_40_59_pct DECIMAL(5, 2) NOT NULL,
    age_60_plus_pct DECIMAL(5, 2) NOT NULL,
    PRIMARY KEY (roc_year, district),
    CONSTRAINT fk_pop_age_district FOREIGN KEY (district) REFERENCES district_master(district)
) ENGINE=InnoDB;

-- 5. 最新月份人口戶口表（115年10月）
CREATE TABLE IF NOT EXISTS population_monthly (
    stat_ym INT NOT NULL,
    district VARCHAR(10) NOT NULL,
    households INT NOT NULL,
    total_pop INT NOT NULL,
    male_pop INT NOT NULL,
    female_pop INT NOT NULL,
    avg_household_size DECIMAL(4, 2) NOT NULL,
    sex_ratio DECIMAL(5, 2) NOT NULL,
    PRIMARY KEY (stat_ym, district),
    CONSTRAINT fk_pop_monthly_district FOREIGN KEY (district) REFERENCES district_master(district)
) ENGINE=InnoDB;

-- 6. 咖啡品牌商工登記門市表
CREATE TABLE IF NOT EXISTS store_registry (
    branch_no VARCHAR(16) PRIMARY KEY,
    brand VARCHAR(30) NOT NULL,
    head_office_no VARCHAR(16) NOT NULL,
    branch_name VARCHAR(100) NOT NULL,
    address_raw VARCHAR(255) NOT NULL,
    status_desc VARCHAR(30) NOT NULL,
    is_active BOOLEAN NOT NULL,
    est_date DATE NULL,
    source VARCHAR(50) NOT NULL,
    address_clean VARCHAR(255) NOT NULL,
    district VARCHAR(10) NOT NULL,
    is_same_address_multi_branch BOOLEAN NOT NULL,
    INDEX idx_store_district_brand (district, brand),
    INDEX idx_store_active (is_active),
    CONSTRAINT fk_store_district FOREIGN KEY (district) REFERENCES district_master(district)
) ENGINE=InnoDB;

-- 7. 品牌門市覆蓋率對照表
CREATE TABLE IF NOT EXISTS store_brand_comparison (
    brand VARCHAR(30) PRIMARY KEY,
    registry_active_count INT NOT NULL,
    osm_store_count INT NOT NULL,
    count_diff INT NOT NULL,
    verification_status VARCHAR(50) NOT NULL,
    registry_coverage_pct DECIMAL(5, 2) NOT NULL
) ENGINE=InnoDB;

-- 8. View：營業中門市
CREATE OR REPLACE VIEW v_store_registry_active AS
SELECT *
FROM store_registry
WHERE is_active = TRUE;
