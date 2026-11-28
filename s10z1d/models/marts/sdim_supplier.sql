SELECT
    supplier_id     AS supplier_id,
    supplier_name   AS supplier_name,
    address         AS address,
    postal_code     AS postal_code,
    city            AS city,
    country         AS country
FROM {{ ref('stg_suppliers') }}