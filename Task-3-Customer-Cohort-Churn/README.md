# Task 3 — Customer Cohort & Churn Analytics (IBM Telco Dataset)

**Program:** Datheon Data Analytics Internship (`DT-2026-BJYYJ`)  
**Dataset:** `telco_customer_churn_raw.csv` (7,043 telecom customers × 21 features)  
**Focus:** Baseline churn profiling, Tenure Cohort × Contract retention matrix, Kaplan-Meier survival curves, high-risk segment discovery, statistical hypothesis testing (Chi-Square, Cramér's V, Welch t-tests), interpretable Logistic Regression churn probability scoring, and prioritized retention recommendations.

---

## Key Verified Metrics

| KPI | Value | Insight |
|---|---|---|
| **Total Customers** | `7,043` | `0` duplicate IDs; `11` blank `TotalCharges` (`tenure == 0`) imputed to `0.0` |
| **Baseline Churn Rate** | **`26.54%`** | `1,869` churned vs `5,174` retained (`73.46%`) |
| **Total MRR** | `$456,116.60` | Monthly Recurring Revenue |
| **MRR at Risk** | **`$139,130.85`** | **`30.50%`** of total MRR (churners pay `$74.44` vs `$61.27` avg) |
| **ARR Exposure** | **`$1,669,570.20`** | Annualized revenue at risk from churn |
| **Critical Segment** | **`57.52%` churn** | M2M + Fiber Optic + No TechSupport (`1,796` cust, **`$88.2K/mo` lost = `63.4%` of lost MRR**) |
| **Model ROC-AUC** | **`0.8205`** | L2 Logistic Regression (25% holdout); Top 3 deciles capture **`64.10%`** of churners (`D1` lift **`2.62×`**) |

---

## Visual Previews

### Cohort Churn Matrix & Kaplan-Meier Retention Curves
![Cohort Retention Matrix](outputs/figures/02_cohort_retention_matrix_heatmap.png)

### High-Risk Segment Discovery
![High Risk Segments](outputs/figures/03_fiber_techsupport_charge_risk.png)

### Churn Probability Model & Lift Calibration
![Predictive Churn Model](outputs/figures/05_churn_probability_model_dashboard.png)

---

## Deliverables

| File | Description |
|---|---|
| [`Telco_Churn_Cohort_Analytics.ipynb`](Telco_Churn_Cohort_Analytics.ipynb) | Executed Jupyter notebook (16 cells, 0 errors, every code cell followed by Markdown analysis) |
| [`reports/Telco_Churn_Analysis_Report.pdf`](reports/Telco_Churn_Analysis_Report.pdf) | 2-page Executive Churn Analysis & Strategic Retention Playbook PDF |
| [`reports/interactive_churn_dashboard.html`](reports/interactive_churn_dashboard.html) | Standalone interactive dashboard with live slicers (Contract, Internet, Payment, Tenure Cohort, Tech Support, AutoPay) |
| [`data/telco_churn_scored.csv`](data/telco_churn_scored.csv) | Customer-level dataset enriched with cohorts, risk segments, and `ChurnProbability` scores |
| [`data/telco_customer_churn_cleaned.csv`](data/telco_customer_churn_cleaned.csv) | Cleaned base dataset with cohort & charge-tier features |
| [`outputs/figures/`](outputs/figures/) | 5 high-resolution PNG figures (Overview, Cohort Matrix, Risk Segments, Stats/Stickiness, Predictive Model) |
