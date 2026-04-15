DELETE FROM s_umelbaneen_al_mousawi.flight
WHERE index_nr IN (
    SELECT index_nr
    FROM (
        SELECT 
            index_nr,
            ROW_NUMBER() OVER (
                PARTITION BY fl_date, op_unique_carrier, op_carrier_fl_num, origin, dest
                ORDER BY index_nr
            ) as row_num
        FROM s_umelbaneen_al_mousawi.flight
    )
    WHERE row_num > 1
);