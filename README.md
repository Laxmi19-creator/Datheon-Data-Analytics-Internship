# Datheon Data Analytics Internship — Portfolio Projects

Complete end-to-end portfolio repository for the **Datheon Data Analytics Internship** (`DT-2026-BJYYJ`), covering **4/4 completed projects**: exploratory data analysis, Star Schema BI modeling, DAX analytics, customer cohort/retention modeling, predictive churn scoring, corporate P&L variance analysis, and interactive What-If scenario forecasting.

> 🚀 **Unified Interactive Dashboard (All 4 Tasks in One!):** Open [`index.html`](index.html) locally or enable GitHub Pages (`Settings → Pages → main / root`) for the live URL: `https://laxmi19-creator.github.io/Datheon-Data-Analytics-Internship/`  
> 🎥 **LinkedIn Post & Video Recording Kit:** [`LINKEDIN_AND_VIDEO_GUIDE.md`](LINKEDIN_AND_VIDEO_GUIDE.md)

---

## Completed Tasks (4 / 4)

| Task | Project Title | Key Tools & Tech | Main Deliverables | Status |
|---|---|---|---|---|
| **Task 1** | [EDA on Superstore Retail Sales](Task-1-Superstore-EDA/) | Python, Pandas, Matplotlib, Seaborn, SciPy, Jupyter | Executed `.ipynb` notebook, cleaned CSV, 5 high-res charts, 6 executive takeaways | ✅ Completed |
| **Task 2** | [Interactive Power BI Executive Sales & Profit Dashboard](Task-2-PowerBI-Executive-Dashboard/) | Star Schema, Power Query (M), DAX, Executive PDF, Interactive HTML | Star Schema CSVs, `.dax` & `.m` scripts, 3-page PDF report, live-slicer HTML dashboard, `.pbix` setup guide | ✅ Completed |
| **Task 3** | [Customer Cohort & Churn Analytics](Task-3-Customer-Cohort-Churn/) *(IBM Telco Churn)* | Python, Pandas, SciPy, Logistic Regression, PDF, Interactive HTML | Executed `.ipynb` notebook (16 cells, 0 errors), scored risk CSV, 5 charts, 2-page PDF report, live-slicer HTML dashboard, 6 retention recommendations | ✅ Completed |
| **Task 4** | [Corporate Financial & Margin Performance Dashboard](Task-4-Financial-Margin-Dashboard/) *(Microsoft Financial Sample)* | Star Schema, Power Query (M), DAX, What-If Modeling, PDF, Interactive HTML | Star Schema CSVs + benchmark targets, `.dax` & `.m` scripts, 3-page PDF report, **live What-If Forecasting Slider HTML dashboard**, `.pbix` setup guide | ✅ Completed |

---

## Executive Snapshot Across All 4 Tasks

### Tasks 1 & 2 — Superstore Retail Sales (`2015–2018`)
| KPI | Value | Insight |
|---|---|---|
| **Total Sales** | `$2,296,919.49` | +51.5% growth from 2015 (`$484.0K`) to 2018 (`$733.2K`) |
| **Total Profit** | `$286,409.08` | **12.47%** overall profit margin |
| **Loss-Making Lines** | `1,870` (`18.71%`) | Erodes `-$156,119.23` (driven by >25% discounting) |
| **Return Rate** | `5.91%` | `296` unique returned orders (`$180,504.28` sales exposure) |

### Task 3 — Telco Customer Cohort & Churn (`7,043` Customers)
| KPI | Value | Insight |
|---|---|---|
| **Baseline Churn Rate** | **`26.54%`** | `1,869` churned vs `5,174` retained (`73.46%`) |
| **MRR / ARR at Risk** | **`$139,130.85/mo`** | **`$1.67M/yr`** annualized (`30.50%` of total MRR) |
| **Critical Risk Segment** | **`57.52%` churn** | M2M + Fiber Optic + No TechSupport (`1,796` cust, **`$88.2K/mo` lost = `63.4%` of lost MRR**) |
| **Churn Probability Model** | **`ROC-AUC 0.8205`** | Top 3 risk deciles capture **`64.10%`** of churners (`D1` lift **`2.62×`**) |

### Task 4 — Corporate Financial & Margin Performance (`2013–2014`)
| KPI | Value | Insight |
|---|---|---|
| **Gross Sales → Net Sales** | `$127.93M → $118.73M` | `$9.21M` Discounts (**`7.20%`** effective discount rate) |
| **COGS & Operating Profit** | `$101.83M / $16.89M` | **`85.77%` COGS Ratio** • **`14.23%` Gross Profit %** |
| **Enterprise Margin Crisis** | **`-$614.5K` (`-3.13%`)** | **`103.13%` COGS Ratio** — narrow `$5` spread turns negative above `4%` discount |
| **Discount Margin Cliff** | **`21.86% → 9.07%`** | **`12.79 pp`** margin drop from `None` (`0%`) to `High` (`12.46%`) discounts |

> **Task 4 Budget Benchmark Disclosure:** `financial_sample.xlsx` contains no native budget target column; `Task-4-Financial-Margin-Dashboard/data/star_schema/Budget_Targets.csv` provides a clearly labeled **Illustrative Synthetic Scenario Budget** for variance demonstration.

---

## Key Visual Previews

### Task 1 — Monthly Seasonality & Discount Profitability Cliff
![Task 1 Seasonality](Task-1-Superstore-EDA/outputs/figures/02_monthly_sales_seasonality.png)

### Task 2 — Superstore Executive BI Dashboard (Page 1)
![Task 2 Dashboard Page 1](Task-2-PowerBI-Executive-Dashboard/images/page1_executive_overview.png)

### Task 3 — Cohort Retention Matrix & Kaplan-Meier Curves
![Task 3 Cohort Retention](Task-3-Customer-Cohort-Churn/outputs/figures/02_cohort_retention_matrix_heatmap.png)

### Task 4 — Corporate Financial & Margin Dashboard (Page 1)
![Task 4 Financial Overview](Task-4-Financial-Margin-Dashboard/images/page1_financial_overview.png)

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
│   └── outputs/figures/
├── Task-2-PowerBI-Executive-Dashboard/
│   ├── README.md
│   ├── PowerBI_Setup_Guide.md
│   ├── data/star_schema/
│   ├── dax_and_powerquery/
│   ├── reports/
│   └── images/
├── Task-3-Customer-Cohort-Churn/
│   ├── Telco_Churn_Cohort_Analytics.ipynb
│   ├── README.md
│   ├── data/
│   │   ├── telco_customer_churn_raw.csv
│   │   ├── telco_customer_churn_cleaned.csv
│   │   └── telco_churn_scored.csv
│   ├── outputs/figures/
│   └── reports/
│       ├── Telco_Churn_Analysis_Report.pdf
│       └── interactive_churn_dashboard.html
└── Task-4-Financial-Margin-Dashboard/
    ├── README.md
    ├── PowerBI_Setup_Guide.md
    ├── data/
    │   ├── financial_sample.xlsx
    │   ├── financial_sample_cleaned.csv
    │   └── star_schema/
    ├── dax_and_powerquery/
    │   ├── DAX_Measures.dax
    │   └── PowerQuery_M_Scripts.m
    ├── reports/
    │   ├── Corporate_Financial_Dashboard_Report.pdf
    │   └── interactive_financial_dashboard.html
    └── images/
```

## Quick Start
```bash
git clone https://github.com/Laxmi19-creator/Datheon-Data-Analytics-Internship.git
cd Datheon-Data-Analytics-Internship
python -m venv .venv
.venv\Scripts\activate      # Windows
pip install -r requirements.txt
jupyter notebook            # Open Task 1 or Task 3 .ipynb notebooks
```

---
*Author: Laxmi Gupta — Datheon Data Analytics Internship (`DT-2026-BJYYJ`)*
