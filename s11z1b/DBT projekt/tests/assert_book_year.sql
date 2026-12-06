SELECT isbn, year
FROM {{ ref('stg_books') }}
WHERE year < 0