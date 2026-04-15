
WITH national_stats AS (
    
        COUNT(*) as total_flights,
        COUNT(CASE WHEN dep_delay::FLOAT > 15 THEN 1 END) as total_delayed,
        (COUNT(CASE WHEN dep_delay::FLOAT > 15 THEN 1 END)::FLOAT / COUNT(*)::FLOAT * 100) as national_avg_rate
    FROM s_umelbaneen_al_mousawi.flight
    WHERE dep_delay IS NOT NULL AND dep_delay::TEXT != ''
),
state_stats AS (
    SELECT 
        s.state_name,
        COUNT(*) as state_flights,
        COUNT(CASE WHEN dep_delay::FLOAT > 15 THEN 1 END) as state_delayed,
        ROUND((COUNT(CASE WHEN dep_delay::FLOAT > 15 THEN 1 END)::FLOAT / COUNT(*)::FLOAT * 100), 2) as state_rate
    FROM s_umelbaneen_al_mousawi.flight f
    JOIN s_umelbaneen_al_mousawi.airport a ON f.origin = a.airport_code
    JOIN s_umelbaneen_al_mousawi.city c ON a.city_id = c.city_id
    JOIN s_umelbaneen_al_mousawi.state s ON c.state_id = s.state_id
    WHERE dep_delay IS NOT NULL AND dep_delay::TEXT != ''
    GROUP BY s.state_name
    HAVING COUNT(*) > 1000 
)
SELECT 
    state_name,
    state_flights,
    state_rate as actual_delay_rate,
    ROUND(n.national_avg_rate, 2) as national_benchmark,
    ROUND(state_rate - n.national_avg_rate, 2) as excess_delay_points
FROM state_stats, national_stats n
ORDER BY excess_delay_points DESC
LIMIT 10;