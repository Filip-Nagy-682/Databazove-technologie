SELECT
    TRIM(isbn)::VARCHAR(30)     AS isbn,
    TRIM(user_id)::INT          AS user_id,
    TRIM(rating)::INT           AS rating,
    TRIM(datetime)::TIMESTAMP   AS date_time
FROM {{ source('bronze', 'ratings') }}