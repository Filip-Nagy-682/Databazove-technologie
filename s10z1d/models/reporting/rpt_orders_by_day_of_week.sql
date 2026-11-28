SELECT 
    dy.day_id AS        day_id,
    dy.day_of_week AS   day_of_week,
    COUNT(*) AS         order_count
FROM {{ ref('fact_orders') }} o
INNER JOIN {{ ref('dim_date') }} dt ON dt.date_id = o.date_id
INNER JOIN {{ ref('sdim_day') }} dy ON dy.day_id = dt.day_id
GROUP BY dy.day_of_week, dy.day_id