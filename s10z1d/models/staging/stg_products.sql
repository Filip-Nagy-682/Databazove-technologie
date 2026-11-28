SELECT
    TRIM(productid)::INT AS         product_id,
    TRIM(productname) AS            product_name,
    TRIM(supplierid)::INT AS        supplier_id,
    TRIM(categoryid)::INT AS        category_id,
    TRIM(unit) AS                   unit,
    TRIM(price)::NUMERIC(8, 2) AS   price
FROM {{ source('bronze', 'products') }}