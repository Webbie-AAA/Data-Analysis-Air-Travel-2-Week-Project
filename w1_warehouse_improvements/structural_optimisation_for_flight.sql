- Auditing Identity (Example: Verification before dropping)
SELECT 
    COUNT(*) as total_rows,
    COUNT(CASE WHEN op_unique_carrier = op_carrier THEN 1 END) as matching_rows,
    COUNT(CASE WHEN year = year2 THEN 1 END) as matching_rows
FROM s_umelbaneen_al_mousawi.flight;

- Removing Redundant and Duplicate Columns
ALTER TABLE s_umelbaneen_al_mousawi.flight
DROP COLUMN op_carrier,
DROP COLUMN year2;

- Removing Date-Derived Columns (Clean fl_date remains)
ALTER TABLE s_umelbaneen_al_mousawi.flight
DROP COLUMN year;
DROP COLUMN quarter;
DROP COLUMN month;
DROP COLUMN day_of_month;
DROP COLUMN day_of_week;

- Removing Constant Value Columns
ALTER TABLE s_umelbaneen_al_mousawi.flight
DROP COLUMN flights;