SELECT 
    CASE 
        WHEN dep_delay::FLOAT <= 0 THEN 'On time or early'
        WHEN dep_delay::FLOAT <= 15 THEN 'Minor delay (1-15 mins)'
        WHEN dep_delay::FLOAT <= 60 THEN 'Moderate delay (15-60 mins)'
        WHEN dep_delay::FLOAT <= 180 THEN 'Major delay (1-3 hours)'
        ELSE 'Severe delay (3+ hours)'
    END as delay_category,
    COUNT(*) as flight_count,
    ROUND(COUNT(*)::FLOAT / (SELECT COUNT(*) FROM s_umelbaneen_al_mousawi.flight WHERE dep_delay IS NOT NULL AND dep_delay::TEXT != '')::FLOAT * 100, 2) as percentage
FROM s_umelbaneen_al_mousawi.flight
WHERE dep_delay IS NOT NULL 
  AND dep_delay::TEXT != ''
GROUP BY 
    CASE 
        WHEN dep_delay::FLOAT <= 0 THEN 1
        WHEN dep_delay::FLOAT <= 15 THEN 2
        WHEN dep_delay::FLOAT <= 60 THEN 3
        WHEN dep_delay::FLOAT <= 180 THEN 4
        ELSE 5
    END,
    CASE 
        WHEN dep_delay::FLOAT <= 0 THEN 'On time or early'
        WHEN dep_delay::FLOAT <= 15 THEN 'Minor delay (1-15 mins)'
        WHEN dep_delay::FLOAT <= 60 THEN 'Moderate delay (15-60 mins)'
        WHEN dep_delay::FLOAT <= 180 THEN 'Major delay (1-3 hours)'
        ELSE 'Severe delay (3+ hours)'
    END
ORDER BY 
    CASE 
        WHEN dep_delay::FLOAT <= 0 THEN 1
        WHEN dep_delay::FLOAT <= 15 THEN 2
        WHEN dep_delay::FLOAT <= 60 THEN 3
        WHEN dep_delay::FLOAT <= 180 THEN 4
        ELSE 5
    END;