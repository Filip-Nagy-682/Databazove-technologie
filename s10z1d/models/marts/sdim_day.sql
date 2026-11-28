SELECT
    d       AS day_id,
    d + 1   AS day,
    CASE
        WHEN d = 0  THEN 'Sunday'
        WHEN d = 1  THEN 'Monday'
        WHEN d = 2  THEN 'Tuesday'
        WHEN d = 3  THEN 'Wednesday'
        WHEN d = 4  THEN 'Thursday'
        WHEN d = 5  THEN 'Friday'
        WHEN d = 6  THEN 'Saturday'
    END     AS day_of_week
FROM GENERATE_SERIES(0, 6) AS gs(d)