# Task 2 — Interactive Power BI Executive Sales & Profit Dashboard

**Datheon Data Analytics Internship**

## Overview
Transforms raw Superstore sales transactions into a clean **Star Schema BI data model**, complete with **Power Query (M) scripts**, **DAX measure library**, a **3-page high-resolution PDF executive dashboard report**, and a **standalone interactive HTML dashboard with live slicers**.

## Deliverables
| Deliverable | Path | Description |
|---|---|---|
| **Star Schema CSVs** | [`data/star_schema/`](data/star_schema/) | `Fact_Orders.csv` (9,993 rows), `Dim_Customer.csv` (793), `Dim_Product.csv` (1,894 w/ surrogate `Product Key`), `Dim_Date.csv` (1,461 continuous dates) |
| **DAX Measures** | [`dax_and_powerquery/DAX_Measures.dax`](dax_and_powerquery/DAX_Measures.dax) | Core KPIs, Time Intelligence (`YoY`, `PY`, `MoM`, `YTD`), Returns & Risk, Conditional Formatting |
| **Power Query (M)** | [`dax_and_powerquery/PowerQuery_M_Scripts.m`](dax_and_powerquery/PowerQuery_M_Scripts.m) | ETL loaders for Star Schema tables + bonus raw concatenated CSV parser |
| **Executive PDF Report** | [`reports/Superstore_Executive_Dashboard_Report.pdf`](reports/Superstore_Executive_Dashboard_Report.pdf) | High-resolution 3-page PDF dashboard report |
| **Interactive HTML Dashboard** | [`reports/interactive_executive_dashboard.html`](reports/interactive_executive_dashboard.html) | Browser-ready dashboard with dynamic `Year`, `Region`, `Segment`, and `Category` slicers |
| **Power BI Build Guide** | [`PowerBI_Setup_Guide.md`](PowerBI_Setup_Guide.md) | Step-by-step instructions to save the native `.pbix` file in Power BI Desktop |

## Dashboard Preview

### Page 1 — Executive Overview
![Page 1 Executive Overview](images/page1_executive_overview.png)

### Page 2 — Regional, Segment & Seasonality Performance
![Page 2 Regional and Segment Analysis](images/page2_regional_segment_analysis.png)

### Page 3 — Product Profitability Matrix & Discount Sensitivity
![Page 3 Product Profitability Matrix](images/page3_product_profitability_matrix.png)
