{{
    config(
        indexes = [
            { 'columns': ['address_id'] },
            { 'columns': ['city_id'] },
            { 'columns': ['country_id'] }
        ]
    )
}}

SELECT
    cu.customer_id      AS customer_id,
    cu.customer_name    AS customer_name,
    a.address_id        AS address_id,
    ci.city_id          AS city_id,
    co.country_id       AS country_id
FROM {{ ref('stg_customers') }} cu
LEFT JOIN {{ ref('sdim_address') }} a ON a.address = cu.address
LEFT JOIN {{ ref('sdim_city') }} ci ON ci.city = cu.city
LEFT JOIN {{ ref('sdim_country') }} co ON co.country = cu.country
ORDER BY cu.customer_id