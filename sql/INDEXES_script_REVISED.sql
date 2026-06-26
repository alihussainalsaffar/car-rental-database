CREATE INDEX idx_car_status ON Car(status);
CREATE INDEX idx_customer_name ON Customer(last_name, first_name);
CREATE INDEX idx_model_name ON Model(name);
CREATE INDEX idx_rental_status_startdate ON Car_Rental(status, rental_start_date);
CREATE INDEX idx_rental_location ON Car_Rental(location_id);