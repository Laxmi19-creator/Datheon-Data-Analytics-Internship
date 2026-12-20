# Power BI Desktop Setup Guide — Task 4 (Corporate Financial & Margin Dashboard)

This guide lets you assemble the native `.pbix` file in **Power BI Desktop** in ~10 minutes using the pre-cleaned Star Schema CSVs, Power Query scripts, and DAX measures in this folder.

> **Important Note on `.pbix`:** Because `.pbix` is a proprietary Microsoft binary container, this repository ships the complete reproducible data model (`data/star_schema/`), Power Query M script (`dax_and_powerquery/PowerQuery_M_Scripts.m`), full DAX measure library (`dax_and_powerquery/DAX_Measures.dax`), interactive What-If HTML dashboard (`reports/interactive_financial_dashboard.html`), and 3-page PDF report (`reports/Corporate_Financial_Dashboard_Report.pdf`).

---

## 1. Star Schema Data Model

```mermaid
erDiagram
    Dim_Date ||--o{ Fact_Financials : "DateKey (1:*)"
    Dim_Segment ||--o{ Fact_Financials : "SegmentKey (1:*)"
    Dim_Product ||--o{ Fact_Financials : "ProductKey (1:*)"
    Dim_Date ||--o{ Budget_Targets : "DateKey (1:*)"
    Dim_Segment ||--o{ Budget_Targets : "SegmentKey (1:*)"

    Fact_Financials {
        int TransactionID PK
        int DateKey FK
        int SegmentKey FK
        int ProductKey FK
        string Discount_Band
        float Units_Sold
        float Manufacturing_Price
        float Sale_Price
        float Gross_Sales
        float Discounts
        float Net_Sales
        float COGS
        float Profit
    }
    Dim_Segment {
        int SegmentKey PK
        string Segment
        string Country
        string Region
    }
    Dim_Product {
        int ProductKey PK
        string Product
        float Manufacturing_Price
        float AvgSalePrice
        string CostTier
    }
    Dim_Date {
        int DateKey PK
        date Date
        int Year
        string Quarter
        string YearQuarter
        string YearMonth
    }
    Budget_Targets {
        int DateKey FK
        int SegmentKey FK
        float BudgetNetSales
        float BudgetProfit
        float TargetMarginPct
        string BenchmarkType
    }
```

> **Benchmark Transparency:** `financial_sample.xlsx` does **not** include a budget target column. `Budget_Targets.csv` provides a clearly labeled **Illustrative Synthetic Scenario Budget** to demonstrate variance analysis visuals (`[Sales Variance $]`, `[Profit Variance $]`, `[Margin Variance bps]`).

---

## 2. Step-by-Step Build in Power BI Desktop

1. **Load Tables:** `Get Data -> Text/CSV` and import all 5 files from `data/star_schema/`:
   - `Fact_Financials.csv`
   - `Dim_Segment.csv`
   - `Dim_Product.csv`
   - `Dim_Date.csv`
   - `Budget_Targets.csv`
   *(Alternatively, paste `PowerQuery_M_Scripts.m` into the Advanced Editor to connect directly to `financial_sample.xlsx`, which automatically trims the raw `' Sales'` header and replaces the 53 null `Discount Band` entries with `"None"`.)*

2. **Configure Relationships (`Model View`):**
   - `Dim_Date[DateKey]` (1) → (*) `Fact_Financials[DateKey]` (Single direction)
   - `Dim_Segment[SegmentKey]` (1) → (*) `Fact_Financials[SegmentKey]` (Single direction)
   - `Dim_Product[ProductKey]` (1) → (*) `Fact_Financials[ProductKey]` (Single direction)
   - `Dim_Date[DateKey]` (1) → (*) `Budget_Targets[DateKey]` (Single direction)
   - `Dim_Segment[SegmentKey]` (1) → (*) `Budget_Targets[SegmentKey]` (Single direction)
   - Right-click `Dim_Date` → **Mark as date table** → select `Date`.

3. **Add What-If Forecasting Parameters (`Modeling -> New parameter -> Numeric range`):**
   | Parameter Name | Min | Max | Increment | Default |
   |---|---|---|---|---|
   | `Price Adj %` | `-0.15` | `0.15` | `0.01` | `0.00` |
   | `Volume Growth %` | `-0.20` | `0.25` | `0.01` | `0.00` |
   | `Discount Cut %` | `0.00` | `0.50` | `0.05` | `0.00` |
   | `COGS Efficiency %` | `-0.10` | `0.15` | `0.01` | `0.00` |

4. **Create Disconnected Waterfall Table (`Home -> Enter Data`):**
   - Name: `Waterfall_Steps`
   - Columns: `StepOrder` (1, 2, 3, 4), `StepName` (`Gross Sales`, `Discounts`, `COGS`, `Profit`)
   - Sort `StepName` by `StepOrder`.

5. **Add DAX Measures:**
   - Create a dedicated `_Measures` table (`Enter Data`) and copy measures from `dax_and_powerquery/DAX_Measures.dax`.
   - Format currency measures as `$#,0.00` and ratio measures as `0.00%`.

6. **Build 3 Report Pages (16:9 Canvas — 1280×720):**
   - **Page 1 — Financial Overview:** KPI cards (`Gross Sales`, `Discounts`, `Net Sales`, `COGS`, `Profit`, `Gross Profit %`, `COGS Ratio`), Income Statement Waterfall (`Income Statement Bridge`), Quarterly Revenue & Profit combo chart, Segment Margin bar chart, plus Year/Segment/Country slicers.
   - **Page 2 — Variance & Regional Margin:** Actual vs Budget (`Budget_Targets`) variance bars by Segment & Country, Country × Segment margin heatmap matrix, Discount Band erosion visual (`None` → `Low` → `Medium` → `High`).
   - **Page 3 — Product Cost Centers & Scenario Simulator:** Product line Profit vs COGS Ratio matrix, Manufacturing Price vs Sale Price table, and 4 What-If Forecasting Sliders driving `[Scenario Net Sales]`, `[Scenario Profit]`, `[Scenario Gross Profit %]`, and `[Scenario Profit Uplift $]`.

7. **Save as `.pbix`:** `File -> Save As -> Corporate_Financial_Margin_Dashboard.pbix`.
