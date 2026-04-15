WITH state_airport_counts AS (
    SELECT s.state_id, COUNT(*) AS airport_count
    FROM s_umelbaneen_al_mousawi.airport a
    JOIN s_umelbaneen_al_mousawi.city c ON a.city_id = c.city_id
    JOIN s_umelbaneen_al_mousawi.state s ON c.state_id = s.state_id
    GROUP BY s.state_id
)
SELECT COUNT(*) AS states_below_average
FROM state_airport_counts
WHERE airport_count < (SELECT AVG(airport_count) FROM state_airport_counts);
-- 36