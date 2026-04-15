-- Identify duplicates
SELECT state_name, state_code, COUNT(*) AS duplicate_count
FROM state
GROUP BY state_name, state_code, state_id
HAVING COUNT(*) > 1;

-- Check for dependent records in the city table
SELECT * FROM state s 
JOIN city c USING(state_id)
WHERE state_id IN (43, 60);

-- Reassign cities to the primary state_id
UPDATE s_umelbaneen_al_mousawi.city
SET state_id = 43
WHERE state_id = 60;

- Remove the duplicate state record
DELETE FROM state 
WHERE state_id = 60;