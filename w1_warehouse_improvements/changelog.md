# Data Warehouse Changelog

All changes to the data warehouse should be logged in this file. Entries should consist of a date, a short summary, and a list of changes. All changes should be clear on what has been changed and why.

Entries should be logged in **reverse chronological order**, with most-recent changes listed first. This file does not use semantic versioning.

## DATE - Summary

- Detail
- Detail
- ...

---

## 01/01/01 - Added example log

- Demonstrated date format to guide new developers
- ...

## 03/02/2026 - Standardising Entity Naming Conventions
Issue: The airline and airport tables use the column naming conventions [entity]_name, while the city and state only use name. This is inconsistent.

Action: Changed the naming convention of city and state to [entity]_name. city became city_name and state became state_name.

Rationale: This style of naming is more descriptive than simply name. It makes future queries instantly readable. Consistency in naming conventions will solve critical problems that arise as the project grows. With columns following the same name convention, it creates predictability which makes future querying easier.


## 03/02/2026 - Removing Whitespace from Column Names
- Issue: I found the columns in flight and laser_incident contained leading and trailing spaces.

- Action: Queried for all column names in the schema containing white space and renamed them to be clean. The query returned three column names: "laser_incident_id ", " flight_id ", and " taxi_out".

- Rationale: Leading and trailing spaces require double quotes to query and often lead to syntax errors. Removing them standardizes the database for easier access.


## 03/02/2026 - Resolving Duplicate Columns in Flight Table
- Issue: There was a duplicate taxi_out column in the flight table (one standard and one with leading spaces).

- Action: Deleted the first taxi_out duplicate column and renamed the second " taxi_out", removing all leading/trailing white space.

- Rationale: Duplicated data comes with wasted storage spaces; duplicate copies eat up valuable capacity on servers. It can sow confusion in future queries and compromise data integrity.

## 03/02/2026 - Purging Duplicate Rows in State Table
- Issue: The state table should only contain 59 rows (representing US states and territories), but it contained 60. Investigation revealed that the state of "Texas" was duplicated with two different primary keys: state_id 43 and 60.

- Action: I identified the duplicate values and their respective IDs. I then queried the city table to see which cities were linked to the duplicate ID (60). I updated the city table to point all relevant records to the correct state_id (43) before successfully deleting the redundant row from the state table.

- Rationale: Keeping duplicate entities leads to inaccurate aggregation (like counting airports per state) and breaks the "Single Source of Truth" principle. Reassigning the foreign keys in the city table was a necessary step to prevent "orphaned" records and to satisfy database constraints.


## 03/02/2026 - Identifying and Removing duplicates from Flight table

- Issue: The flight table contained redundant rows where the core flight data (Date, Carrier, Flight Number, Origin, and Destination) was identical across multiple records. These duplicates skew analytical results, such as average flight counts and cancellation rates.

- Action: I utilized the ROW_NUMBER() window function combined with a PARTITION BY clause to assign a unique incrementing integer to rows sharing the same flight details. After identifying the records where the row number was greater than 1 (indicating they are duplicates), I executed a subquery-based DELETE statement to purge them from the database while keeping the original record (row number 1) intact.

- Rationale: In aviation data, a specific flight number on a specific date between two specific points should only exist once in the system. Duplicates represent "dirty data" that can lead to over-reporting flight volume, double-counting revenue, and creating inaccuracies in scheduling. Cleaning this ensures that every row represents a unique, real-world event.


## 04/02/2026 - Identifying and Removing duplicates from Flight table

- Issue: While a normalized database structure reduces redundancy and memory footprint, it increases query complexity. Accessing full airport context currently requires a 2-join query across the airport, city, and state tables. Constantly rewriting these joins is inefficient and prone to errors.

- Action: Created a database VIEW named full_airport_details. This view pre-defines the joins between the three tables, consolidating airport_id, airport_name, airport_code, city_name, and state_code into a single accessible object.

- Rationale: Using a VIEW limits the complexity of the SQL required for frequent analysis. It allows users to query a single "virtual table" to get full geographical context for an airport without manually joining tables every time. This improves developer productivity and ensures consistency in how location data is reported.

## 04/02/2026 - Combining Date And Time Into Timestamps

- Issue: The laser_incident table stored date and time information in separate columns as strings (VARCHAR). This format is inefficient for sorting, time-series analysis, and range-based filtering. It requires heavy "on-the-fly" processing (string concatenation and casting) every time a temporal query is run.

- Action: Added a new TIMESTAMP column named at. I used TO_TIMESTAMP to merge the date_at string with a padded version of the time_at string (ensuring a 4-digit format for the time). Once the data was successfully migrated and verified, I dropped the redundant date_at and time_at columns.

- Rationale: Storing date and time as a native TIMESTAMP type reduces the database's computational load and storage footprint. It allows for the use of powerful built-in PostgreSQL functions (like EXTRACT or DATE_TRUNC) and enables the creation of indexes that significantly speed up queries involving incident trends over time.

## 04/02/2026 - Structural Optimization and Redundancy Removal (Flight Table)

- Issue: The flight table contained several layers of redundancy 
    that inflated the database size and created "data clutter." Specifically:

    Duplicate Data: Columns like op_carrier and year2 were identical copies of other columns.

    Derived Data: Multiple columns (year, quarter, month, etc.) were simply extracts of the fl_date column.

    Low-Entropy Data: The flights column contained only a single unique value (constant), providing no analytical value.

- Action: Conducted a series of audits using COUNT(CASE...)
     and COUNT   (DISTINCT...) to verify data identity. Following verification, I executed ALTER TABLE commands to drop these redundant and derived columns, leaving only the "source of truth" columns.

- Rationale: Removing redundant columns reduces storage overhead
     and prevents "Update Anomalies" (where one copy of data is updated but the other isn't). Dropping derived columns follows the DRY (Don't Repeat Yourself) principle; since PostgreSQL can extract months or days from a date instantly, storing them separately is unnecessary. This results in a leaner, faster, and more professional schema. 

     
