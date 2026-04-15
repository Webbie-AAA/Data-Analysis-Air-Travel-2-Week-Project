SELECT 
    a.airport_name,
    a.airport_code,
    c.city_name,
    s.state_code,
    COUNT(*) as total_flights,
    COUNT(CASE WHEN dep_delay::FLOAT > 15 THEN 1 END) as significantly_delayed,
    ROUND(COUNT(CASE WHEN dep_delay::FLOAT > 15 THEN 1 END)::FLOAT / COUNT(*)::FLOAT * 100, 2) as pct_delayed,
    ROUND(AVG(CASE WHEN dep_delay::FLOAT > 0 THEN dep_delay::FLOAT END), 2) as avg_delay_when_delayed
FROM s_umelbaneen_al_mousawi.flight f
JOIN s_umelbaneen_al_mousawi.airport a ON f.origin = a.airport_code
JOIN s_umelbaneen_al_mousawi.city c ON a.city_id = c.city_id
JOIN s_umelbaneen_al_mousawi.state s ON c.state_id = s.state_id
WHERE dep_delay IS NOT NULL 
  AND dep_delay::TEXT != ''
GROUP BY a.airport_name, a.airport_code, c.city_name, s.state_code
HAVING COUNT(*) > 100
ORDER BY pct_delayed DESC
LIMIT 10;