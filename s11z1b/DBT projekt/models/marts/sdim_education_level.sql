SELECT
    e.education_id      AS education_id,
    e.education_name    AS education_name
FROM {{ ref('stg_education_levels') }} e