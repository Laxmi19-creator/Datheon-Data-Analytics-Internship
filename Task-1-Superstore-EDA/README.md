# Task 1 — Exploratory Data Analysis (EDA) on Superstore Retail Sales

**Datheon Data Analytics Internship**

## Overview
Comprehensive data wrangling, missing-value profiling, commercial sales distribution analysis, seasonality modeling, discount sensitivity testing, and executive storytelling on the **Superstore Retail Sales** dataset (`2015–2018`).

## Deliverables
- **[`Superstore_EDA.ipynb`](Superstore_EDA.ipynb)** — Fully executed Jupyter Notebook with clean code, cell-by-cell Markdown interpretation, statistical tests (`Pearson r`, `Spearman ρ`, `Welch t-test`), and **6 executive takeaways**.
- **[`data/`](data/)** — Raw concatenated Datheon CSV (`superstore_sales_raw.csv`) plus cleaned `superstore_sales_cleaned.csv`.
- **[`outputs/figures/`](outputs/figures/)** — 5 publication-grade PNG charts:
  1. `01_purchase_volume_overview.png` — Orders per customer, Ship Mode share, Top 10 accounts
  2. `02_monthly_sales_seasonality.png` — Monthly velocity (2015–2018) & overlaid seasonality
  3. `03_category_region_segment_performance.png` — Category, Sub-Category, Region & Segment breakdown
  4. `04_discount_vs_profit_sensitivity.png` — Discount-vs-Profit scatter & profitability cliff
  5. `05_executive_summary_dashboard.png` — State profit hotspots & discount-margin bubble plot

## Key Metrics (Clean Dataset)
| Metric | Value |
|---|---|
| Raw CSV Lines | `10,801` (Orders + People + Returns concatenated) |
| Clean Order Lines | `9,993` (`1` duplicate dropped, `11` VT postal codes imputed) |
| Unique Orders | `5,009` (`296` returned → `5.91%` return rate) |
| Total Sales | `$2,296,919.49` |
| Total Profit | `$286,409.08` (`12.47%` margin) |
| Loss-Making Lines | `1,870` (`18.71%`, destroying `-$156,119.23`) |
| Q4 Sales Share | `38.23%` (`Nov + Dec` alone = `29.51%`) |

## Key Visualizations
![Monthly Sales Seasonality](outputs/figures/02_monthly_sales_seasonality.png)
![Discount Sensitivity](outputs/figures/04_discount_vs_profit_sensitivity.png)

## How to Run
```bash
pip install -r ../requirements.txt
jupyter notebook Superstore_EDA.ipynb
```
