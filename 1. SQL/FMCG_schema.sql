USE FMCG_Analytics;

INSERT INTO dim_date (date_key, year, month, day, weekofyear, weekday, is_weekend, is_holiday)
SELECT date_key, year, month, day, weekofyear, weekday, is_weekend, is_holiday
FROM stg_dim_date;

SELECT COUNT(*) FROM dim_date;


USE FMCG_Analytics;
INSERT INTO dim_store (store_id, country, city, channel, latitude, longitude)
SELECT store_id, country, city, channel, latitude, longitude
FROM stg_dim_store;

SELECT COUNT(*) FROM dim_store;

INSERT INTO dim_product (sku_id, sku_name, category, subcategory, brand)
SELECT sku_id, sku_name, category, subcategory, brand
FROM stg_dim_product;

INSERT INTO dim_supplier (supplier_id)
SELECT supplier_id
FROM stg_dim_supplier

SELECT COUNT(*) FROM dim_supplier;

INSERT INTO fact_sales (date_key, store_id, sku_id, supplier_id, units_sold, list_price,
    discount_pct, promo_flag, gross_sales, net_sales, stock_on_hand,
    stock_out_flag, lead_time_days, purchase_cost, margin_pct, temperature, rain_mm)
SELECT date_key, store_id, sku_id, supplier_id, units_sold, list_price,
    discount_pct, promo_flag, gross_sales, net_sales, stock_on_hand,
    stock_out_flag, lead_time_days, purchase_cost, margin_pct, temperature, rain_mm
FROM stg_fact_sales;


SELECT 
    SUM(CASE WHEN list_price IS NULL THEN 1 ELSE 0 END) AS null_list_price,
    SUM(CASE WHEN units_sold IS NULL THEN 1 ELSE 0 END) AS null_units_sold,
    SUM(CASE WHEN net_sales IS NULL THEN 1 ELSE 0 END) AS null_net_sales
FROM fact_sales;

DROP TABLE stg_dim_date, stg_dim_store, stg_dim_product, stg_dim_supplier, stg_fact_sales;


SELECT TOP 10 f.date_key, p.brand, p.category, s.city, f.units_sold, f.net_sales
FROM fact_sales f
JOIN dim_product p ON f.sku_id = p.sku_id
JOIN dim_store s ON f.store_id = s.store_id;