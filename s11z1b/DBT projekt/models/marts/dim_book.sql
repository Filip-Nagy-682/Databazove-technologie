SELECT
    b.isbn      AS isbn,
    b.title     AS title,
    b.author    AS author,
    b.year      AS release_year,
    b.publisher AS publisher
FROM {{ ref('stg_books') }} b