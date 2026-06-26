
CREATE OR REPLACE PACKAGE pkg_rental_management AS
    PROCEDURE add_customer(
        p_first_name IN VARCHAR2,
        p_last_name IN VARCHAR2,
        p_phone IN VARCHAR2,
        p_address_block IN VARCHAR2,
        p_city IN VARCHAR2,
        p_email IN VARCHAR2,
        p_cpr IN VARCHAR2
    );

    PROCEDURE update_car_status(
        p_car_id IN NUMBER,
        p_status IN VARCHAR2
    );

    PROCEDURE rent_car(
        p_customer_id IN NUMBER,
        p_car_id IN NUMBER,
        p_start_date IN DATE,
        p_end_date IN DATE
    );

    PROCEDURE return_car(
        p_rental_id IN NUMBER
    );

    FUNCTION calculate_rental_cost(p_rental_id IN NUMBER) RETURN NUMBER;

    FUNCTION get_customer_fullname(p_customer_id IN NUMBER) RETURN VARCHAR2;

    FUNCTION total_earnings_by_month(p_year IN NUMBER, p_month IN NUMBER) RETURN NUMBER;

    FUNCTION is_car_available(p_car_id IN NUMBER) RETURN BOOLEAN;
END pkg_rental_management;
/
