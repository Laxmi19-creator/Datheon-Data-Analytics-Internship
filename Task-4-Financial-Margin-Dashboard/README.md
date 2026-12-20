# Task 4 — Corporate Financial & Margin Performance Dashboard

**Program:** Datheon Data Analytics Internship (`DT-2026-BJYYJ`)  
**Dataset:** Microsoft Financial Sample (`financial_sample.xlsx` — 700 transactions, Sep 2013 – Dec 2014)  
**Focus:** Income Statement Hierarchy (`Gross Sales → Discounts → Net Sales → COGS → Profit`), Margin & COGS Ratios, Regional/Product Cost-Center Variance, Discount Erosion, and Interactive What-If Scenario Forecasting.

---

## Executive Financial KPIs (Verified Actuals)

| Metric | Value | Notes |
|---|---|---|
| **Gross Sales** | `$127,931,598.50` | `1,125,806` total units across `700` transactions |
| **Total Discounts** | `$9,205,248.24` | **7.20%** effective discount rate |
| **Net Sales** | `$118,726,350.26` | Exact identity verified (`Gross − Discounts = Net Sales`, diff `0.00`) |
| **Total COGS** | `$101,832,648.00` | **85.77%** COGS Ratio |
| **Total Profit** | `$16,893,702.26` | **14.23%** Gross Profit Margin (`Gross Profit %`) |
| **Loss-Making Rows** | `58` (`8.29%`) | Total negative profit exposure: **`-$777,321.25`** |

> **Data Cleaning Note:** Fixed raw header typo `' Sales'` (leading space → `'Sales'` / `'Net Sales'`) and imputed **53 `NaN` values in `Discount Band`** with `"None"` after confirming `Discounts == $0.00` on all 53 rows.  
> **Budget Benchmark Disclosure:** Because `financial_sample.xlsx` contains no native budget target column, `data/star_schema/Budget_Targets.csv` provides a clearly labeled **Illustrative Synthetic Scenario Budget** (`$119.45M` Sales / `$18.18M` Profit) solely to demonstrate variance analysis visuals.

---

## Top Business Insights

1. **Enterprise Segment Margin Crisis:** `Enterprise` generates **`$19.61M`** in Net Sales (`16.5%` share) yet loses **`-$614,545.62` (`-3.13%` margin, `103.13%` COGS Ratio)** because its `$125` sale price vs `$120` COGS leaves only a `$5` unit spread (`4%`) — any discount above 4% turns the deal negative.
2. **Government Drives Profit; Channel Partners Drives Margin:** `Government` delivers **`$11.39M`** profit (**`67.4%` of total company profit**, `21.69%` margin). `Channel Partners` delivers the highest margin (**`73.13%`**) on lower volume (`$1.80M` Net Sales).
3. **Discounting Compresses Margin by 12.79 pp:** Margin collapses from **`21.86%`** (`None` band, `0%` discount) → **`17.87%`** (`Low`, `2.49%`) → **`14.39%`** (`Medium`, `7.19%`) → **`9.07%`** (`High`, `12.46%`).
4. **Germany & France Outperform USA on Margin:** `USA` leads Net Sales (`$25.03M`) but posts the **lowest country margin (`11.97%`)** due to the highest discount rate (`8.21%`). `Germany` leads margin (**`15.66%`**) with the lowest discount rate (`5.68%`).
5. **Product Line Scale vs Efficiency:** `Paseo` leads revenue (`$33.01M`, `$4.80M` profit, `14.53%` margin), `Amarilla` delivers the best product margin (**`15.86%`**), and `Velo` trails (**`12.64%`** margin, `7.95%` discount rate).

---

## Dashboard Previews

![Page 1 — Financial Overview](images/page1_financial_overview.png)
![Page 2 — Variance & Regional Analysis](images/page2_variance_regional_analysis.png)
![Page 3 — Product Cost Centers & Scenario Matrix](images/page3_product_scenario_matrix.png)

---

## Deliverables

| File | Description |
|---|---|
| [`reports/Corporate_Financial_Dashboard_Report.pdf`](reports/Corporate_Financial_Dashboard_Report.pdf) | 3-page landscape Executive Financial PDF report |
| [`reports/interactive_financial_dashboard.html`](reports/interactive_financial_dashboard.html) | Standalone interactive dashboard with **live What-If Forecasting Sliders** (Price %, Volume %, Discount Cut %, COGS Efficiency %) & Segment/Country/Year slicers |
| [`dax_and_powerquery/DAX_Measures.dax`](dax_and_powerquery/DAX_Measures.dax) | Complete DAX library (Income Statement, Ratios, Variance, Time Intelligence, Waterfall Bridge, What-If Parameters) |
| [`dax_and_powerquery/PowerQuery_M_Scripts.m`](dax_and_powerquery/PowerQuery_M_Scripts.m) | Power Query (M) ETL script handling `' Sales'` header trim & `"None"` Discount Band imputation |
| [`data/star_schema/`](data/star_schema/) | 5 clean Star Schema CSVs (`Fact_Financials`, `Dim_Segment`, `Dim_Product`, `Dim_Date`, `Budget_Targets`) |
| [`PowerBI_Setup_Guide.md`](PowerBI_Setup_Guide.md) | Mermaid ER diagram & step-by-step `.pbix` assembly instructions |
