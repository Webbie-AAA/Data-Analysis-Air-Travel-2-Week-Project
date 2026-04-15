CREATE VIEW airport_details AS
SELECT 
    a.airport_id,
    a.airport_name,
    a.airport_code,
    a.city_id,
    c.city_name,
    c.state_id,
    s.state_name,
    s.state_code
FROM s_umelbaneen_al_mousawi.airport a
JOIN s_umelbaneen_al_mousawi.city c 
    ON a.city_id = c.city_id
JOIN s_umelbaneen_al_mousawi.state s 
    ON c.state_id = s.state_id;