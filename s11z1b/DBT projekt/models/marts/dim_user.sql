SELECT
    u.user_id                               AS user_id,
    CONCAT(u.first_name, ' ', u.last_name)  AS user_name,
    u.age                                   AS age,
    u.gender                                AS gender,
    u.occupation_id                         AS occupation_id,
    u.education_id                          AS education_id
FROM {{ ref('stg_users') }} u