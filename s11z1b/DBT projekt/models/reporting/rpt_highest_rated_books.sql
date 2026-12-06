SELECT
    b.title                 as title,
    ROUND(AVG(r.rating), 2) AS average_rating
FROM {{ ref('dim_book') }} b
INNER JOIN {{ ref('fact_rating') }} r ON r.isbn = b.isbn
WHERE (
    SELECT COUNT(*) FROM {{ ref('fact_rating') }} ri
    WHERE ri.isbn = r.isbn
) >= 2
GROUP BY b.title
ORDER BY COUNT(r.rating_id) DESC