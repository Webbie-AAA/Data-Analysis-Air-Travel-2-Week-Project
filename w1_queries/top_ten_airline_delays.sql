SELECT 
    al.airline_name,
    f.op_unique_carrier as carrier_code,
    COUNT(*) as total_flights,
    COUNT(CASE WHEN dep_delay::FLOAT > 15 THEN 1 END) as significantly_delayed,
    ROUND(COUNT(CASE WHEN dep_delay::FLOAT > 15 THEN 1 END)::FLOAT / COUNT(*)::FLOAT * 100, 2) as pct_delayed,
    ROUND(AVG(CASE WHEN dep_delay::FLOAT > 0 THEN dep_delay::FLOAT END), 2) as avg_delay_when_delayed
FROM s_umelbaneen_al_mousawi.flight f
JOIN s_umelbaneen_al_mousawi.airline al ON f.op_unique_carrier = al.iata
WHERE dep_delay IS NOT NULL 
  AND dep_delay::TEXT != ''
GROUP BY al.airline_name, f.op_unique_carrier
HAVING COUNT(*) > 1000
ORDER BY pct_delayed DESC
LIMIT 10;