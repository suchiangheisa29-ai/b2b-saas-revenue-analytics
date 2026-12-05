# B2B SaaS Revenue, Churn & Sales Pipeline Analytics

End-to-end SQL and Excel analysis evaluating recurring revenue concentration, plan-tier logo churn, and sales pipeline efficiency for a B2B SaaS portfolio.

## Repository Contents
- **`Project1_Excel_Analytics_Workbook.xlsx`** — Executive KPI dashboard (`1_Exec_Dashboard_Template`) using dynamic `SUMIFS`, `COUNTIFS`, `COUNTIF`, and `AVERAGEIFS` formulas across raw account and pipeline tabs.
- **`01_exploration.sql`** — Foundational SQL queries analyzing active MRR and churn rates across plan tiers and acquisition channels.
- **`02_revenue_aggregations.sql`** — Sales pipeline SQL aggregations evaluating closed-won ACV, win rates by discount band, and individual sales rep performance.
- **`P1_SaaS_Accounts.csv` & `P1_SaaS_Sales_Pipeline.csv`** — Raw account subscription and sales opportunity datasets.

## Key Business Findings
- **Revenue Concentration vs. Churn:** Portfolio active MRR totals **$349,587** with a **22.5%** overall logo churn rate. **Enterprise** accounts drive **58.9%** of active MRR (**$205,781** across 21 active accounts) with the lowest churn (**12.5%**), whereas **Starter** accounts show the highest churn (**30.0%**) and **Outbound SDR + Growth** represents the highest-risk channel segment (**55.6%** churn).
- **Sales Rep Motion:** **David_T** leads closed-won revenue (**$1,332,000** across 23 won deals), **Meera_V** achieves the highest win rate (**48.2%**), and **Sofia_G** closes the highest deal volume (**28** won deals at smaller average contract values).
- **Discounting Discipline:** Total closed-won ACV stands at **$3,600,000** with an average discount of **7.7%**. Moderate discounts (**1–10%**) achieve higher win rates than heavy discounting (**15%+**), indicating margin leakage on steep discounts.

## Tools & Methods
- **SQL (SQLite / DB Browser):** `CASE WHEN`, `GROUP BY`, conditional aggregations, and win-rate calculations.
- **Microsoft Excel:** Dynamic `SUMIFS`, `COUNTIFS`, `COUNTIF`, `COUNTA`, `AVERAGEIFS`, and `IFERROR` modeling.
