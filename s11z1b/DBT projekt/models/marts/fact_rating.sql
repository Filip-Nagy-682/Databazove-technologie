SELECT
    ROW_NUMBER() OVER(
        ORDER BY r.date_time
    )           AS rating_id,
    r.rating    AS rating,
    r.isbn      AS isbn,
    r.user_id   AS user_id,
    d.date_id   AS date_id,
    t.time_id   AS time_id
FROM {{ ref('stg_ratings') }} r
LEFT JOIN {{ ref('dim_date') }} d ON d.rated_at = r.date_time::DATE
LEFT JOIN {{ ref('dim_time') }} t ON t.rated_time = r.date_time::TIME