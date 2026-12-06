SELECT
    o.occupation_name   AS occupation_name,
    COUNT(r.rating_id)  AS rating_count
FROM {{ ref('fact_rating') }} r
INNER JOIN {{ ref('dim_user') }} u ON u.user_id = r.user_id
INNER JOIN {{ ref('sdim_occupation') }} o ON o.occupation_id = u.occupation_id
GROUP BY o.occupation_name
ORDER BY COUNT(r.rating_id) DESC