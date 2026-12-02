SELECT
    acquisition_channel,
    COUNT(*) AS total_accounts,
    ROUND(100.0 * SUM(is_churned) / COUNT(*), 1) AS churn_pct,
    SUM(CASE WHEN is_churned = 0 THEN monthly_recurring_revenue_usd ELSE 0 END) AS active_mrr_usd
FROM saas_accounts
GROUP BY acquisition_channel
ORDER BY active_mrr_usd DESC;