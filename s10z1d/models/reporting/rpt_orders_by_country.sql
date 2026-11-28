SELECT
    co.country AS   country_name,
    COUNT(*) AS     order_count
FROM {{ ref('fact_orders') }} o
INNER JOIN {{ ref('dim_customer') }} cu ON cu.customer_id = o.customer_id
INNER JOIN {{ ref('sdim_country') }} co ON co.country_id = cu.country_id
GROUP BY co.country