CREATE VIEW state_airport_summary AS
SELECT 
    s.state_id,
    s.state_name,
    s.state_code,
    COUNT(DISTINCT a.airport_id) AS total_airports,
    COUNT(DISTINCT c.city_id) AS total_cities,
    ROUND(COUNT(DISTINCT a.airport_id)::FLOAT / COUNT(DISTINCT c.city_id)::FLOAT, 2) AS avg_airports_per_city
FROM s_umelbaneen_al_mousawi.state s
LEFT JOIN s_umelbaneen_al_mousawi.city c 
    ON s.state_id = c.state_id
LEFT JOIN s_umelbaneen_al_mousawi.airport a 
    ON c.city_id = a.city_id
GROUP BY s.state_id, s.state_name, s.state_code;

SELECT * FROM state_airport_summary LIMIT 1; 