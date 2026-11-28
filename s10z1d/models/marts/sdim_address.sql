SELECT DISTINCT
    MIN(customer_id) AS  address_id,
    address AS      address,
    postal_code AS  postal_code 
FROM {{ ref('stg_customers') }}
GROUP BY address, postal_code