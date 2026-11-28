SELECT
    TRIM(employeeid)::INT AS    employee_id,
    TRIM(lastname) AS           last_name,
    TRIM(firstname) AS          first_name,
    TRIM(birthdate)::DATE AS    birth_date,
    TRIM(photo) AS              photo,
    TRIM(notes) AS              notes
FROM {{ source('bronze', 'employees') }}