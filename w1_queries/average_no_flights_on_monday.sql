SELECT * FROM flight;
SELECT AVG(daily_flights) AS avg_number_of_flights
FROM (
    SELECT COUNT(*) AS daily_flights
    FROM flight f
    WHERE f.day_of_week = 1
    GROUP BY f.fl_date
) t;

--Average number OF flights ON monday: 18,329