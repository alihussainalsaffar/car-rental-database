
-- Anonymous Block: Using Procedures
DECLARE
    v_car_id NUMBER := 1;
    v_is_available BOOLEAN;
BEGIN
    -- Customer ID 3 is 'John Doe' from sample data with CPR 'CPR333333'
    v_is_available := is_car_available(v_car_id);
    IF v_is_available THEN
        update_car_status(v_car_id, 'Rented');
        rent_car(3, v_car_id, SYSDATE, SYSDATE + 3);
        return_car(3);
        DBMS_OUTPUT.PUT_LINE('Procedures executed successfully.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Car ' || v_car_id || ' is not available. Skipping rent_car.');
    END IF;
END;
/

-- Anonymous Block: Using Functions
DECLARE
    v_cost NUMBER;
    v_name VARCHAR2(100);
    v_available BOOLEAN;
    v_earnings NUMBER;
BEGIN
    v_cost := calculate_rental_cost(1);
    DBMS_OUTPUT.PUT_LINE('Rental Cost: ' || v_cost);

    v_name := get_customer_fullname(1);
    DBMS_OUTPUT.PUT_LINE('Customer Name: ' || v_name);

    v_available := is_car_available(1);
    IF v_available THEN
        DBMS_OUTPUT.PUT_LINE('Car is available.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Car is NOT available.');
    END IF;

    v_earnings := total_earnings_by_month(2022, 6);
    DBMS_OUTPUT.PUT_LINE('Total Earnings (June 2022): ' || v_earnings);
END;
/

-- Anonymous Block: Using Package Methods
DECLARE
    v_total NUMBER;
    v_car_id NUMBER := 2;
    v_available BOOLEAN;
BEGIN
    -- Customer ID 2 is 'Sara Ali' from sample data with CPR 'CPR222222'
    v_available := pkg_rental_management.is_car_available(v_car_id);
    IF v_available THEN
        pkg_rental_management.update_car_status(v_car_id, 'Under Maintenance');
        v_total := pkg_rental_management.calculate_rental_cost(2);
        DBMS_OUTPUT.PUT_LINE('Package Rental Cost: ' || v_total);
    ELSE
        DBMS_OUTPUT.PUT_LINE('Car ' || v_car_id || ' is not available for update.');
    END IF;
END;
/
