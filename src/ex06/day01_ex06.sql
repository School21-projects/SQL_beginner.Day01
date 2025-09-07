SELECT visit_date AS action_date,
    name AS person_name
FROM person_visits
    INNER JOIN person ON person_visits.person_id = person.id
WHERE (visit_date, person_id) IN (
        SELECT order_date,
            person_id
        FROM person_order
    )
ORDER BY action_date,
    person_name DESC;