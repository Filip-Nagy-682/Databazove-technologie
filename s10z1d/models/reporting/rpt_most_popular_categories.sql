SELECT
    c.category_name AS  category_name,
    COUNT(*) AS         order_count
FROM {{ ref('fact_orders' )}} o
INNER JOIN {{ ref('dim_product') }} p ON p.product_id = o.product_id
INNER JOIN {{ ref('sdim_category') }} c ON c.category_id = p.category_id
GROUP BY c.category_name