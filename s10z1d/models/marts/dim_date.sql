{{
    config(
        indexes = [
            { 'columns': ['day_id'] },
            { 'columns': ['month_id'] },
            { 'columns': ['quartal_id'] }
        ]
    )
}}

SELECT
    TO_CHAR(d, 'YYMMDD')::INT               AS date_id,
    EXTRACT(DOW FROM d)::INT                AS day_id,
    EXTRACT(WEEK FROM d)::INT               AS week,
    EXTRACT(MONTH FROM d)::INT - 1          AS month_id,
    (EXTRACT(MONTH FROM d)::INT / 4)::INT   AS quartal_id,
    EXTRACT(YEAR FROM d)::INT               AS year
FROM GENERATE_SERIES(
    (SELECT MIN(order_date)::DATE FROM {{ ref('stg_orders') }}),
    (SELECT MAX(order_date)::DATE FROM {{ ref('stg_orders') }}),
    INTERVAL '1 day'
) AS gs(d)