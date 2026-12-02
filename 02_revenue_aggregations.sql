SELECT
    CASE
        WHEN discount_pct = 0 THEN '0% (No Discount)'
        WHEN discount_pct <= 10 THEN '1-10% (Moderate)'
        ELSE '15%+ (Heavy Discount)'
    END AS discount_band,
    COUNT(*) AS total_closed_deals,
    SUM(CASE WHEN deal_stage = 'Closed Won' THEN 1 ELSE 0 END) AS won_deals,
    ROUND(100.0 * SUM(CASE WHEN deal_stage = 'Closed Won' THEN 1 ELSE 0 END) / COUNT(*), 2) AS win_rate_pct,
    ROUND(AVG(CASE WHEN deal_stage = 'Closed Won' THEN annual_contract_value_usd END), 2) AS avg_won_acv
FROM saas_sales_pipeline
WHERE deal_stage IN ('Closed Won', 'Closed Lost')
GROUP BY discount_band
ORDER BY win_rate_pct DESC;
-- Q4 (Day 2): Win Rate & Total Won ACV by Sales Rep
SELECT
    sales_rep,
    COUNT(*) AS closed_deals,
    SUM(CASE WHEN deal_stage = 'Closed Won' THEN 1 ELSE 0 END) AS won_deals,
    ROUND(100.0 * SUM(CASE WHEN deal_stage = 'Closed Won' THEN 1 ELSE 0 END) / COUNT(*), 1) AS win_rate_pct,
    SUM(CASE WHEN deal_stage = 'Closed Won' THEN annual_contract_value_usd ELSE 0 END) AS total_won_acv_usd
FROM saas_sales_pipeline
WHERE deal_stage IN ('Closed Won', 'Closed Lost')
GROUP BY sales_rep
ORDER BY total_won_acv_usd DESC;