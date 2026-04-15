CREATE OR REPLACE PROCEDURE get_laser_colours_for_state(state_code_input VARCHAR(2))
LANGUAGE plpgsql
AS $$
BEGIN
    DROP TABLE IF EXISTS temp_laser_colours;
    
    CREATE TEMP TABLE temp_laser_colours AS
    SELECT 
        li.laser_colour,
        COUNT(*) AS incident_count
    FROM s_umelbaneen_al_mousawi.laser_incident li
    JOIN s_umelbaneen_al_mousawi.airport a ON li.airport_id = a.airport_id
    JOIN s_umelbaneen_al_mousawi.city c ON a.city_id = c.city_id
    JOIN s_umelbaneen_al_mousawi.state s ON c.state_id = s.state_id
    WHERE s.state_code = state_code_input
    GROUP BY li.laser_colour
    ORDER BY incident_count DESC;
END;
$$;
