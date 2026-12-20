# Power BI Desktop Build Guide — Superstore Executive Sales & Profit Dashboard

This guide lets you reproduce and save the native **`.pbix`** file inside **Power BI Desktop** in under 5 minutes using the pre-built **Star Schema CSVs**, **Power Query (M) scripts**, and **DAX measures** included in this folder.

> **Why CSVs + `.m` + `.dax` + Executive PDF?**  
> `.pbix` is a proprietary binary container authored by Power BI Desktop. To ensure clean version control, zero corruption, and full reproducibility, this project provides the exact modeled Star Schema tables, Power Query M code, DAX library, an interactive HTML dashboard, and a high-resolution multi-page PDF executive report ready for submission.

---

## 1. Star Schema Data Model

Load all four CSV files from [`data/star_schema/`](data/star_schema/) into Power BI Desktop:

```mermaid
erDiagram
    Dim_Customer ||--o{ Fact_Orders : "Customer ID (1:*)"
    Dim_Product  ||--o{ Fact_Orders : "Product Key (1:*)"
    Dim_Date     ||--o{ Fact_Orders : "Date -> Order Date (1:*)"

    Fact_Orders {
        int Row_ID PK
        string Order_ID
        date Order_Date FK
        date Ship_Date
        string Ship_Mode
        string Customer_ID FK
        string Product_Key FK
        string Product_ID
        string Region
        string Regional_Manager
        string State
        string City
        string Postal_Code
        decimal Sales
        int Quantity
        decimal Discount
        string Discount_Band
        decimal Profit
        int Shipping_Days
        string Is_Returned
    }

    Dim_Customer {
        string Customer_ID PK
        string Customer_Name
        string Segment
        date First_Order_Date
        string Primary_Region
    }

    Dim_Product {
        string Product_Key PK
        string Product_ID
        string Category
        string Sub_Category
        string Product_Name
    }

    Dim_Date {
        date Date PK
        int Date_Key
        int Year
        string Quarter
        int Month_Number
        string Month_Name
        string Month_Short
        string Year_Month
        int Year_Month_Sort
        string Day_of_Week
        string Is_Weekend
    }
```

### Data Engineering Note — Why Surrogate `Product Key`?
In the raw Superstore dataset, **32 `Product ID` values map to two different `Product Name` strings**. Linking directly on `Product ID` would cause a Power BI 1-to-Many relationship refresh error. Introducing a surrogate `Product Key` (`PRD-0001` .. `PRD-1894`) guarantees strict **1-to-Many** integrity with zero data loss.

### Also Handled During ETL
- **Concatenated raw CSV split**: Separated `Orders` (9,994 lines), `People` (4 regional managers), and `Returns` (800 lines → 296 unique returned `Order ID`s).
- **Missing Postal Codes**: Imputed 11 missing Burlington, Vermont values with `05401`.
- **Duplicate Row Removal**: Removed 1 exact duplicate business record (`Row ID 3406` / `3407`).

---

## 2. Step-by-Step Setup in Power BI Desktop

### Step 1: Load Tables via Power Query
1. Open **Power BI Desktop** → **Get Data → Blank Query** → **Transform Data**.
2. Create a **Text Parameter** named `BasePath` pointing to your local `data\star_schema\` folder (with trailing backslash `\`).
3. Paste each query from [`dax_and_powerquery/PowerQuery_M_Scripts.m`](dax_and_powerquery/PowerQuery_M_Scripts.m):
   - `Fact_Orders`
   - `Dim_Customer`
   - `Dim_Product`
   - `Dim_Date`
4. Click **Close & Apply**.

### Step 2: Configure Star Schema Relationships & Date Table
1. Go to **Model View** and verify single-direction (`Dim → Fact`) **1-to-Many** relationships:
   - `Dim_Customer[Customer ID]` → `Fact_Orders[Customer ID]`
   - `Dim_Product[Product Key]` → `Fact_Orders[Product Key]`
   - `Dim_Date[Date]` → `Fact_Orders[Order Date]`
2. Select `Dim_Date` → **Table Tools → Mark as date table** → choose `Dim_Date[Date]`.
3. Sort `Dim_Date[Month Short]` and `Month Name` by `Month Number`, and `Dim_Date[Year-Month]` by `Year-Month Sort`.
4. Hide foreign key columns (`Customer ID`, `Product Key`, `Order Date`) on `Fact_Orders` from Report View for a clean user experience.

### Step 3: Add DAX Measures
1. Create a blank table named `_Measures` (**Home → Enter Data**).
2. Add the measures from [`dax_and_powerquery/DAX_Measures.dax`](dax_and_powerquery/DAX_Measures.dax):
   - Core KPIs: `[Total Sales]`, `[Total Profit]`, `[Total Orders]`, `[Total Quantity]`, `[Profit Margin %]`, `[Average Order Value (AOV)]`, `[Average Discount %]`
   - Time Intelligence: `[PY Sales]`, `[YoY Sales Growth %]`, `[YoY Profit Growth %]`, `[MoM Sales Growth %]`, `[YTD Sales]`
   - Risk & Returns: `[Returned Orders]`, `[Return Rate %]`, `[Loss-Making Order Lines]`, `[Total Loss Value]`
   - Conditional Formatting: `[Profit Status Color]`, `[YoY Sales Arrow Label]`
3. Format currency measures as `$#,##0`, percentages as `0.0%`, and counts as `#,##0`.

---

## 3. Recommended 3-Page Dashboard Layout

### Page 1 — Executive Overview
- **Header & Slicers**: Dynamic `Year / Date Between` slicer, `Region` dropdown/buttons, `Segment` slicer.
- **Top KPI Scorecard Row (5 Cards)**: Total Sales, Total Profit, Profit Margin %, Total Orders, Return Rate % — with `[YoY Sales Arrow Label]` callouts.
- **Main Left Visual**: Monthly Sales & Profit Combo Line Chart (`Dim_Date[Year-Month]` on X-axis).
- **Main Right Visual**: Yearly / Quarterly Sales Waterfall Chart (variance breakdown).
- **Bottom Left Visual**: Sales & Profit by Category & Sub-Category **Treemap** (color saturation = `[Profit Margin %]`).
- **Bottom Right Visual**: Regional Performance Bar/Map visual with Regional Manager tooltips.

### Page 2 — Regional & Customer Segment Performance
- **Regional Performance Matrix**: `Region → State → City` hierarchy with Sales, Profit, Profit Margin %, Avg Discount %, and Return Rate %.
- **Segment Comparison**: Clustered column chart of Sales & Profit by `Consumer`, `Corporate`, and `Home Office`.
- **Top 10 Customers** & **Top 10 Loss-Making States** horizontal bar charts.

### Page 3 — Product Profitability Matrix & Discount Sensitivity
- **Profitability Matrix**: Rows = `Category → Sub-Category → Product Name`; Values = Sales, Profit, Quantity, Avg Discount %, Profit Margin % (with conditional background icons via `[Profit Status Color]`).
- **Discount vs Profit Scatter Plot**: X = `Discount`, Y = `Profit`, Color = `Category`, Size = `Sales`.
- **Discount Band Impact Bar Chart**: Total Profit and Profit Margin % across `0%`, `1-15%`, `16-25%`, `26-45%`, and `>45%`.

---

## 4. Export Deliverables
1. **File → Save As** → `Superstore_Executive_Dashboard.pbix`.
2. **File → Export → Export to PDF** → verify matches the included [`reports/Superstore_Executive_Dashboard_Report.pdf`](reports/Superstore_Executive_Dashboard_Report.pdf).
