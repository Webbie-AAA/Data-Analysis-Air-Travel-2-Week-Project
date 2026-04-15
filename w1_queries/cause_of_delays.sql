SELECT 
    delay_type,
    COUNT(CASE WHEN delay_val > 0 THEN 1 END) AS affected_flights,
    ROUND(AVG(NULLIF(delay_val, 0)), 2) AS avg_delay_mins,
    SUM(delay_val) AS total_delay_mins
FROM (
    SELECT 'Carrier Delay' as delay_type, CAST(NULLIF(carrier_delay, '') AS FLOAT) as delay_val FROM s_umelbaneen_al_mousawi.flight
    UNION ALL
    SELECT 'Weather Delay', CAST(NULLIF(weather_delay, '') AS FLOAT) FROM s_umelbaneen_al_mousawi.flight
    UNION ALL
    SELECT 'NAS Delay', CAST(NULLIF(nas_delay, '') AS FLOAT) FROM s_umelbaneen_al_mousawi.flight
    UNION ALL
    SELECT 'Security Delay', CAST(NULLIF(security_delay, '') AS FLOAT) FROM s_umelbaneen_al_mousawi.flight
    UNION ALL
    SELECT 'Late Aircraft Delay', CAST(NULLIF(late_aircraft_delay, '') AS FLOAT) FROM s_umelbaneen_al_mousawi.flight
) 
WHERE delay_val IS NOT NULL
GROUP BY delay_type
ORDER BY total_delay_mins DESC;