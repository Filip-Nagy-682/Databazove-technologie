{{
    config(
        indexes = [
            { 'columns': ['date_id'] },
            { 'columns': ['time_id'] },
            { 'columns': ['customer_id'] },
            { 'columns': ['employee_id'] },
            { 'columns': ['shipper_id'] },
            { 'columns': ['product_id'] },
            
        ]
    )
}}

SELECT
    o.order_id                              AS order_id,
    (
        SELECT od.quantity
        FROM {{ ref('stg_order_details') }} od
        WHERE od.order_id = o.order_id
        LIMIT 1
    )                                       AS quantity,
    TO_CHAR(o.order_date, 'YYMMDD')::INT    AS date_id,
    TO_CHAR(o.order_date, 'HH24MISS')::INT  AS time_id,
    o.cusotmer_id                           AS customer_id,
    o.employee_id                           AS employee_id,
    o.shipper_id                            AS shipper_id,
    (
        SELECT od.product_id
        FROM {{ ref('stg_order_details') }} od
        WHERE od.order_id = o.order_id
        LIMIT 1
    )                                       AS product_id
FROM {{ ref('stg_orders') }} o
ORDER BY o.order_id