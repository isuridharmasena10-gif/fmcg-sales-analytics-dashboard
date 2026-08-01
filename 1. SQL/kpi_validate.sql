-- Total Net Sales
SELECT SUM(net_sales) AS total_net_sales FROM fact_sales;

-- Total Units Sold
SELECT SUM(units_sold) AS total_units_sold FROM fact_sales;

-- Total Gross Sales
SELECT SUM(gross_sales) AS total_gross_sales FROM fact_sales;

-- Stock-Out Rate (% of transactions where stock ran out)
SELECT 
    SUM(CAST(stock_out_flag AS INT)) * 100.0 / COUNT(*) AS stock_out_rate_pct
FROM fact_sales;

-- Average Lead Time
SELECT AVG(lead_time_days) AS avg_lead_time FROM fact_sales;

-- Sales by Category (top-level check)
SELECT p.category, SUM(f.net_sales) AS category_sales
FROM fact_sales f
JOIN dim_product p ON f.sku_id = p.sku_id
GROUP BY p.category
ORDER BY category_sales DESC;