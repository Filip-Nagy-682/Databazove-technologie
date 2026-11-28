SELECT DISTINCT
    MIN(customer_id) AS  country_id,
    country AS      country
FROM {{ ref('stg_customers') }}
GROUP BY country