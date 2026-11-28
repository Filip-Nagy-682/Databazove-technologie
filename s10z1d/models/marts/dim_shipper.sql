SELECT
    s.shipper_id    AS shipper_id,
    s.shipper_name  AS shipper_name
FROM {{ ref('stg_shippers') }} s
ORDER BY s.shipper_id