SELECT COUNT(*) AS airports_in_texas
FROM airport a
JOIN city c ON a.city_id = c.city_id
JOIN state s ON s.state_id = c.state_id
WHERE s.state_name = 'Texas';

--There ARE 2,524 airports IN Texas