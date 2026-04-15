SELECT table_name, column_name, LENGTH(column_name) FROM information_schema.columns c
WHERE c.table_schema = 's_umelbaneen_al_mousawi'
AND (column_name LIKE ' %' OR column_name LIKE '% ');

ALTER TABLE laser_incident 
RENAME COLUMN "laser_incident_id     " TO laser_incident_id;

ALTER TABLE laser_incident 
RENAME COLUMN "  flight_id " TO flight_id;