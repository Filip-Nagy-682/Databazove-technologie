{{
    config(
        indexes = [
            { 'columns': ['hour_id'] },
            { 'columns': ['part_of_day_id'] }
        ]
    )
}}

SELECT
    TO_CHAR(MAKE_INTERVAL(secs => sec), 'HH24MISS')::INT    AS time_id,
    sec / 3600                                              AS hour_id,
    (sec / 60) % 60                                         AS minute,
    sec % 60                                                AS second,
    CASE
        WHEN sec / 3600 BETWEEN 5 AND 11    THEN 0
        WHEN sec / 3600 BETWEEN 12 AND 17   THEN 1
        WHEN sec / 3600 BETWEEN 8 AND 21    THEN 2
        ELSE                                3
    END                                                     AS part_of_day_id
FROM GENERATE_SERIES(0, 86399) AS gs(sec)