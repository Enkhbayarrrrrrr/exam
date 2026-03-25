CREATE DATABASE airport_db;
USE airport_db;


CREATE TABLE aircrafts (
    aircraft_id INT PRIMARY KEY AUTO_INCREMENT,
    model_name VARCHAR(100) NOT NULL,
    capacity INT NOT NULL CHECK (capacity > 0),
    registration_number VARCHAR(20) UNIQUE NOT NULL
);


CREATE TABLE passengers (
    passenger_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    passport_number VARCHAR(20) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE
);


CREATE TABLE flights (
    flight_id INT PRIMARY KEY AUTO_INCREMENT,
    flight_number VARCHAR(10) UNIQUE NOT NULL,
    departure_airport VARCHAR(100) NOT NULL,
    arrival_airport VARCHAR(100) NOT NULL,
    departure_time DATETIME NOT NULL,
    aircraft_id INT,
    FOREIGN KEY (aircraft_id) REFERENCES aircrafts(aircraft_id)
);


CREATE TABLE tickets (
    ticket_id INT PRIMARY KEY AUTO_INCREMENT,
    ticket_number VARCHAR(20) UNIQUE NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    passenger_id INT NOT NULL,
    flight_id INT NOT NULL,
    FOREIGN KEY (passenger_id) REFERENCES passengers(passenger_id),
    FOREIGN KEY (flight_id) REFERENCES flights(flight_id)
);

INSERT INTO aircrafts (model_name, capacity, registration_number) VALUES 
('Boeing 737', 150, 'JU-1011'),
('Airbus A320', 180, 'JU-1022');


INSERT INTO passengers (first_name, last_name, passport_number) VALUES 
('Бат', 'Болд', 'E1234567'),
('Сараа', 'Тулга', 'E7654321'),
('Дорж', 'Гэрэл', 'E9988776');


INSERT INTO flights (flight_number, departure_airport, arrival_airport, departure_time, aircraft_id) VALUES 
('OM101', 'Ulaanbaatar', 'Seoul', '2024-05-20 08:00:00', 1),
('OM202', 'Ulaanbaatar', 'Tokyo', '2024-05-21 12:00:00', 2);


INSERT INTO tickets (ticket_number, price, passenger_id, flight_id) VALUES 
('T-001', 500.00, 1, 1),
('T-002', 600.00, 2, 1),
('T-003', 700.00, 1, 2);

SELECT p.first_name, p.last_name, f.flight_number, a.model_name
FROM tickets t
JOIN passengers p ON t.passenger_id = p.passenger_id
JOIN flights f ON t.flight_id = f.flight_id
JOIN aircrafts a ON f.aircraft_id = a.aircraft_id;


SELECT f.flight_number, COUNT(t.ticket_id) AS passenger_count
FROM flights f
LEFT JOIN tickets t ON f.flight_id = t.flight_id
GROUP BY f.flight_id;


SELECT flight_number FROM flights 
WHERE flight_id = (SELECT flight_id FROM tickets GROUP BY flight_id ORDER BY COUNT(*) DESC LIMIT 1);


SELECT p.first_name, p.last_name, COUNT(t.ticket_id) as trips
FROM passengers p
JOIN tickets t ON p.passenger_id = t.passenger_id
GROUP BY p.passenger_id
HAVING trips >= 2;
-- Admin үүсгэх
CREATE USER 'admin_user'@'localhost' IDENTIFIED BY 'StrongPass123!';
GRANT ALL PRIVILEGES ON airport_db.* TO 'admin_user'@'localhost';


CREATE USER 'report_user'@'localhost' IDENTIFIED BY 'ReportPass456!';
GRANT SELECT ON airport_db.* TO 'report_user'@'localhost';


SHOW GRANTS FOR 'admin_user'@'localhost';
SHOW GRANTS FOR 'report_user'@'localhost';