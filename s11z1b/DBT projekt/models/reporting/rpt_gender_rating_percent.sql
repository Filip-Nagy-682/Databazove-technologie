SELECT
    u.gender            AS gender,
    COUNT(r.rating_id)  AS rating_count,
    ROUND(COUNT(r.rating_id)::NUMERIC /
    (
        SELECT COUNT(rating_id) FROM {{ ref('fact_rating') }}
    ), 2)               AS rating_percent
FROM {{ ref('fact_rating') }} r
INNER JOIN {{ ref('dim_user') }} u ON u.user_id = r.user_id
GROUP BY u.gender