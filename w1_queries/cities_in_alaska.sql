SELECT COUNT(*) AS number_of_cities_in_alaska FROM state s 
JOIN city c 
USING (state_id)
WHERE state_name = 'Alaska';


-- The answer IS 407 cities