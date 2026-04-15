
SELECT 
    ROUND(altitude) AS altitude_rounded,
    COUNT(*) AS incident_count
FROM s_umelbaneen_al_mousawi.laser_incident
GROUP BY ROUND(altitude)
ORDER BY incident_count DESC
LIMIT 1;

-- incident count 14,837