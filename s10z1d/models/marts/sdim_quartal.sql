SELECT
    q       AS quartal_id,
    q + 1   AS quartal,
    CASE
        WHEN q = 0  THEN 'Q1'
        WHEN q = 1  THEN 'Q2'
        WHEN q = 2  THEN 'Q3'
        WHEN q = 3  THEN 'Q4'
    END     AS quartal_label
FROM GENERATE_SERIES(0, 3) AS gs(q)