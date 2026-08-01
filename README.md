# FMCG Sales & Demand Analytics Dashboard

An end-to-end data analytics project covering the full pipeline: Python data validation, SQL Server data warehousing (star schema), and an interactive Power BI dashboard — built on a 1.1M+ row multi-country FMCG sales dataset.

## Project Overview

This project simulates a real-world FMCG (Fast-Moving Consumer Goods) analytics workflow: taking raw transactional sales data, structuring it properly in a relational database, and building a decision-ready business intelligence dashboard for sales, product, distribution, and promotion analysis.

**Dataset:** [FMCG Multi-Country Sales Dataset](https://www.kaggle.com/datasets/robertocarlost/fmcg-multi-country-sales-dataset) (Kaggle)
- 1.1M+ transactions | 3 years (2021–2023)
- 7 countries, 13 stores, 102 SKUs, 60 suppliers, 5 product categories

## Tech Stack

| Layer | Tools |
|---|---|
| Data Processing | Python (Pandas) — Google Colab |
| Data Warehouse | SQL Server (Star Schema) |
| Visualization | Power BI (DAX, Power Query) |

## Data Pipeline

1. **Extract & Validate (Python):** Loaded raw CSV, checked for nulls and duplicates, profiled key dimensions (SKU count, store count, date range).
2. **Transform (Python):** Split flat data into fact and dimension tables (date, store, product, supplier).
3. **Load (SQL Server):** Created a star schema with proper primary/foreign key constraints and indexes. Used a staging-table pattern (`stg_*` tables) to safely validate data before inserting into production tables.
4. **Model (Power BI):** Connected to SQL Server in Import mode; relationships auto-detected from database-level foreign keys.
5. **Analyze (DAX):** Built and validated 15+ measures against equivalent SQL aggregate queries to confirm model accuracy before dashboard design.

## Star Schema

```
                dim_date
                    |
dim_store -- fact_sales -- dim_product
                    |
              dim_supplier
```

**Fact table:** `fact_sales` — units sold, pricing, discounts, promotions, stock levels, costs, margin, weather context
**Dimensions:** `dim_date`, `dim_store`, `dim_product`, `dim_supplier`

## Dashboard Pages

**1. Executive Summary**
KPI cards (Net Sales, Units Sold, Margin, Stock-Out Rate), YoY growth indicators, monthly sales trend, category breakdown, interactive slicers.

**2. Product & Category Performance**
Category sales ranking, Top 10 SKUs, sales-vs-margin quadrant analysis (flags high-volume, low-margin risk categories), underperforming SKU count, category detail table.

**3. Region & Distribution Performance**
Store location map, sales by country, sales by channel, store-level detail table with stock-out and lead-time risk indicators.

**4. Promotion & Discount Analysis**
Discount band analysis — units sold and margin impact across discount tiers, discount-vs-sales relationship.

## Key Insights

- **Snacks** is the top-selling category ($130M+) but has the **lowest average margin** among all categories — a volume-vs-profitability trade-off worth flagging to category management.
- Overall stock-out rate sits around **3%**, indicating generally healthy inventory availability.
- Supplier lead times are fairly consistent (~6.5 days average) across all stores, suggesting delivery performance isn't a major differentiator in this dataset.

## Repository Structure

```
├── sql/
│   └── create_schema.sql       # Star schema DDL (tables, keys, indexes)
├── python/
│   └── etl_notebook.ipynb      # Data validation, cleaning, dimension/fact table generation
├── powerbi/
│   └── fmcg_dashboard.pbix     # Power BI dashboard file
└── README.md
```

## How to Reproduce

1. Download the dataset from Kaggle (link above)
2. Run the Python notebook to generate cleaned CSVs for each table
3. Run `sql/create_schema.sql` in SQL Server Management Studio to create the database
4. Import the CSVs into SQL Server (staging tables → production tables)
5. Open `fmcg_dashboard.pbix` in Power BI Desktop, update the data source connection to your local SQL Server instance, and refresh

## Author

**Isuri Dharmasena**
Data Analyst | Power BI | SQL | Python
[LinkedIn](https://www.linkedin.com/in/isuri-dharmasena-7137791ba/) | [GitHub](https://github.com/isuridharmasena10-gif)
