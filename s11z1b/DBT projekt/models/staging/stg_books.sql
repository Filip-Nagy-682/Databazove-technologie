SELECT
    TRIM(isbn)::VARCHAR(30)         AS isbn,
    TRIM(title)::VARCHAR(255)       AS title,
    TRIM(author)::VARCHAR(255)      AS author,
    TRIM(year)::INT                 AS year,
    TRIM(publisher)::VARCHAR(255)   AS publisher
from {{ source('bronze', 'books') }}