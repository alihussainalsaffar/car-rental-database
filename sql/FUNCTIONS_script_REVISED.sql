
-- Function 1: Calculate Rental Cost
CREATE OR REPLACE FUNCTION calculate_rental_cost(p_rental_id IN NUMBER) RETURN NUMBER IS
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
/

-- Function 2: Get Full Name of Customer
CREATE OR REPLACE FUNCTION get_customer_fullname(p_customer_id IN NUMBER) RETURN VARCHAR2 IS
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
/

-- Function 3: Check Car Availability
CREATE OR REPLACE FUNCTION is_car_available(p_car_id IN NUMBER) RETURN BOOLEAN IS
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
/

-- Function 4: Calculate Total Earnings in Given Month/Year
CREATE OR REPLACE FUNCTION total_earnings_by_month(p_year IN NUMBER, p_month IN NUMBER) RETURN NUMBER IS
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
/
