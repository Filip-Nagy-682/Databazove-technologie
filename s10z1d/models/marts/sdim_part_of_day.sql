SELECT
    p   AS part_of_day_id,
    CASE
        WHEN p = 0  THEN 'morning'
        WHEN p = 1  THEN 'afternoon'
        WHEN p = 2  THEN 'evening'
        WHEN p = 3  THEN 'night'
    END AS part_of_day
FROM GENERATE_SERIES(0, 3) AS gs(p)