
-- Trigger 1: BEFORE INSERT on Car to enforce penalty constraint
CREATE OR REPLACE TRIGGER trg_check_penalty_limit
BEFORE INSERT ON Car
FOR EACH ROW
BEGIN
    IF :NEW.daily_late_return_penalty > 0.1 * :NEW.daily_hire_rate THEN
        RAISE_APPLICATION_ERROR(-20001, 'Late return penalty exceeds 10% of daily hire rate.');
    END IF;
END;
/

-- Trigger 2: AFTER UPDATE on Car_Rental to mark car as available when rental is completed
CREATE OR REPLACE TRIGGER trg_car_status_on_completion
AFTER UPDATE OF status ON Car_Rental
FOR EACH ROW
WHEN (NEW.status = 'Completed')
BEGIN
    UPDATE Car
    SET status = 'Available'
    WHERE car_id = :NEW.car_id;
END;
/

-- Trigger 3: BEFORE DELETE on Customer to block deletion if active rentals exist
CREATE OR REPLACE TRIGGER trg_block_customer_deletion
BEFORE DELETE ON Customer
FOR EACH ROW
DECLARE
    active_rentals NUMBER;
BEGIN
    SELECT COUNT(*) INTO active_rentals
    FROM Car_Rental
    WHERE customer_id = :OLD.customer_id AND status IN ('Confirmed', 'On-going');

    IF active_rentals > 0 THEN
        RAISE_APPLICATION_ERROR(-20002, 'Customer has active rentals. Deletion not allowed.');
    END IF;
END;
/
