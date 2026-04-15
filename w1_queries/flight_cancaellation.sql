SELECT 
    cancelled,
    COUNT(*) as count
FROM s_umelbaneen_al_mousawi.flight
GROUP BY cancelled;

SELECT 
    ROUND((2310.0 / 568084 * 100), 2) AS cancellation_percentage;

-- 41% of flights are cancelled. 