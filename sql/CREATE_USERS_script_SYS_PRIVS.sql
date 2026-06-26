CREATE USER general_user IDENTIFIED BY GenPass123;
CREATE USER read_only_user IDENTIFIED BY ReadPass123;

GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW, CREATE SEQUENCE, CREATE PROCEDURE, CREATE TRIGGER TO general_user;
GRANT CREATE SESSION TO read_only_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON manufacturer TO general_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON model TO general_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON car_category TO general_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON car TO general_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer TO general_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON location TO general_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON car_rental TO general_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON extra_equipment TO general_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON extra_equipment_rental TO general_user;

GRANT SELECT ON vw_popular_car_model_by_location TO read_only_user;
GRANT SELECT ON vw_total_rentals_june_2022 TO read_only_user;