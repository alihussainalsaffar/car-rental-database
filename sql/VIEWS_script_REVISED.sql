
CREATE OR REPLACE VIEW vw_popular_car_model_by_location AS
SELECT
    l.location_id,
    l.city AS location_name,
    m.name AS model_name,
    COUNT(r.rental_id) AS total_rentals
FROM
    Car_Rental r
    JOIN Car c ON r.car_id = c.car_id
    JOIN Model m ON c.model_id = m.model_id
    JOIN Location l ON r.location_id = l.location_id
GROUP BY
    l.location_id, l.city, m.name
HAVING
    COUNT(r.rental_id) = (
        SELECT MAX(rental_count)
        FROM (
            SELECT COUNT(r2.rental_id) AS rental_count
            FROM Car_Rental r2
            JOIN Car c2 ON r2.car_id = c2.car_id
            JOIN Model m2 ON c2.model_id = m2.model_id
            WHERE r2.location_id = l.location_id
            GROUP BY m2.name
        )
    );

CREATE OR REPLACE VIEW vw_total_rentals_june_2022 AS
SELECT
    l.location_id,
    l.city AS location_name,
    NVL(SUM(
        (r.rental_end_date - r.rental_start_date) * c.daily_hire_rate
    ), 0) AS total_amount_earned
FROM
    Location l
    JOIN Car_Rental r ON l.location_id = r.location_id
    JOIN Car c ON r.car_id = c.car_id
WHERE
    r.rental_start_date >= TO_DATE('2022-06-01', 'YYYY-MM-DD')
    AND r.rental_start_date < TO_DATE('2022-07-01', 'YYYY-MM-DD')
GROUP BY
    l.location_id, l.city;

-- REVOKE INSERT, UPDATE, DELETE ON vw_total_rentals_june_2022 FROM PUBLIC;


desc car;