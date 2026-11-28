SELECT
    e.employee_id   AS employee_id,
    e.first_name    AS first_name,
    e.last_name     AS last_name
FROM {{ ref('stg_employees') }} e
ORDER BY e.employee_id