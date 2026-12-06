SELECT
    TRIM(user_id)::INT              AS user_id,
    TRIM(first_name)::VARCHAR(45)   AS first_name,
    TRIM(last_name)::VARCHAR(45)    AS last_name,
    TRIM(age)::INT                  AS age,
    TRIM(gender)::VARCHAR(10)       AS gender,
    TRIM(occupation_id)::INT        AS occupation_id,
    TRIM(education_id)::INT         AS education_id
FROM {{ source('bronze', 'users')}}