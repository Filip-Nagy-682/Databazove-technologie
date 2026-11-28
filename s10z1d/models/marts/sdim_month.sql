SELECT
    m       AS month_id,
    m + 1   AS month,
    CASE
        WHEN m = 0  THEN 'January'
        WHEN m = 1  THEN 'February'
        WHEN m = 2  THEN 'March'
        WHEN m = 3  THEN 'April'
        WHEN m = 4  THEN 'May'
        WHEN m = 5  THEN 'June'
        WHEN m = 6  THEN 'July'
        WHEN m = 7  THEN 'August'
        WHEN m = 8  THEN 'September'
        WHEN m = 9  THEN 'October'
        WHEN m = 10 THEN 'November'
        WHEN m = 11 THEN 'December'
    END     AS month_name
FROM GENERATE_SERIES(0, 11) AS gs(m)