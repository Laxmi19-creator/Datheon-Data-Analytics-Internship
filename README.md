# Datheon Data Analytics Internship — Portfolio Projects

Portfolio repository for the **Datheon Data Analytics Internship** (`DT-2026-BJYYJ`), showcasing end-to-end **data wrangling, exploratory data analysis, statistical insight generation, Star Schema BI modeling, DAX analytics, and executive dashboards**.

---

## Completed Tasks

| Task | Project Title | Key Tools & Tech | Main Deliverables | Status |
|---|---|---|---|---|
| **Task 1** | [EDA on Superstore Retail Sales](Task-1-Superstore-EDA/) | Python, Pandas, Matplotlib, Seaborn, SciPy, Jupyter | Executed `.ipynb` notebook, cleaned CSV, 5 high-res charts, 6 executive takeaways | ✅ Completed |
| **Task 2** | [Interactive Power BI Executive Sales & Profit Dashboard](Task-2-PowerBI-Executive-Dashboard/) | Star Schema, Power Query (M), DAX, Executive PDF, Interactive HTML | Star Schema CSVs, `.dax` & `.m` scripts, 3-page PDF report, live-slicer HTML dashboard, `.pbix` setup guide | ✅ Completed |
| **Task 3** | Customer Cohort & Churn Analytics *(Telco Churn)* | Python, Plotly, Power BI | *Upcoming* | ⏳ Pending |
| **Task 4** | Corporate Financial & Margin Performance Dashboard *(Financial Sample)* | Power BI, DAX, Financial Modeling | *Upcoming* | ⏳ Pending |

---

## Executive Snapshot (Superstore Retail Sales, 2015–2018)

| KPI | Value | Insight |
|---|---|---|
| **Total Sales** | `$2,296,919.49` | +51.5% growth from 2015 (`$484.0K`) to 2018 (`$733.2K`) |
| **Total Profit** | `$286,409.08` | **12.47%** overall profit margin |
| **Total Orders** | `5,009` | `9,993` clean order lines, `37,871` units, `$458.56` AOV |
| **Loss-Making Lines** | `1,870` (`18.71%`) | Erodes `-$156,119.23` (driven by >25% discounting) |
| **Return Rate** | `5.91%` | `296` unique returned orders (`$180,504.28` sales exposure) |
| **Q4 Seasonality** | `38.23%` | Nov + Dec alone drive **29.51%** of total annual revenue |

---

## Key Visual Previews

### Task 1 — Monthly Seasonality & Discount Profitability Cliff
![Task 1 Seasonality](Task-1-Superstore-EDA/outputs/figures/02_monthly_sales_seasonality.png)
![Task 1 Discount Sensitivity](Task-1-Superstore-EDA/outputs/figures/04_discount_vs_profit_sensitivity.png)

### Task 2 — Executive BI Dashboard (Page 1 Preview)
![Task 2 Dashboard Page 1](Task-2-PowerBI-Executive-Dashboard/images/page1_executive_overview.png)

---

## Repository Structure
```text
Datheon-Data-Analytics-Internship/
├── README.md
├── requirements.txt
├── .gitignore
├── Task-1-Superstore-EDA/
│   ├── Superstore_EDA.ipynb
│   ├── README.md
│   ├── data/
│   │   ├── superstore_sales_raw.csv
│   │   └── superstore_sales_cleaned.csv
│   └── outputs/figures/
└── Task-2-PowerBI-Executive-Dashboard/
    ├── README.md
    ├── PowerBI_Setup_Guide.md
    ├── data/star_schema/
    │   ├── Fact_Orders.csv
    │   ├── Dim_Customer.csv
    │   ├── Dim_Product.csv
    │   └── Dim_Date.csv
    ├── dax_and_powerquery/
    │   ├── DAX_Measures.dax
    │   └── PowerQuery_M_Scripts.m
    ├── reports/
    │   ├── Superstore_Executive_Dashboard_Report.pdf
    │   └── interactive_executive_dashboard.html
    └── images/
```

## Quick Start
```bash
git clone https://github.com/Laxmi19-creator/Datheon-Data-Analytics-Internship.git
cd Datheon-Data-Analytics-Internship
python -m venv .venv
.venv\Scripts\activate      # Windows
pip install -r requirements.txt
jupyter notebook Task-1-Superstore-EDA/Superstore_EDA.ipynb
```

---
*Author: Laxmi Gupta — Datheon Data Analytics Internship*
