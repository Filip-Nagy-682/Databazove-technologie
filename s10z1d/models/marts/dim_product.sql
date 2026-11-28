{{
    config(
        indexes = [
            { 'columns': ['category_id'] },
            { 'columns': ['supplier_id'] }
        ]
    )
}}

SELECT
    p.product_id    AS product_id,
    p.product_name  AS product_name,
    p.unit          AS unit,
    p.price         AS price,
    p.category_id   AS category_id,
    p.supplier_id   AS supplier_id
FROM {{ ref('stg_products') }} p
ORDER BY p.product_id