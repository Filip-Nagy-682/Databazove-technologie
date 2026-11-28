SELECT DISTINCT
    MIN(customer_id) AS  city_id,
    city AS         city
FROM {{ ref('stg_customers') }}
GROUP BY city