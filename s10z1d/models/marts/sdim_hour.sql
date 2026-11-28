SELECT
    h       AS hour_id,
    h       AS hour,
    h % 12  AS hour_12,
    CASE
        when H < 12 THEN    'AM'
        ELSE                'PM'
    END             AS am_pm
FROM GENERATE_SERIES(0, 23) AS gs(h)