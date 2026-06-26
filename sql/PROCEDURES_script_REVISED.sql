
-- Procedure 1: Add a new customer
CREATE OR REPLACE PROCEDURE add_customer(
    p_first_name IN VARCHAR2,
    p_last_name IN VARCHAR2,
    p_phone IN VARCHAR2,
    p_address_block IN VARCHAR2,
    p_city IN VARCHAR2,
    p_email IN VARCHAR2,
    p_cpr IN VARCHAR2
) IS
BEGIN
    INSERT INTO Customer (
        customer_id, first_name, last_name, phone_number, address_block, address_city, email, cpr_passport
    ) VALUES (
        seq_customer_id.NEXTVAL, INITCAP(p_first_name), INITCAP(p_last_name), p_phone, p_address_block, p_city, p_email, p_cpr
    );
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/

-- Procedure 2: Update the status of a car
CREATE OR REPLACE PROCEDURE update_car_status(
    p_car_id IN NUMBER,
    p_status IN VARCHAR2
) IS
BEGIN
    UPDATE Car SET status = p_status WHERE car_id = p_car_id;
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/

-- Procedure 3: Rent a car
CREATE OR REPLACE PROCEDURE rent_car(
    p_customer_id IN NUMBER,
    p_car_id IN NUMBER,
    p_start_date IN DATE,
    p_end_date IN DATE
) IS
BEGIN
    INSERT INTO Car_Rental (
        rental_id, customer_id, car_id, rental_start_date, rental_end_date, rental_cost, status, location_id
    ) VALUES (
        seq_rental_id.NEXTVAL, p_customer_id, p_car_id, p_start_date, p_end_date,
        (p_end_date - p_start_date) * (SELECT daily_hire_rate FROM Car WHERE car_id = p_car_id),
        'Confirmed',
        (SELECT location_id FROM Car_Rental WHERE car_id = p_car_id AND ROWNUM = 1)
    );
    UPDATE Car SET status = 'Rented' WHERE car_id = p_car_id;
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/

-- Procedure 4: Return a car
CREATE OR REPLACE PROCEDURE return_car(
    p_rental_id IN NUMBER
) IS
    v_car_id NUMBER;
BEGIN
    SELECT car_id INTO v_car_id FROM Car_Rental WHERE rental_id = p_rental_id;
    UPDATE Car_Rental SET status = 'Completed' WHERE rental_id = p_rental_id;
    UPDATE Car SET status = 'Available' WHERE car_id = v_car_id;
    COMMIT;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        NULL;
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/
