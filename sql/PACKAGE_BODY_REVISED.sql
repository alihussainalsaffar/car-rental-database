
CREATE OR REPLACE PACKAGE BODY pkg_rental_management AS

    PROCEDURE add_customer(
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

    PROCEDURE update_car_status(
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

    PROCEDURE rent_car(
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

    PROCEDURE return_car(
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

    FUNCTION calculate_rental_cost(p_rental_id IN NUMBER) RETURN NUMBER IS
        v_daily_rate NUMBER;
        v_days NUMBER;
        v_total_cost NUMBER;
        v_start_date DATE;
        v_end_date DATE;
    BEGIN
        SELECT r.rental_start_date, r.rental_end_date, c.daily_hire_rate
        INTO v_start_date, v_end_date, v_daily_rate
        FROM Car_Rental r
        JOIN Car c ON r.car_id = c.car_id
        WHERE r.rental_id = p_rental_id;

        v_days := v_end_date - v_start_date;
        IF v_days < 1 THEN
            v_days := 1;
        END IF;

        v_total_cost := v_days * v_daily_rate;
        RETURN v_total_cost;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
        WHEN OTHERS THEN
            RETURN NULL;
    END;

    FUNCTION get_customer_fullname(p_customer_id IN NUMBER) RETURN VARCHAR2 IS
        v_fullname VARCHAR2(100);
    BEGIN
        SELECT INITCAP(first_name) || ' ' || INITCAP(last_name)
        INTO v_fullname
        FROM Customer
        WHERE customer_id = p_customer_id;

        RETURN v_fullname;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN 'Unknown';
        WHEN OTHERS THEN
            RETURN 'Error';
    END;

    FUNCTION total_earnings_by_month(p_year IN NUMBER, p_month IN NUMBER) RETURN NUMBER IS
        v_total NUMBER := 0;
    BEGIN
        SELECT NVL(SUM((r.rental_end_date - r.rental_start_date) * c.daily_hire_rate), 0)
        INTO v_total
        FROM Car_Rental r
        JOIN Car c ON r.car_id = c.car_id
        WHERE EXTRACT(YEAR FROM r.rental_start_date) = p_year
        AND EXTRACT(MONTH FROM r.rental_start_date) = p_month;

        RETURN v_total;
    EXCEPTION
        WHEN OTHERS THEN
            RETURN 0;
    END;

    FUNCTION is_car_available(p_car_id IN NUMBER) RETURN BOOLEAN IS
        v_status VARCHAR2(20);
    BEGIN
        SELECT status INTO v_status FROM Car WHERE car_id = p_car_id;
        RETURN (v_status = 'Available');
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN FALSE;
        WHEN OTHERS THEN
            RETURN FALSE;
    END;

END pkg_rental_management;
/
