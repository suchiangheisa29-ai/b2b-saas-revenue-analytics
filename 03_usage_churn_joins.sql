-- Q5: Product Usage & Support Health by Churn Status
SELECT
    a.is_churned,
    COUNT(DISTINCT a.account_id) AS accounts,
    ROUND(AVG(u.active_users), 1) AS avg_active_users,
    ROUND(AVG(u.api_calls_count), 0) AS avg_api_calls,
    ROUND(AVG(u.support_tickets_opened), 2) AS avg_tickets,
    ROUND(AVG(u.avg_resolution_hrs), 1) AS avg_res_hrs,
    ROUND(AVG(u.nps_survey_score), 1) AS avg_nps
FROM saas_accounts a
JOIN saas_monthly_usage u ON a.account_id = u.account_id
GROUP BY a.is_churned;