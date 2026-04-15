SELECT 
    COUNT(*) as total_flights,
    COUNT(CASE WHEN dep_delay > 0 THEN 1 END) as delayed_flights,
    ROUND(COUNT(CASE WHEN dep_delay > 0 THEN 1 END)::FLOAT / COUNT(*)::FLOAT * 100, 2) as pct_delayed,
    ROUND(AVG(dep_delay), 2) as avg_delay_mins,
    ROUND(AVG(CASE WHEN dep_delay > 0 THEN dep_delay END), 2) as avg_delay_when_delayed,
    MAX(dep_delay) as max_delay_mins
FROM s_umelbaneen_al_mousawi.flight
WHERE dep_delay IS NOT NULL 
  AND dep_delay != '';
