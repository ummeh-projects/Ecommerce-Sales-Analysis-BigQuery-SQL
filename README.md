# E-Commerce Sales, Geographic & Revenue Trend Analysis (Google BigQuery SQL)

## Overview
This project presents an end-to-end business and management SQL analysis of Google BigQuery's public **`thelook_ecommerce`** dataset (`bigquery-public-data.thelook_ecommerce`). Designed to demonstrate practical data-driven decision-making for business informatics and analytics roles, the analysis evaluates product category profitability, geographic order and customer concentration, and 2023–2024 monthly revenue growth.

## Deliverables in This Repository
- **`queries.sql`** — Consolidated SQL scripts covering:
  1. Top 10 product categories by completed orders, revenue, and profit (`order_items` joined with `products`, filtered by `status = 'Complete'`).
  2. Top 10 countries by distinct orders and customer counts (`orders` joined with `users`).
  3. Monthly order volume and revenue trend from January 2023 through December 2024 (`FORMAT_TIMESTAMP('%Y-%m', created_at)`).
- **CSV Exports**
  - `Top_categories.csv` — Category-level order, revenue, and profit metrics.
  - `Orders_by_country.csv` — Top 10 markets by order volume and unique customer count.
  - `Monthly_revenue_trend.csv` — 24-month time series (2023-01 to 2024-12) of orders and revenue.
- **Visual Verification Screenshots**
  - `query1_results.png`, `query2_results.png`, `query3_results.png` — BigQuery Studio execution and result verification captures.

## Key Findings & Recommendations

### 1. Product Category Profitability (Query 1)
- **Revenue & Profit Leader:** **Outerwear & Coats** leads profitability with **$329,135.97** in revenue and **$182,855.14** in profit across **2,235** completed orders (~55.6% gross margin)[span_3](start_span)[span_3](end_span).
- **Volume vs. Margin Trade-off:** **Jeans** records higher order volume (**3,230** orders, **$317,143.38** revenue) but lower profit (**$147,457.18**) than Outerwear & Coats[span_4](start_span)[span_4](end_span).
- **Recommendation:** Prioritize inventory depth and paid acquisition around high-margin outerwear while using bundle offers or targeted promos on Jeans to lift average order value without eroding unit economics.

### 2. Geographic Market Concentration (Query 2)
- **Core Demand Hubs:** **China** ranks #1 with **42,674** orders (**27,113** customers), followed by the **United States** (**28,074** orders; **18,066** customers) and **Brasil** (**18,056** orders; **11,553** customers)[span_5](start_span)[span_5](end_span).
- **Secondary Growth Markets:** **South Korea** (**6,718** orders), **France** (**5,911** orders), and the **United Kingdom** (**5,843** orders) form a strong mid-tier international base[span_6](start_span)[span_6](end_span).
- **Recommendation:** Localize fulfillment SLAs, currency display, and campaign calendars for China, the US, and Brasil first; run lightweight retention experiments in South Korea and Western Europe before expanding ad spend.

### 3. Monthly Revenue & Order Trajectory (Query 3: 2023–2024)
- **Year-over-Year Expansion:** Monthly revenue climbed from **$20,145.63** (359 orders) in **2023-01** to **$41,641.96** (723 orders) in **2024-12**—more than doubling over the two-year window[span_7](start_span)[span_7](end_span).
- **Seasonality & Peaks:** Both years show strong Q4 momentum, peaking in **2023-11** (**$26,211.16**) and **2024-12** (**$41,641.96**), with mid-year lifts in **2024-07** (**$34,617.14**) and **2024-09** (**$37,072.36**)[span_8](start_span)[span_8](end_span).
- **Recommendation:** Lock in supplier capacity and promotional calendars 6–8 weeks ahead of Q3/Q4 peaks (July, September, November–December), and use softer early-year months (e.g., February/May) for clearance and loyalty reactivation[span_9](start_span)[span_9](end_span).

## Methodology & Data Notes
- Revenue and profit figures in the category query reflect completed `order_items` records (`status = 'Complete'`)[span_10](start_span)[span_10](end_span).
- Country rankings reflect distinct order and customer counts across joined `orders` and `users` records[span_11](start_span)[span_11](end_span).
- CSV files are formatted as lightweight exports suitable for direct BI/Excel/Python ingestion.

## Tools Used
- **Google BigQuery** (SQL querying, joins, aggregations, timestamp formatting, public dataset exploration)[span_12](start_span)[span_12](end_span)[span_13](start_span)[span_13](end_span)[span_14](start_span)[span_14](end_span)
- **GitHub** (versioned portfolio hosting, documentation, and deliverable organization)[span_15](start_span)[span_15](end_span)[span_16](start_span)[span_16](end_span)[span_17](start_span)[span_17](end_span)
- **VS Code / Notepad** (local inspection of CSV exports and SQL scripts)[span_18](start_span)[span_18](end_span)[span_19](start_span)[span_19](end_span)
-
