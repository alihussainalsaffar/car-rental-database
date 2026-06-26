
-- Manufacturer (using sequence)
INSERT INTO Manufacturer (Manufacturer_ID, Name) VALUES (seq_manufacturer_id.NEXTVAL, 'Toyota');
INSERT INTO Manufacturer (Manufacturer_ID, Name) VALUES (seq_manufacturer_id.NEXTVAL, 'Nissan');
INSERT INTO Manufacturer (Manufacturer_ID, Name) VALUES (seq_manufacturer_id.NEXTVAL, 'Ford');
INSERT INTO Manufacturer (Manufacturer_ID, Name) VALUES (seq_manufacturer_id.NEXTVAL, 'Honda');
INSERT INTO Manufacturer (Manufacturer_ID, Name) VALUES (seq_manufacturer_id.NEXTVAL, 'Chevrolet');

-- Model (using sequence for Model_ID, manually assign known Manufacturer_IDs if tracked)
INSERT INTO Model (Model_ID, Manufacturer_ID, Name, Engine_Size)
VALUES (seq_model_id.NEXTVAL, 1, 'Corolla', '1.8L');
INSERT INTO Model (Model_ID, Manufacturer_ID, Name, Engine_Size)
VALUES (seq_model_id.NEXTVAL, 1, 'Camry', '2.5L');
INSERT INTO Model (Model_ID, Manufacturer_ID, Name, Engine_Size)
VALUES (seq_model_id.NEXTVAL, 2, 'Micra', '1.0L');
INSERT INTO Model (Model_ID, Manufacturer_ID, Name, Engine_Size)
VALUES (seq_model_id.NEXTVAL, 2, 'Maxima', '3.5L');
INSERT INTO Model (Model_ID, Manufacturer_ID, Name, Engine_Size)
VALUES (seq_model_id.NEXTVAL, 3, 'Focus', '2.0L');

-- Car Category (no sequence needed)
INSERT INTO Car_Category (Category_Code, Description) VALUES ('ECO', 'Economy');
INSERT INTO Car_Category (Category_Code, Description) VALUES ('LUX', 'Luxury');
INSERT INTO Car_Category (Category_Code, Description) VALUES ('SUV', 'Sport Utility Vehicle');

-- Car (using sequence for Car_ID, known Model_IDs assumed)
INSERT INTO Car (Car_ID, Model_ID, Registration_Plate, Registration_Due_Date, Year_Manufactured, Color, Current_Mileage, Daily_Hire_Rate, Daily_Late_Return_Penalty, Status, Category_Code)
VALUES (seq_car_id.NEXTVAL, 1, 'BHR123', TO_DATE('2025-12-31','YYYY-MM-DD'), 2022, 'White', 15000, 20, 2, 'Available', 'ECO');
INSERT INTO Car (Car_ID, Model_ID, Registration_Plate, Registration_Due_Date, Year_Manufactured, Color, Current_Mileage, Daily_Hire_Rate, Daily_Late_Return_Penalty, Status, Category_Code)
VALUES (seq_car_id.NEXTVAL, 2, 'BHR456', TO_DATE('2025-11-30','YYYY-MM-DD'), 2021, 'Black', 22000, 30, 3, 'Available', 'LUX');
INSERT INTO Car (Car_ID, Model_ID, Registration_Plate, Registration_Due_Date, Year_Manufactured, Color, Current_Mileage, Daily_Hire_Rate, Daily_Late_Return_Penalty, Status, Category_Code)
VALUES (seq_car_id.NEXTVAL, 3, 'BHR789', TO_DATE('2025-10-31','YYYY-MM-DD'), 2023, 'Red', 10000, 15, 1.5, 'Available', 'ECO');
INSERT INTO Car (Car_ID, Model_ID, Registration_Plate, Registration_Due_Date, Year_Manufactured, Color, Current_Mileage, Daily_Hire_Rate, Daily_Late_Return_Penalty, Status, Category_Code)
VALUES (seq_car_id.NEXTVAL, 4, 'BHR321', TO_DATE('2025-09-30','YYYY-MM-DD'), 2022, 'Blue', 18000, 28, 2.8, 'Available', 'LUX');
INSERT INTO Car (Car_ID, Model_ID, Registration_Plate, Registration_Due_Date, Year_Manufactured, Color, Current_Mileage, Daily_Hire_Rate, Daily_Late_Return_Penalty, Status, Category_Code)
VALUES (seq_car_id.NEXTVAL, 5, 'BHR654', TO_DATE('2025-08-31','YYYY-MM-DD'), 2020, 'Silver', 25000, 25, 2.5, 'Available', 'SUV');


-- Location (use sequence for Location_ID)
INSERT INTO Location (Location_ID, Address_Block, City, Phone_Number)
VALUES (seq_location_id.NEXTVAL, 'Block 101, Road 5', 'Manama', '17123101');
INSERT INTO Location (Location_ID, Address_Block, City, Phone_Number)
VALUES (seq_location_id.NEXTVAL, 'Block 202, Avenue 2', 'Riffa', '17123102');
INSERT INTO Location (Location_ID, Address_Block, City, Phone_Number)
VALUES (seq_location_id.NEXTVAL, 'Block 303, Road 9', 'Muharraq', '17123103');
INSERT INTO Location (Location_ID, Address_Block, City, Phone_Number)
VALUES (seq_location_id.NEXTVAL, 'Block 404, Street 1', 'Isa Town', '17123104');
INSERT INTO Location (Location_ID, Address_Block, City, Phone_Number)
VALUES (seq_location_id.NEXTVAL, 'Block 505, Avenue 6', 'Budaiya', '17123105');

-- Customer (use sequence for Customer_ID)
INSERT INTO Customer (Customer_ID, First_Name, Last_Name, Phone_Number, Address_Block, Address_City, Email, CPR_Passport)
VALUES (seq_customer_id.NEXTVAL, 'Ahmed', 'Khalid', '39001122', 'Flat 1, Road 10', 'Manama', 'ahmed.k@example.com', 'CPR111111');
INSERT INTO Customer (Customer_ID, First_Name, Last_Name, Phone_Number, Address_Block, Address_City, Email, CPR_Passport)
VALUES (seq_customer_id.NEXTVAL, 'Sara', 'Ali', '36003344', 'Villa 5, Road 20', 'Riffa', 'sara.a@example.com', 'CPR222222');
INSERT INTO Customer (Customer_ID, First_Name, Last_Name, Phone_Number, Address_Block, Address_City, Email, CPR_Passport)
VALUES (seq_customer_id.NEXTVAL, 'John', 'Doe', '34005566', 'House 3, Street 6', 'Muharraq', 'john.d@example.com', 'CPR333333');
INSERT INTO Customer (Customer_ID, First_Name, Last_Name, Phone_Number, Address_Block, Address_City, Email, CPR_Passport)
VALUES (seq_customer_id.NEXTVAL, 'Layla', 'Hassan', '37007788', 'Flat 9, Road 12', 'Isa Town', 'layla.h@example.com', 'CPR444444');
INSERT INTO Customer (Customer_ID, First_Name, Last_Name, Phone_Number, Address_Block, Address_City, Email, CPR_Passport)
VALUES (seq_customer_id.NEXTVAL, 'Omar', 'Salman', '35009900', 'Building 10, Ave 8', 'Budaiya', 'omar.s@example.com', 'CPR555555');

-- Car_Rental (use sequence for Rental_ID)
INSERT INTO Car_Rental (Rental_ID, Customer_ID, Car_ID, Rental_Start_Date, Rental_End_Date, Rental_Cost, Status, Location_ID)
VALUES (seq_rental_id.NEXTVAL, 1, 1, TO_DATE('2022-06-01','YYYY-MM-DD'), TO_DATE('2022-06-03','YYYY-MM-DD'), 40, 'Completed', 1);
INSERT INTO Car_Rental (Rental_ID, Customer_ID, Car_ID, Rental_Start_Date, Rental_End_Date, Rental_Cost, Status, Location_ID)
VALUES (seq_rental_id.NEXTVAL, 2, 1, TO_DATE('2022-06-05','YYYY-MM-DD'), TO_DATE('2022-06-06','YYYY-MM-DD'), 20, 'Completed', 2);
INSERT INTO Car_Rental (Rental_ID, Customer_ID, Car_ID, Rental_Start_Date, Rental_End_Date, Rental_Cost, Status, Location_ID)
VALUES (seq_rental_id.NEXTVAL, 3, 1, TO_DATE('2022-06-07','YYYY-MM-DD'), TO_DATE('2022-06-10','YYYY-MM-DD'), 80, 'Completed', 3);
INSERT INTO Car_Rental (Rental_ID, Customer_ID, Car_ID, Rental_Start_Date, Rental_End_Date, Rental_Cost, Status, Location_ID)
VALUES (seq_rental_id.NEXTVAL, 4, 1, TO_DATE('2022-06-11','YYYY-MM-DD'), TO_DATE('2022-06-13','YYYY-MM-DD'), 60, 'Completed', 4);
INSERT INTO Car_Rental (Rental_ID, Customer_ID, Car_ID, Rental_Start_Date, Rental_End_Date, Rental_Cost, Status, Location_ID)
VALUES (seq_rental_id.NEXTVAL, 5, 1, TO_DATE('2022-06-15','YYYY-MM-DD'), TO_DATE('2022-06-16','YYYY-MM-DD'), 40, 'Completed', 5);
INSERT INTO Car_Rental (Rental_ID, Customer_ID, Car_ID, Rental_Start_Date, Rental_End_Date, Rental_Cost, Status, Location_ID)
VALUES (seq_rental_id.NEXTVAL, 1, 1, TO_DATE('2022-06-18','YYYY-MM-DD'), TO_DATE('2022-06-20','YYYY-MM-DD'), 60, 'Completed', 1);
INSERT INTO Car_Rental (Rental_ID, Customer_ID, Car_ID, Rental_Start_Date, Rental_End_Date, Rental_Cost, Status, Location_ID)
VALUES (seq_rental_id.NEXTVAL, 2, 2, TO_DATE('2022-06-03','YYYY-MM-DD'), TO_DATE('2022-06-05','YYYY-MM-DD'), 60, 'Completed', 2);
INSERT INTO Car_Rental (Rental_ID, Customer_ID, Car_ID, Rental_Start_Date, Rental_End_Date, Rental_Cost, Status, Location_ID)
VALUES (seq_rental_id.NEXTVAL, 3, 2, TO_DATE('2022-05-12','YYYY-MM-DD'), TO_DATE('2022-05-14','YYYY-MM-DD'), 60, 'Completed', 3);
INSERT INTO Car_Rental (Rental_ID, Customer_ID, Car_ID, Rental_Start_Date, Rental_End_Date, Rental_Cost, Status, Location_ID)
VALUES (seq_rental_id.NEXTVAL, 4, 2, TO_DATE('2022-07-01','YYYY-MM-DD'), TO_DATE('2022-07-03','YYYY-MM-DD'), 60, 'Completed', 4);
INSERT INTO Car_Rental (Rental_ID, Customer_ID, Car_ID, Rental_Start_Date, Rental_End_Date, Rental_Cost, Status, Location_ID)
VALUES (seq_rental_id.NEXTVAL, 5, 3, TO_DATE('2022-06-04','YYYY-MM-DD'), TO_DATE('2022-06-06','YYYY-MM-DD'), 30, 'Completed', 5);
INSERT INTO Car_Rental (Rental_ID, Customer_ID, Car_ID, Rental_Start_Date, Rental_End_Date, Rental_Cost, Status, Location_ID)
VALUES (seq_rental_id.NEXTVAL, 1, 3, TO_DATE('2022-04-11','YYYY-MM-DD'), TO_DATE('2022-04-13','YYYY-MM-DD'), 30, 'Completed', 1);
INSERT INTO Car_Rental (Rental_ID, Customer_ID, Car_ID, Rental_Start_Date, Rental_End_Date, Rental_Cost, Status, Location_ID)
VALUES (seq_rental_id.NEXTVAL, 2, 3, TO_DATE('2022-06-14','YYYY-MM-DD'), TO_DATE('2022-06-16','YYYY-MM-DD'), 30, 'Completed', 2);
INSERT INTO Car_Rental (Rental_ID, Customer_ID, Car_ID, Rental_Start_Date, Rental_End_Date, Rental_Cost, Status, Location_ID)
VALUES (seq_rental_id.NEXTVAL, 3, 4, TO_DATE('2022-06-17','YYYY-MM-DD'), TO_DATE('2022-06-18','YYYY-MM-DD'), 56, 'Completed', 3);
INSERT INTO Car_Rental (Rental_ID, Customer_ID, Car_ID, Rental_Start_Date, Rental_End_Date, Rental_Cost, Status, Location_ID)
VALUES (seq_rental_id.NEXTVAL, 4, 4, TO_DATE('2022-03-18','YYYY-MM-DD'), TO_DATE('2022-03-20','YYYY-MM-DD'), 56, 'Completed', 4);
INSERT INTO Car_Rental (Rental_ID, Customer_ID, Car_ID, Rental_Start_Date, Rental_End_Date, Rental_Cost, Status, Location_ID)
VALUES (seq_rental_id.NEXTVAL, 5, 4, TO_DATE('2022-06-21','YYYY-MM-DD'), TO_DATE('2022-06-23','YYYY-MM-DD'), 56, 'Completed', 5);
INSERT INTO Car_Rental (Rental_ID, Customer_ID, Car_ID, Rental_Start_Date, Rental_End_Date, Rental_Cost, Status, Location_ID)
VALUES (seq_rental_id.NEXTVAL, 1, 5, TO_DATE('2022-06-22','YYYY-MM-DD'), TO_DATE('2022-06-24','YYYY-MM-DD'), 50, 'Completed', 1);
INSERT INTO Car_Rental (Rental_ID, Customer_ID, Car_ID, Rental_Start_Date, Rental_End_Date, Rental_Cost, Status, Location_ID)
VALUES (seq_rental_id.NEXTVAL, 2, 5, TO_DATE('2022-06-25','YYYY-MM-DD'), TO_DATE('2022-06-26','YYYY-MM-DD'), 50, 'Completed', 2);
INSERT INTO Car_Rental (Rental_ID, Customer_ID, Car_ID, Rental_Start_Date, Rental_End_Date, Rental_Cost, Status, Location_ID)
VALUES (seq_rental_id.NEXTVAL, 3, 5, TO_DATE('2022-02-28','YYYY-MM-DD'), TO_DATE('2022-03-01','YYYY-MM-DD'), 50, 'Completed', 3);
INSERT INTO Car_Rental (Rental_ID, Customer_ID, Car_ID, Rental_Start_Date, Rental_End_Date, Rental_Cost, Status, Location_ID)
VALUES (seq_rental_id.NEXTVAL, 4, 2, TO_DATE('2022-06-27','YYYY-MM-DD'), TO_DATE('2022-06-28','YYYY-MM-DD'), 60, 'Completed', 4);
INSERT INTO Car_Rental (Rental_ID, Customer_ID, Car_ID, Rental_Start_Date, Rental_End_Date, Rental_Cost, Status, Location_ID)
VALUES (seq_rental_id.NEXTVAL, 5, 3, TO_DATE('2022-06-29','YYYY-MM-DD'), TO_DATE('2022-06-30','YYYY-MM-DD'), 30, 'Completed', 5);


-- Extra_Equipment (use sequence for Equipment_ID)
INSERT INTO Extra_Equipment (Equipment_ID, Description, Daily_Rental_Price, Quantity_In_Stock)
VALUES (seq_extra_equipment_id.NEXTVAL, 'Child Seat', 5.00, 10);
INSERT INTO Extra_Equipment (Equipment_ID, Description, Daily_Rental_Price, Quantity_In_Stock)
VALUES (seq_extra_equipment_id.NEXTVAL, 'GPS Unit', 7.50, 8);
INSERT INTO Extra_Equipment (Equipment_ID, Description, Daily_Rental_Price, Quantity_In_Stock)
VALUES (seq_extra_equipment_id.NEXTVAL, 'WiFi Hotspot', 10.00, 5);
INSERT INTO Extra_Equipment (Equipment_ID, Description, Daily_Rental_Price, Quantity_In_Stock)
VALUES (seq_extra_equipment_id.NEXTVAL, 'Roof Rack', 6.00, 6);
INSERT INTO Extra_Equipment (Equipment_ID, Description, Daily_Rental_Price, Quantity_In_Stock)
VALUES (seq_extra_equipment_id.NEXTVAL, 'Snow Chains', 4.50, 7);

-- Extra_Equipment_Rental (foreign key references: Rental_ID and Equipment_ID must exist)
INSERT INTO Extra_Equipment_Rental (Rental_ID, Equipment_ID, Quantity) VALUES (1, 1, 1);
INSERT INTO Extra_Equipment_Rental (Rental_ID, Equipment_ID, Quantity) VALUES (2, 2, 1);
INSERT INTO Extra_Equipment_Rental (Rental_ID, Equipment_ID, Quantity) VALUES (3, 3, 2);
INSERT INTO Extra_Equipment_Rental (Rental_ID, Equipment_ID, Quantity) VALUES (4, 1, 1);
INSERT INTO Extra_Equipment_Rental (Rental_ID, Equipment_ID, Quantity) VALUES (5, 2, 1);
INSERT INTO Extra_Equipment_Rental (Rental_ID, Equipment_ID, Quantity) VALUES (6, 4, 1);
INSERT INTO Extra_Equipment_Rental (Rental_ID, Equipment_ID, Quantity) VALUES (7, 5, 1);
INSERT INTO Extra_Equipment_Rental (Rental_ID, Equipment_ID, Quantity) VALUES (8, 1, 1);
INSERT INTO Extra_Equipment_Rental (Rental_ID, Equipment_ID, Quantity) VALUES (9, 2, 1);
INSERT INTO Extra_Equipment_Rental (Rental_ID, Equipment_ID, Quantity) VALUES (10, 3, 1);
INSERT INTO Extra_Equipment_Rental (Rental_ID, Equipment_ID, Quantity) VALUES (11, 1, 1);
INSERT INTO Extra_Equipment_Rental (Rental_ID, Equipment_ID, Quantity) VALUES (12, 2, 1);
INSERT INTO Extra_Equipment_Rental (Rental_ID, Equipment_ID, Quantity) VALUES (13, 3, 1);
INSERT INTO Extra_Equipment_Rental (Rental_ID, Equipment_ID, Quantity) VALUES (14, 4, 1);
INSERT INTO Extra_Equipment_Rental (Rental_ID, Equipment_ID, Quantity) VALUES (15, 5, 1);
INSERT INTO Extra_Equipment_Rental (Rental_ID, Equipment_ID, Quantity) VALUES (16, 1, 1);
INSERT INTO Extra_Equipment_Rental (Rental_ID, Equipment_ID, Quantity) VALUES (17, 2, 1);
INSERT INTO Extra_Equipment_Rental (Rental_ID, Equipment_ID, Quantity) VALUES (18, 3, 1);
INSERT INTO Extra_Equipment_Rental (Rental_ID, Equipment_ID, Quantity) VALUES (19, 4, 1);
INSERT INTO Extra_Equipment_Rental (Rental_ID, Equipment_ID, Quantity) VALUES (20, 5, 1);

