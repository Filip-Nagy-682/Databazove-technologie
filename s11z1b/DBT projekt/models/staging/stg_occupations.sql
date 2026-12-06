SELECT
    TRIM(occupation_id)::INT    AS occupation_id,
    TRIM(name)::VARCHAR(25)     AS occupation_name
FROM {{ source('bronze', 'occupations') }}