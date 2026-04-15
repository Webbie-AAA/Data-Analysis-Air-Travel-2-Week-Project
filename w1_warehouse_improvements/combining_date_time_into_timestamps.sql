
- Add the modern timestamp column
ALTER TABLE s_umelbaneen_al_mousawi.laser_incident
ADD COLUMN at TIMESTAMP;

UPDATE s_umelbaneen_al_mousawi.laser_incident
SET at = TO_TIMESTAMP(
    date_at || ' ' || LPAD(time_at::VARCHAR, 4, '0'), 
    'MM/DD/YY HH24MI' 
);

- Cleanup: Remove the legacy columns
ALTER TABLE laser_incident DROP COLUMN date_at;
ALTER TABLE laser_incident DROP COLUMN time_at;