SELECT
    o.occupation_id     AS occupation_id,
    o.occupation_name   AS occupation_name
FROM {{ ref('stg_occupations') }} o