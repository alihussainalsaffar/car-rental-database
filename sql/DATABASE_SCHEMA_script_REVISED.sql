
BEGIN
    EXECUTE IMMEDIATE 'DROP TABLE Extra_Equipment_Rental';
    EXECUTE IMMEDIATE 'DROP TABLE Car_Rental';
    EXECUTE IMMEDIATE 'DROP TABLE Extra_Equipment';
    EXECUTE IMMEDIATE 'DROP TABLE Car';
    EXECUTE IMMEDIATE 'DROP TABLE Model';
    EXECUTE IMMEDIATE 'DROP TABLE Manufacturer';
    EXECUTE IMMEDIATE 'DROP TABLE Customer';
    EXECUTE IMMEDIATE 'DROP TABLE Location';
    EXECUTE IMMEDIATE 'DROP TABLE Car_Category';
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/

CREATE TABLE Manufacturer (
    manufacturer_id NUMBER PRIMARY KEY,
    name VARCHAR2(50) NOT NULL UNIQUE
);

CREATE TABLE Model (
    model_id NUMBER PRIMARY KEY,
    manufacturer_id NUMBER NOT NULL,
    name VARCHAR2(50) NOT NULL,
    engine_size VARCHAR2(10),
    CONSTRAINT fk_model_manufacturer FOREIGN KEY (manufacturer_id) REFERENCES Manufacturer(manufacturer_id)
);

CREATE TABLE Car_Category (
    category_code VARCHAR2(3) PRIMARY KEY,
    description VARCHAR2(50) NOT NULL
);

CREATE TABLE Car (
    car_id NUMBER PRIMARY KEY,
    model_id NUMBER NOT NULL,
    registration_plate VARCHAR2(15) UNIQUE NOT NULL,
    registration_due_date DATE,
    year_manufactured NUMBER(4),
    color VARCHAR2(20),
    current_mileage NUMBER,
    daily_hire_rate NUMBER(10,2),
    daily_late_return_penalty NUMBER(10,2),
    status VARCHAR2(20) CHECK (status IN ('Available', 'Rented', 'Under Maintenance')),
    category_code VARCHAR2(3) NOT NULL,
    CONSTRAINT fk_car_model FOREIGN KEY (model_id) REFERENCES Model(model_id),
    CONSTRAINT fk_car_category FOREIGN KEY (category_code) REFERENCES Car_Category(category_code)
);

CREATE TABLE Customer (
    customer_id NUMBER PRIMARY KEY,
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    phone_number VARCHAR2(20),
    address_block VARCHAR2(100),
    address_city VARCHAR2(50),
    email VARCHAR2(100),
    cpr_passport VARCHAR2(20) UNIQUE NOT NULL
);

CREATE TABLE Location (
    location_id NUMBER PRIMARY KEY,
    address_block VARCHAR2(100),
    city VARCHAR2(50),
    phone_number VARCHAR2(20)
);

CREATE TABLE Car_Rental (
    rental_id NUMBER PRIMARY KEY,
    customer_id NUMBER NOT NULL,
    car_id NUMBER NOT NULL,
    rental_start_date DATE NOT NULL,
    rental_end_date DATE NOT NULL,
    rental_cost NUMBER(10,2),
    status VARCHAR2(20) CHECK (status IN ('Confirmed', 'On-going', 'Cancelled', 'Completed')),
    location_id NUMBER NOT NULL,
    CONSTRAINT fk_rental_customer FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    CONSTRAINT fk_rental_car FOREIGN KEY (car_id) REFERENCES Car(car_id),
    CONSTRAINT fk_rental_location FOREIGN KEY (location_id) REFERENCES Location(location_id)
);

CREATE TABLE Extra_Equipment (
    equipment_id NUMBER PRIMARY KEY,
    description VARCHAR2(100),
    daily_rental_price NUMBER(10,2),
    quantity_in_stock NUMBER
);

CREATE TABLE Extra_Equipment_Rental (
    rental_id NUMBER,
    equipment_id NUMBER,
    quantity NUMBER,
    CONSTRAINT pk_extra_equipment_rental PRIMARY KEY (rental_id, equipment_id),
    CONSTRAINT fk_eer_rental FOREIGN KEY (rental_id) REFERENCES Car_Rental(rental_id),
    CONSTRAINT fk_eer_equipment FOREIGN KEY (equipment_id) REFERENCES Extra_Equipment(equipment_id)
);
