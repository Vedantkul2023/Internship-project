CREATE DATABASE airline_reservation_system;
USE airline_reservation_system;

CREATE TABLE Airlines (
    airline_id INT PRIMARY KEY AUTO_INCREMENT,
    airline_name VARCHAR(100) NOT NULL,
    airline_code VARCHAR(10) UNIQUE NOT NULL,
    country VARCHAR(50)
);

CREATE TABLE Aircraft (
    aircraft_id INT PRIMARY KEY AUTO_INCREMENT,
    aircraft_model VARCHAR(50) NOT NULL,
    total_seats INT NOT NULL,
    airline_id INT,
    FOREIGN KEY (airline_id) REFERENCES Airlines(airline_id)
);

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    date_of_birth DATE,
    passport_number VARCHAR(20) UNIQUE,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Flights (
    flight_id INT PRIMARY KEY AUTO_INCREMENT,
    flight_number VARCHAR(10) NOT NULL,
    airline_id INT,
    aircraft_id INT,
    departure_airport VARCHAR(10) NOT NULL,
    arrival_airport VARCHAR(10) NOT NULL,
    departure_time DATETIME NOT NULL,
    arrival_time DATETIME NOT NULL,
    flight_status ENUM('Scheduled', 'Delayed', 'Cancelled', 'Completed') DEFAULT 'Scheduled',
    base_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (airline_id) REFERENCES Airlines(airline_id),
    FOREIGN KEY (aircraft_id) REFERENCES Aircraft(aircraft_id)
);

CREATE TABLE Seats (
    seat_id INT PRIMARY KEY AUTO_INCREMENT,
    aircraft_id INT,
    seat_number VARCHAR(5) NOT NULL,
    seat_class ENUM('Economy', 'Business', 'First') NOT NULL,
    is_available BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (aircraft_id) REFERENCES Aircraft(aircraft_id),
    UNIQUE KEY unique_seat (aircraft_id, seat_number)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_reference VARCHAR(10) UNIQUE NOT NULL,
    customer_id INT,
    flight_id INT,
    seat_id INT NULL,  -- Allow NULL for pending seat selection
    booking_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    booking_status ENUM('Confirmed', 'Pending', 'Cancelled') DEFAULT 'Pending',
    total_price DECIMAL(10,2) NOT NULL,
    payment_status ENUM('Paid', 'Pending', 'Refunded') DEFAULT 'Pending',
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (flight_id) REFERENCES Flights(flight_id),
    FOREIGN KEY (seat_id) REFERENCES Seats(seat_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT,
    payment_method ENUM('Credit Card', 'Debit Card', 'PayPal', 'Bank Transfer'),
    payment_amount DECIMAL(10,2) NOT NULL,
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payment_status ENUM('Success', 'Failed', 'Pending') DEFAULT 'Pending',
    transaction_id VARCHAR(50),
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id)
);

ALTER TABLE Flights 
ADD CONSTRAINT chk_departure_arrival CHECK (departure_time < arrival_time);

ALTER TABLE Bookings 
ADD CONSTRAINT chk_positive_price CHECK (total_price > 0);

CREATE INDEX idx_flight_departure ON Flights(departure_airport, departure_time);
CREATE INDEX idx_booking_customer ON Bookings(customer_id);
CREATE INDEX idx_booking_flight ON Bookings(flight_id);
CREATE INDEX idx_seats_aircraft ON Seats(aircraft_id);

INSERT INTO Airlines (airline_name, airline_code, country) VALUES
('Air India', 'AI', 'India'),
('IndiGo', '6E', 'India'),
('SpiceJet', 'SG', 'India'),
('Vistara', 'UK', 'India'),
('GoAir', 'G8', 'India'),
('AirAsia India', 'I5', 'India'),
('Alliance Air', '9I', 'India'),
('Jet Airways', '9W', 'India'),
('Emirates', 'EK', 'UAE'),
('Qatar Airways', 'QR', 'Qatar'),
('Singapore Airlines', 'SQ', 'Singapore'),
('Thai Airways', 'TG', 'Thailand'),
('Malaysia Airlines', 'MH', 'Malaysia'),
('Cathay Pacific', 'CX', 'Hong Kong'),
('Japan Airlines', 'JL', 'Japan'),
('All Nippon Airways', 'NH', 'Japan'),
('Korean Air', 'KE', 'South Korea'),
('China Eastern', 'MU', 'China'),
('Air China', 'CA', 'China'),
('China Southern', 'CZ', 'China'),
('British Airways', 'BA', 'United Kingdom'),
('Virgin Atlantic', 'VS', 'United Kingdom'),
('Lufthansa', 'LH', 'Germany'),
('KLM', 'KL', 'Netherlands'),
('Air France', 'AF', 'France'),
('Swiss International', 'LX', 'Switzerland'),
('Austrian Airlines', 'OS', 'Austria'),
('Turkish Airlines', 'TK', 'Turkey'),
('Etihad Airways', 'EY', 'UAE'),
('Oman Air', 'WY', 'Oman'),
('Saudi Arabian Airlines', 'SV', 'Saudi Arabia'),
('Ethiopian Airlines', 'ET', 'Ethiopia'),
('South African Airways', 'SA', 'South Africa'),
('Kenya Airways', 'KQ', 'Kenya'),
('American Airlines', 'AA', 'USA'),
('Delta Air Lines', 'DL', 'USA'),
('United Airlines', 'UA', 'USA'),
('Southwest Airlines', 'WN', 'USA'),
('JetBlue Airways', 'B6', 'USA'),
('Alaska Airlines', 'AS', 'USA'),
('Air Canada', 'AC', 'Canada'),
('WestJet', 'WS', 'Canada'),
('Aeromexico', 'AM', 'Mexico'),
('LATAM Airlines', 'LA', 'Chile'),
('Avianca', 'AV', 'Colombia'),
('Copa Airlines', 'CM', 'Panama'),
('Gol Linhas Aereas', 'G3', 'Brazil'),
('TAM Airlines', 'JJ', 'Brazil'),
('Qantas', 'QF', 'Australia'),
('Jetstar Airways', 'JQ', 'Australia'),
('Air New Zealand', 'NZ', 'New Zealand'),
('Fiji Airways', 'FJ', 'Fiji'),
('Philippine Airlines', 'PR', 'Philippines'),
('Cebu Pacific', '5J', 'Philippines'),
('Vietnam Airlines', 'VN', 'Vietnam'),
('Garuda Indonesia', 'GA', 'Indonesia'),
('Lion Air', 'JT', 'Indonesia'),
('AirAsia', 'AK', 'Malaysia'),
('Scoot', 'TR', 'Singapore'),
('Jetstar Asia', '3K', 'Singapore');

INSERT INTO Aircraft (aircraft_model, total_seats, airline_id) VALUES
('Boeing 737-800', 180, 1), ('Boeing 737-900', 189, 2), ('Boeing 787-8', 242, 3),
('Boeing 787-9', 290, 4), ('Boeing 777-200', 314, 5), ('Boeing 777-300', 396, 6),
('Boeing 747-8', 467, 7), ('Boeing 767-300', 218, 8), ('Airbus A320', 180, 9),
('Airbus A321', 236, 10), ('Airbus A330-200', 253, 11), ('Airbus A330-300', 295, 12),
('Airbus A340-300', 295, 13), ('Airbus A350-900', 315, 14), ('Airbus A380', 525, 15),
('Embraer E190', 114, 16), ('Embraer E175', 88, 17), ('ATR 72-600', 78, 18),
('Bombardier CRJ-900', 90, 19), ('McDonnell Douglas MD-80', 155, 20),
('Boeing 737-800', 180, 21), ('Boeing 737-900', 189, 22), ('Boeing 787-8', 242, 23),
('Boeing 787-9', 290, 24), ('Boeing 777-200', 314, 25), ('Boeing 777-300', 396, 26),
('Boeing 747-8', 467, 27), ('Boeing 767-300', 218, 28), ('Airbus A320', 180, 29),
('Airbus A321', 236, 30), ('Airbus A330-200', 253, 31), ('Airbus A330-300', 295, 32),
('Airbus A340-300', 295, 33), ('Airbus A350-900', 315, 34), ('Airbus A380', 525, 35),
('Embraer E190', 114, 36), ('Embraer E175', 88, 37), ('ATR 72-600', 78, 38),
('Bombardier CRJ-900', 90, 39), ('McDonnell Douglas MD-80', 155, 40),
('Boeing 737-800', 180, 41), ('Boeing 737-900', 189, 42), ('Boeing 787-8', 242, 43),
('Boeing 787-9', 290, 44), ('Boeing 777-200', 314, 45), ('Boeing 777-300', 396, 46),
('Boeing 747-8', 467, 47), ('Boeing 767-300', 218, 48), ('Airbus A320', 180, 49),
('Airbus A321', 236, 50), ('Airbus A330-200', 253, 51), ('Airbus A330-300', 295, 52),
('Airbus A340-300', 295, 53), ('Airbus A350-900', 315, 54), ('Airbus A380', 525, 55),
('Embraer E190', 114, 56), ('Embraer E175', 88, 57), ('ATR 72-600', 78, 58),
('Bombardier CRJ-900', 90, 59), ('McDonnell Douglas MD-80', 155, 60);

INSERT INTO Customers (first_name, last_name, email, phone, date_of_birth, passport_number) VALUES
('Rahul', 'Sharma', 'rahul.sharma@email.com', '+91-9876543210', '1990-05-15', 'A1234567'),
('Priya', 'Patel', 'priya.patel@email.com', '+91-9876543211', '1985-08-22', 'B2345678'),
('Amit', 'Kumar', 'amit.kumar@email.com', '+91-9876543212', '1992-03-10', 'C3456789'),
('Sunita', 'Singh', 'sunita.singh@email.com', '+91-9876543213', '1988-12-05', 'D4567890'),
('Rajesh', 'Gupta', 'rajesh.gupta@email.com', '+91-9876543214', '1987-07-18', 'E5678901'),
('Kavita', 'Agarwal', 'kavita.agarwal@email.com', '+91-9876543215', '1991-11-30', 'F6789012'),
('Sanjay', 'Jain', 'sanjay.jain@email.com', '+91-9876543216', '1986-04-25', 'G7890123'),
('Neha', 'Bansal', 'neha.bansal@email.com', '+91-9876543217', '1993-09-12', 'H8901234'),
('Vikash', 'Tiwari', 'vikash.tiwari@email.com', '+91-9876543218', '1989-02-08', 'I9012345'),
('Pooja', 'Mishra', 'pooja.mishra@email.com', '+91-9876543219', '1994-06-20', 'J0123456'),
('John', 'Smith', 'john.smith@email.com', '+1-5551234567', '1985-03-15', 'K1234567'),
('Emma', 'Johnson', 'emma.johnson@email.com', '+1-5551234568', '1990-07-22', 'L2345678'),
('Michael', 'Brown', 'michael.brown@email.com', '+1-5551234569', '1988-11-10', 'M3456789'),
('Sarah', 'Davis', 'sarah.davis@email.com', '+1-5551234570', '1987-12-05', 'N4567890'),
('David', 'Wilson', 'david.wilson@email.com', '+1-5551234571', '1991-01-18', 'O5678901'),
('Lisa', 'Miller', 'lisa.miller@email.com', '+1-5551234572', '1992-05-30', 'P6789012'),
('Robert', 'Garcia', 'robert.garcia@email.com', '+1-5551234573', '1986-08-25', 'Q7890123'),
('Jennifer', 'Martinez', 'jennifer.martinez@email.com', '+1-5551234574', '1989-04-12', 'R8901234'),
('William', 'Rodriguez', 'william.rodriguez@email.com', '+1-5551234575', '1993-10-08', 'S9012345'),
('Jessica', 'Lopez', 'jessica.lopez@email.com', '+1-5551234576', '1990-02-20', 'T0123456'),
('Ahmed', 'Hassan', 'ahmed.hassan@email.com', '+971-501234567', '1987-06-15', 'U1234567'),
('Fatima', 'Ali', 'fatima.ali@email.com', '+971-501234568', '1991-09-22', 'V2345678'),
('Omar', 'Abdullah', 'omar.abdullah@email.com', '+971-501234569', '1988-03-10', 'W3456789'),
('Aisha', 'Ibrahim', 'aisha.ibrahim@email.com', '+971-501234570', '1992-07-05', 'X4567890'),
('Ali', 'Mohamed', 'ali.mohamed@email.com', '+971-501234571', '1985-11-18', 'Y5678901'),
('Layla', 'Khalil', 'layla.khalil@email.com', '+971-501234572', '1990-01-30', 'Z6789012'),
('Hassan', 'Mahmoud', 'hassan.mahmoud@email.com', '+971-501234573', '1989-05-25', 'A7890123'),
('Zara', 'Youssef', 'zara.youssef@email.com', '+971-501234574', '1993-08-12', 'B8901234'),
('Ibrahim', 'Omar', 'ibrahim.omar@email.com', '+971-501234575', '1987-12-08', 'C9012345'),
('Nour', 'Khalil', 'nour.khalil@email.com', '+971-501234576', '1991-04-20', 'D0123456'),
('Chen', 'Li', 'chen.li@email.com', '+86-13812345678', '1988-02-15', 'E1234567'),
('Wang', 'Wei', 'wang.wei@email.com', '+86-13812345679', '1990-06-22', 'F2345678'),
('Zhang', 'Ming', 'zhang.ming@email.com', '+86-13812345680', '1987-10-10', 'G3456789'),
('Liu', 'Hua', 'liu.hua@email.com', '+86-13812345681', '1991-01-05', 'H4567890'),
('Yang', 'Jun', 'yang.jun@email.com', '+86-13812345682', '1989-05-18', 'I5678901'),
('Huang', 'Lei', 'huang.lei@email.com', '+86-13812345683', '1992-09-30', 'J6789012'),
('Zhao', 'Qiang', 'zhao.qiang@email.com', '+86-13812345684', '1986-03-25', 'K7890123'),
('Wu', 'Gang', 'wu.gang@email.com', '+86-13812345685', '1990-07-12', 'L8901234'),
('Zhou', 'Peng', 'zhou.peng@email.com', '+86-13812345686', '1988-11-08', 'M9012345'),
('Xu', 'Tao', 'xu.tao@email.com', '+86-13812345687', '1993-01-20', 'N0123456'),
('Hiroshi', 'Tanaka', 'hiroshi.tanaka@email.com', '+81-9012345678', '1987-04-15', 'O1234567'),
('Yuki', 'Suzuki', 'yuki.suzuki@email.com', '+81-9012345679', '1991-08-22', 'P2345678'),
('Takeshi', 'Sato', 'takeshi.sato@email.com', '+81-9012345680', '1989-12-10', 'Q3456789'),
('Sakura', 'Takahashi', 'sakura.takahashi@email.com', '+81-9012345681', '1992-02-05', 'R4567890'),
('Kenji', 'Watanabe', 'kenji.watanabe@email.com', '+81-9012345682', '1988-06-18', 'S5678901'),
('Akiko', 'Ito', 'akiko.ito@email.com', '+81-9012345683', '1990-10-30', 'T6789012'),
('Taro', 'Nakamura', 'taro.nakamura@email.com', '+81-9012345684', '1986-01-25', 'U7890123'),
('Hanako', 'Kobayashi', 'hanako.kobayashi@email.com', '+81-9012345685', '1991-05-12', 'V8901234'),
('Shinji', 'Saito', 'shinji.saito@email.com', '+81-9012345686', '1989-09-08', 'W9012345'),
('Miyuki', 'Yamamoto', 'miyuki.yamamoto@email.com', '+81-9012345687', '1993-03-20', 'X0123456'),
('Carlos', 'Garcia', 'carlos.garcia@email.com', '+52-5512345678', '1988-07-15', 'Y1234567'),
('Maria', 'Lopez', 'maria.lopez@email.com', '+52-5512345679', '1990-11-22', 'Z2345678'),
('Jose', 'Martinez', 'jose.martinez@email.com', '+52-5512345680', '1987-03-10', 'A3456789'),
('Ana', 'Rodriguez', 'ana.rodriguez@email.com', '+52-5512345681', '1991-07-05', 'B4567890'),
('Luis', 'Hernandez', 'luis.hernandez@email.com', '+52-5512345682', '1989-11-18', 'C5678901'),
('Sofia', 'Gonzalez', 'sofia.gonzalez@email.com', '+52-5512345683', '1992-01-30', 'D6789012'),
('Diego', 'Perez', 'diego.perez@email.com', '+52-5512345684', '1986-05-25', 'E7890123'),
('Carmen', 'Sanchez', 'carmen.sanchez@email.com', '+52-5512345685', '1990-09-12', 'F8901234'),
('Pablo', 'Ramirez', 'pablo.ramirez@email.com', '+52-5512345686', '1988-01-08', 'G9012345'),
('Isabel', 'Cruz', 'isabel.cruz@email.com', '+52-5512345687', '1993-05-20', 'H0123456');

INSERT INTO Flights (flight_number, airline_id, aircraft_id, departure_airport, arrival_airport, departure_time, arrival_time, base_price) VALUES
('AI101', 1, 1, 'DEL', 'BOM', '2025-08-26 06:00:00', '2025-08-26 08:30:00', 5500.00),
('6E202', 2, 2, 'BOM', 'BLR', '2025-08-26 10:15:00', '2025-08-26 11:45:00', 4200.00),
('SG303', 3, 3, 'DEL', 'MAA', '2025-08-26 14:30:00', '2025-08-26 17:00:00', 6800.00),
('UK404', 4, 4, 'BLR', 'DEL', '2025-08-26 20:45:00', '2025-08-26 23:15:00', 7200.00),
('G8505', 5, 5, 'CCU', 'HYD', '2025-08-26 09:30:00', '2025-08-26 12:00:00', 8150.00),
('I5606', 6, 6, 'HYD', 'AMD', '2025-08-26 15:45:00', '2025-08-26 17:30:00', 3500.00),
('9I707', 7, 7, 'AMD', 'COK', '2025-08-26 11:20:00', '2025-08-26 13:45:00', 4800.00),
('9W808', 8, 8, 'COK', 'GOI', '2025-08-26 16:30:00', '2025-08-26 17:45:00', 2800.00),
('EK909', 9, 9, 'DEL', 'DXB', '2025-08-26 02:30:00', '2025-08-26 06:45:00', 12500.00),
('QR010', 10, 10, 'BOM', 'DOH', '2025-08-26 04:15:00', '2025-08-26 07:30:00', 11800.00),
('SQ111', 11, 11, 'DEL', 'SIN', '2025-08-26 23:45:00', '2025-08-27 07:15:00', 15600.00),
('TG212', 12, 12, 'BLR', 'BKK', '2025-08-26 18:20:00', '2025-08-27 00:30:00', 13200.00),
('MH313', 13, 13, 'CCU', 'KUL', '2025-08-26 12:45:00', '2025-08-26 19:15:00', 14500.00),
('CX414', 14, 14, 'DEL', 'HKG', '2025-08-26 08:30:00', '2025-08-26 17:45:00', 16800.00),
('JL515', 15, 15, 'BOM', 'NRT', '2025-08-26 21:15:00', '2025-08-27 14:30:00', 22500.00),
('NH616', 16, 16, 'DEL', 'NRT', '2025-08-26 13:45:00', '2025-08-27 06:20:00', 21800.00),
('KE717', 17, 17, 'BLR', 'ICN', '2025-08-26 19:30:00', '2025-08-27 09:45:00', 18900.00),
('MU818', 18, 18, 'CCU', 'PVG', '2025-08-26 07:15:00', '2025-08-26 14:20:00', 17200.00),
('CA919', 19, 19, 'DEL', 'PEK', '2025-08-26 05:45:00', '2025-08-26 13:30:00', 16500.00),
('CZ020', 20, 20, 'BOM', 'CAN', '2025-08-26 22:30:00', '2025-08-27 06:45:00', 15800.00),
('BA121', 21, 21, 'DEL', 'LHR', '2025-08-26 01:45:00', '2025-08-26 07:15:00', 18500.00),
('VS222', 22, 22, 'BOM', 'LHR', '2025-08-26 03:20:00', '2025-08-26 08:45:00', 17900.00),
('LH323', 23, 23, 'DEL', 'FRA', '2025-08-26 14:15:00', '2025-08-26 19:30:00', 16200.00),
('KL424', 24, 24, 'BLR', 'AMS', '2025-08-26 20:45:00', '2025-08-27 02:15:00', 15700.00),
('AF525', 25, 25, 'CCU', 'CDG', '2025-08-26 11:30:00', '2025-08-26 17:45:00', 17800.00),
('LX626', 26, 26, 'DEL', 'ZUR', '2025-08-26 16:20:00', '2025-08-26 21:45:00', 16900.00),
('OS727', 27, 27, 'BOM', 'VIE', '2025-08-26 06:45:00', '2025-08-26 12:30:00', 15400.00),
('TK828', 28, 28, 'DEL', 'IST', '2025-08-26 12:15:00', '2025-08-26 16:45:00', 14200.00),
('EY929', 29, 29, 'BLR', 'AUH', '2025-08-26 09:30:00', '2025-08-26 12:15:00', 11900.00),
('WY030', 30, 30, 'CCU', 'MCT', '2025-08-26 17:45:00', '2025-08-26 21:30:00', 13500.00),
('SV131', 31, 31, 'DEL', 'RUH', '2025-08-26 04:30:00', '2025-08-26 08:15:00', 12800.00),
('ET232', 32, 32, 'BOM', 'ADD', '2025-08-26 23:15:00', '2025-08-27 04:45:00', 14600.00),
('SA333', 33, 33, 'DEL', 'JNB', '2025-08-26 18:30:00', '2025-08-27 05:20:00', 19500.00),
('KQ434', 34, 34, 'BLR', 'NBO', '2025-08-26 21:45:00', '2025-08-27 02:30:00', 16800.00),
('AA535', 35, 35, 'DEL', 'JFK', '2025-08-26 15:30:00', '2025-08-26 19:45:00', 25800.00),
('DL636', 36, 36, 'BOM', 'ATL', '2025-08-26 08:15:00', '2025-08-26 14:30:00', 24200.00),
('UA737', 37, 37, 'BLR', 'ORD', '2025-08-26 10:45:00', '2025-08-26 16:20:00', 23500.00),
('WN838', 38, 38, 'CCU', 'DEN', '2025-08-26 13:20:00', '2025-08-26 18:45:00', 22800.00),
('B6939', 39, 39, 'DEL', 'BOS', '2025-08-26 07:30:00', '2025-08-26 12:15:00', 24600.00),
('AS040', 40, 40, 'BOM', 'SEA', '2025-08-26 19:45:00', '2025-08-27 01:30:00', 25200.00),
('AC141', 41, 41, 'DEL', 'YYZ', '2025-08-26 05:15:00', '2025-08-26 09:45:00', 21500.00),
('WS242', 42, 42, 'BLR', 'YVR', '2025-08-26 22:30:00', '2025-08-27 03:15:00', 23800.00),
('AM343', 43, 43, 'CCU', 'MEX', '2025-08-26 16:45:00', '2025-08-26 23:20:00', 26500.00),
('LA444', 44, 44, 'DEL', 'SCL', '2025-08-26 12:30:00', '2025-08-27 02:45:00', 28900.00),
('AV545', 45, 45, 'BOM', 'BOG', '2025-08-26 20:15:00', '2025-08-27 08:30:00', 27200.00),
('CM646', 46, 46, 'BLR', 'PTY', '2025-08-26 14:45:00', '2025-08-27 01:20:00', 25800.00),
('G3747', 47, 47, 'CCU', 'GRU', '2025-08-26 06:30:00', '2025-08-26 18:45:00', 24500.00),
('JJ848', 48, 48, 'DEL', 'GIG', '2025-08-26 11:15:00', '2025-08-26 22:30:00', 26800.00),
('QF949', 49, 49, 'BOM', 'SYD', '2025-08-26 23:45:00', '2025-08-27 18:20:00', 22500.00),
('JQ050', 50, 50, 'BLR', 'MEL', '2025-08-26 17:30:00', '2025-08-27 11:15:00', 21800.00),
('NZ151', 51, 51, 'CCU', 'AKL', '2025-08-26 09:45:00', '2025-08-27 07:30:00', 26200.00),
('FJ252', 52, 52, 'DEL', 'NAN', '2025-08-26 21:20:00', '2025-08-27 14:45:00', 24900.00),
('PR353', 53, 53, 'BOM', 'MNL', '2025-08-26 13:30:00', '2025-08-26 21:15:00', 16800.00),
('5J454', 54, 54, 'BLR', 'CEB', '2025-08-26 18:15:00', '2025-08-27 01:45:00', 15200.00),
('VN555', 55, 55, 'CCU', 'SGN', '2025-08-26 08:45:00', '2025-08-26 13:30:00', 13500.00),
('GA656', 56, 56, 'DEL', 'CGK', '2025-08-26 15:20:00', '2025-08-26 22:45:00', 14800.00),
('JT757', 57, 57, 'BOM', 'DPS', '2025-08-26 10:30:00', '2025-08-26 17:15:00', 12900.00),
('AK858', 58, 58, 'BLR', 'KUL', '2025-08-26 19:45:00', '2025-08-27 01:30:00', 11500.00),
('TR959', 59, 59, 'CCU', 'SIN', '2025-08-26 07:15:00', '2025-08-26 12:45:00', 13800.00),
('3K060', 60, 60, 'DEL', 'SIN', '2025-08-26 04:30:00', '2025-08-26 10:15:00', 14200.00);

INSERT INTO Seats (seat_number, seat_class, aircraft_id) VALUES
('1A', 'First', 1), ('1B', 'First', 1), ('1C', 'First', 1), ('1D', 'First', 1),
('2A', 'First', 1), ('2B', 'First', 1), ('2C', 'First', 1), ('2D', 'First', 1),
('3A', 'Business', 1), ('3B', 'Business', 1), ('3C', 'Business', 1), ('3D', 'Business', 1),
('4A', 'Business', 1), ('4B', 'Business', 1), ('4C', 'Business', 1), ('4D', 'Business', 1),
('5A', 'Business', 1), ('5B', 'Business', 1), ('5C', 'Business', 1), ('5D', 'Business', 1),
('6A', 'Business', 1), ('6B', 'Business', 1), ('6C', 'Business', 1), ('6D', 'Business', 1),
('7A', 'Economy', 1), ('7B', 'Economy', 1), ('7C', 'Economy', 1), ('7D', 'Economy', 1), ('7E', 'Economy', 1), ('7F', 'Economy', 1),
('8A', 'Economy', 1), ('8B', 'Economy', 1), ('8C', 'Economy', 1), ('8D', 'Economy', 1), ('8E', 'Economy', 1), ('8F', 'Economy', 1),
('9A', 'Economy', 1), ('9B', 'Economy', 1), ('9C', 'Economy', 1), ('9D', 'Economy', 1), ('9E', 'Economy', 1), ('9F', 'Economy', 1),
('10A', 'Economy', 1), ('10B', 'Economy', 1), ('10C', 'Economy', 1), ('10D', 'Economy', 1), ('10E', 'Economy', 1), ('10F', 'Economy', 1),
('11A', 'Economy', 1), ('11B', 'Economy', 1), ('11C', 'Economy', 1), ('11D', 'Economy', 1), ('11E', 'Economy', 1), ('11F', 'Economy', 1),
('12A', 'Economy', 1), ('12B', 'Economy', 1), ('12C', 'Economy', 1), ('12D', 'Economy', 1), ('12E', 'Economy', 1), ('12F', 'Economy', 1),
('13A', 'Economy', 1), ('13B', 'Economy', 1), ('13C', 'Economy', 1), ('13D', 'Economy', 1), ('13E', 'Economy', 1), ('13F', 'Economy', 1),
('14A', 'Economy', 1), ('14B', 'Economy', 1), ('14C', 'Economy', 1), ('14D', 'Economy', 1), ('14E', 'Economy', 1), ('14F', 'Economy', 1),
('15A', 'Economy', 1), ('15B', 'Economy', 1), ('15C', 'Economy', 1), ('15D', 'Economy', 1), ('15E', 'Economy', 1), ('15F', 'Economy', 1),
('16A', 'Economy', 1), ('16B', 'Economy', 1), ('16C', 'Economy', 1), ('16D', 'Economy', 1), ('16E', 'Economy', 1), ('16F', 'Economy', 1),
('1A', 'First', 2), ('1B', 'First', 2), ('1C', 'First', 2), ('1D', 'First', 2),
('2A', 'First', 2), ('2B', 'First', 2), ('2C', 'First', 2), ('2D', 'First', 2),
('3A', 'Business', 2), ('3B', 'Business', 2), ('3C', 'Business', 2), ('3D', 'Business', 2),
('4A', 'Business', 2), ('4B', 'Business', 2), ('4C', 'Business', 2), ('4D', 'Business', 2),
('7A', 'Economy', 2), ('7B', 'Economy', 2), ('7C', 'Economy', 2), ('7D', 'Economy', 2), ('7E', 'Economy', 2), ('7F', 'Economy', 2),
('8A', 'Economy', 2), ('8B', 'Economy', 2), ('8C', 'Economy', 2), ('8D', 'Economy', 2), ('8E', 'Economy', 2), ('8F', 'Economy', 2),
('1A', 'First', 3), ('1B', 'First', 3), ('1C', 'First', 3), ('1D', 'First', 3),
('2A', 'First', 3), ('2B', 'First', 3), ('2C', 'First', 3), ('2D', 'First', 3),
('3A', 'Business', 3), ('3B', 'Business', 3), ('3C', 'Business', 3), ('3D', 'Business', 3),
('4A', 'Business', 3), ('4B', 'Business', 3), ('4C', 'Business', 3), ('4D', 'Business', 3),
('7A', 'Economy', 3), ('7B', 'Economy', 3), ('7C', 'Economy', 3), ('7D', 'Economy', 3), ('7E', 'Economy', 3), ('7F', 'Economy', 3),
('8A', 'Economy', 3), ('8B', 'Economy', 3), ('8C', 'Economy', 3), ('8D', 'Economy', 3), ('8E', 'Economy', 3), ('8F', 'Economy', 3);

INSERT INTO Bookings (booking_reference, customer_id, flight_id, seat_id, booking_status, total_price, payment_status) VALUES
('BK100ABC', 1, 1, 1, 'Confirmed', 5500.00, 'Paid'),
('BK101DEF', 2, 2, NULL, 'Pending', 4200.00, 'Pending'),
('BK102GHI', 3, 3, 25, 'Confirmed', 6800.00, 'Paid'),
('BK103JKL', 4, 4, NULL, 'Pending', 7200.00, 'Pending'),
('BK104MNO', 5, 5, 42, 'Confirmed', 8150.00, 'Paid'),
('BK105PQR', 6, 6, NULL, 'Cancelled', 3500.00, 'Refunded'),
('BK106STU', 7, 7, 58, 'Confirmed', 4800.00, 'Paid'),
('BK107VWX', 8, 8, NULL, 'Pending', 2800.00, 'Pending'),
('BK108YZA', 9, 9, 65, 'Confirmed', 12500.00, 'Paid'),
('BK109BCD', 10, 10, NULL, 'Pending', 11800.00, 'Pending'),
('BK110EFG', 11, 11, 5, 'Confirmed', 15600.00, 'Paid'),
('BK111HIJ', 12, 12, NULL, 'Cancelled', 13200.00, 'Refunded'),
('BK112KLM', 13, 13, 15, 'Confirmed', 14500.00, 'Paid'),
('BK113NOP', 14, 14, NULL, 'Pending', 16800.00, 'Pending'),
('BK114QRS', 15, 15, 20, 'Confirmed', 22500.00, 'Paid'),
('BK115TUV', 16, 16, NULL, 'Pending', 21800.00, 'Pending'),
('BK116WXY', 17, 17, 30, 'Confirmed', 18900.00, 'Paid'),
('BK117ZAB', 18, 18, NULL, 'Cancelled', 17200.00, 'Refunded'),
('BK118CDE', 19, 19, 35, 'Confirmed', 16500.00, 'Paid'),
('BK119FGH', 20, 20, NULL, 'Pending', 15800.00, 'Pending'),
('BK120IJK', 21, 21, 40, 'Confirmed', 18500.00, 'Paid'),
('BK121LMN', 22, 22, NULL, 'Pending', 17900.00, 'Pending'),
('BK122OPQ', 23, 23, 45, 'Confirmed', 16200.00, 'Paid'),
('BK123RST', 24, 24, NULL, 'Cancelled', 15700.00, 'Refunded'),
('BK124UVW', 25, 25, 50, 'Confirmed', 17800.00, 'Paid'),
('BK125XYZ', 26, 26, NULL, 'Pending', 16900.00, 'Pending'),
('BK126ABC', 27, 27, 55, 'Confirmed', 15400.00, 'Paid'),
('BK127DEF', 28, 28, NULL, 'Pending', 14200.00, 'Pending'),
('BK128GHI', 29, 29, 60, 'Confirmed', 11900.00, 'Paid'),
('BK129JKL', 30, 30, NULL, 'Cancelled', 13500.00, 'Refunded'),
('BK130MNO', 31, 31, 3, 'Confirmed', 12800.00, 'Paid'),
('BK131PQR', 32, 32, NULL, 'Pending', 14600.00, 'Pending'),
('BK132STU', 33, 33, 8, 'Confirmed', 19500.00, 'Paid'),
('BK133VWX', 34, 34, NULL, 'Pending', 16800.00, 'Pending'),
('BK134YZA', 35, 35, 13, 'Confirmed', 25800.00, 'Paid'),
('BK135BCD', 36, 36, NULL, 'Cancelled', 24200.00, 'Refunded'),
('BK136EFG', 37, 37, 18, 'Confirmed', 23500.00, 'Paid'),
('BK137HIJ', 38, 38, NULL, 'Pending', 22800.00, 'Pending'),
('BK138KLM', 39, 39, 23, 'Confirmed', 24600.00, 'Paid'),
('BK139NOP', 40, 40, NULL, 'Pending', 25200.00, 'Pending'),
('BK140QRS', 41, 41, 28, 'Confirmed', 21500.00, 'Paid'),
('BK141TUV', 42, 42, NULL, 'Cancelled', 23800.00, 'Refunded'),
('BK142WXY', 43, 43, 33, 'Confirmed', 26500.00, 'Paid'),
('BK143ZAB', 44, 44, NULL, 'Pending', 28900.00, 'Pending'),
('BK144CDE', 45, 45, 38, 'Confirmed', 27200.00, 'Paid'),
('BK145FGH', 46, 46, NULL, 'Pending', 25800.00, 'Pending'),
('BK146IJK', 47, 47, 43, 'Confirmed', 24500.00, 'Paid'),
('BK147LMN', 48, 48, NULL, 'Cancelled', 26800.00, 'Refunded'),
('BK148OPQ', 49, 49, 48, 'Confirmed', 22500.00, 'Paid'),
('BK149RST', 50, 50, NULL, 'Pending', 21800.00, 'Pending'),
('BK150UVW', 51, 51, 53, 'Confirmed', 26200.00, 'Paid'),
('BK151XYZ', 52, 52, NULL, 'Pending', 24900.00, 'Pending'),
('BK152ABC', 53, 53, 2, 'Confirmed', 16800.00, 'Paid'),
('BK153DEF', 54, 54, NULL, 'Cancelled', 15200.00, 'Refunded'),
('BK154GHI', 55, 55, 7, 'Confirmed', 13500.00, 'Paid'),
('BK155JKL', 56, 56, NULL, 'Pending', 14800.00, 'Pending'),
('BK156MNO', 57, 57, 12, 'Confirmed', 12900.00, 'Paid'),
('BK157PQR', 58, 58, NULL, 'Pending', 11500.00, 'Pending'),
('BK158STU', 59, 59, 17, 'Confirmed', 13800.00, 'Paid'),
('BK159VWX', 60, 60, NULL, 'Cancelled', 14200.00, 'Refunded');

INSERT INTO Payments (booking_id, payment_method, payment_amount, payment_status, transaction_id) VALUES
(1, 'Credit Card', 5500.00, 'Success', 'TXN001ABC123'),
(2, 'Debit Card', 4200.00, 'Pending', 'TXN002DEF456'),
(3, 'PayPal', 6800.00, 'Success', 'TXN003GHI789'),
(4, 'Bank Transfer', 7200.00, 'Pending', 'TXN004JKL012'),
(5, 'Credit Card', 8150.00, 'Success', 'TXN005MNO345'),
(6, 'Debit Card', 3500.00, 'Success', 'TXN006PQR678'),
(7, 'PayPal', 4800.00, 'Success', 'TXN007STU901'),
(8, 'Credit Card', 2800.00, 'Pending', 'TXN008VWX234'),
(9, 'Bank Transfer', 12500.00, 'Success', 'TXN009YZA567'),
(10, 'Debit Card', 11800.00, 'Pending', 'TXN010BCD890'),
(11, 'Credit Card', 15600.00, 'Success', 'TXN011EFG123'),
(12, 'PayPal', 13200.00, 'Failed', 'TXN012HIJ456'),
(13, 'Debit Card', 14500.00, 'Success', 'TXN013KLM789'),
(14, 'Bank Transfer', 16800.00, 'Pending', 'TXN014NOP012'),
(15, 'Credit Card', 22500.00, 'Success', 'TXN015QRS345'),
(16, 'PayPal', 21800.00, 'Pending', 'TXN016TUV678'),
(17, 'Debit Card', 18900.00, 'Success', 'TXN017WXY901'),
(18, 'Credit Card', 17200.00, 'Failed', 'TXN018ZAB234'),
(19, 'Bank Transfer', 16500.00, 'Success', 'TXN019CDE567'),
(20, 'PayPal', 15800.00, 'Pending', 'TXN020FGH890'),
(21, 'Credit Card', 18500.00, 'Success', 'TXN021IJK123'),
(22, 'Debit Card', 17900.00, 'Pending', 'TXN022LMN456'),
(23, 'PayPal', 16200.00, 'Success', 'TXN023OPQ789'),
(24, 'Bank Transfer', 15700.00, 'Failed', 'TXN024RST012'),
(25, 'Credit Card', 17800.00, 'Success', 'TXN025UVW345'),
(26, 'Debit Card', 16900.00, 'Pending', 'TXN026XYZ678'),
(27, 'PayPal', 15400.00, 'Success', 'TXN027ABC901'),
(28, 'Credit Card', 14200.00, 'Pending', 'TXN028DEF234'),
(29, 'Bank Transfer', 11900.00, 'Success', 'TXN029GHI567'),
(30, 'Debit Card', 13500.00, 'Failed', 'TXN030JKL890'),
(31, 'Credit Card', 12800.00, 'Success', 'TXN031MNO123'),
(32, 'PayPal', 14600.00, 'Pending', 'TXN032PQR456'),
(33, 'Debit Card', 19500.00, 'Success', 'TXN033STU789'),
(34, 'Bank Transfer', 16800.00, 'Pending', 'TXN034VWX012'),
(35, 'Credit Card', 25800.00, 'Success', 'TXN035YZA345'),
(36, 'PayPal', 24200.00, 'Failed', 'TXN036BCD678'),
(37, 'Debit Card', 23500.00, 'Success', 'TXN037EFG901'),
(38, 'Credit Card', 22800.00, 'Pending', 'TXN038HIJ234'),
(39, 'Bank Transfer', 24600.00, 'Success', 'TXN039KLM567'),
(40, 'PayPal', 25200.00, 'Pending', 'TXN040NOP890'),
(41, 'Credit Card', 21500.00, 'Success', 'TXN041QRS123'),
(42, 'Debit Card', 23800.00, 'Failed', 'TXN042TUV456'),
(43, 'PayPal', 26500.00, 'Success', 'TXN043WXY789'),
(44, 'Bank Transfer', 28900.00, 'Pending', 'TXN044ZAB012'),
(45, 'Credit Card', 27200.00, 'Success', 'TXN045CDE345'),
(46, 'Debit Card', 25800.00, 'Pending', 'TXN046FGH678'),
(47, 'PayPal', 24500.00, 'Success', 'TXN047IJK901'),
(48, 'Credit Card', 26800.00, 'Failed', 'TXN048LMN234'),
(49, 'Bank Transfer', 22500.00, 'Success', 'TXN049OPQ567'),
(50, 'Debit Card', 21800.00, 'Pending', 'TXN050RST890'),
(51, 'Credit Card', 26200.00, 'Success', 'TXN051UVW123'),
(52, 'PayPal', 24900.00, 'Pending', 'TXN052XYZ456'),
(53, 'Debit Card', 16800.00, 'Success', 'TXN053ABC789'),
(54, 'Bank Transfer', 15200.00, 'Failed', 'TXN054DEF012'),
(55, 'Credit Card', 13500.00, 'Success', 'TXN055GHI345'),
(56, 'PayPal', 14800.00, 'Pending', 'TXN056JKL678'),
(57, 'Debit Card', 12900.00, 'Success', 'TXN057MNO901'),
(58, 'Credit Card', 11500.00, 'Pending', 'TXN058PQR234'),
(59, 'Bank Transfer', 13800.00, 'Success', 'TXN059STU567'),
(60, 'PayPal', 14200.00, 'Failed', 'TXN060VWX890');

DELIMITER //
CREATE TRIGGER after_booking_insert
AFTER INSERT ON Bookings
FOR EACH ROW
BEGIN
    IF NEW.booking_status = 'Confirmed' AND NEW.seat_id IS NOT NULL THEN
        UPDATE Seats SET is_available = FALSE WHERE seat_id = NEW.seat_id;
    END IF;
END //

CREATE TRIGGER after_booking_update
AFTER UPDATE ON Bookings
FOR EACH ROW
BEGIN
    IF OLD.booking_status = 'Confirmed' AND NEW.booking_status = 'Cancelled' THEN
        UPDATE Seats SET is_available = TRUE WHERE seat_id = NEW.seat_id;
    END IF;
    IF OLD.booking_status != 'Confirmed' AND NEW.booking_status = 'Confirmed' AND NEW.seat_id IS NOT NULL THEN
        UPDATE Seats SET is_available = FALSE WHERE seat_id = NEW.seat_id;
    END IF;
END //

CREATE TRIGGER before_booking_insert
BEFORE INSERT ON Bookings
FOR EACH ROW
BEGIN
    IF NEW.booking_reference IS NULL OR NEW.booking_reference = '' THEN
        SET NEW.booking_reference = CONCAT('BK', LPAD(CONNECTION_ID(), 3, '0'), UPPER(SUBSTRING(MD5(RAND()), 1, 3)));
    END IF;
END //
DELIMITER ;

CREATE VIEW flight_availability AS
SELECT 
    f.flight_id,
    f.flight_number,
    a.airline_name,
    f.departure_airport,
    f.arrival_airport,
    f.departure_time,
    f.arrival_time,
    f.base_price,
    f.flight_status,
    ac.total_seats,
    COALESCE(booked.confirmed_bookings, 0) AS booked_seats,
    (ac.total_seats - COALESCE(booked.confirmed_bookings, 0)) AS available_seats
FROM Flights f
JOIN Airlines a ON f.airline_id = a.airline_id
JOIN Aircraft ac ON f.aircraft_id = ac.aircraft_id
LEFT JOIN (
    SELECT flight_id, COUNT(*) as confirmed_bookings
    FROM Bookings 
    WHERE booking_status = 'Confirmed'
    GROUP BY flight_id
) booked ON f.flight_id = booked.flight_id;

SELECT 
    f.flight_number,
    a.airline_name,
    f.departure_airport,
    f.arrival_airport,
    f.departure_time,
    f.arrival_time,
    f.base_price,
    (ac.total_seats - COALESCE(booked.booked_seats, 0)) AS available_seats
FROM Flights f
JOIN Airlines a ON f.airline_id = a.airline_id
JOIN Aircraft ac ON f.aircraft_id = ac.aircraft_id
LEFT JOIN (
    SELECT flight_id, COUNT(*) as booked_seats 
    FROM Bookings 
    WHERE booking_status = 'Confirmed' 
    GROUP BY flight_id
) booked ON f.flight_id = booked.flight_id
WHERE f.departure_airport = 'DEL' 
    AND f.arrival_airport = 'BOM'
    AND DATE(f.departure_time) = '2025-08-26'
    AND f.flight_status = 'Scheduled';

SELECT 
    s.seat_number,
    s.seat_class,
    CASE 
        WHEN b.booking_id IS NOT NULL THEN 'Occupied'
        ELSE 'Available'
    END AS seat_status
FROM Seats s
JOIN Aircraft ac ON s.aircraft_id = ac.aircraft_id
JOIN Flights f ON ac.aircraft_id = f.aircraft_id
LEFT JOIN Bookings b ON s.seat_id = b.seat_id AND b.booking_status = 'Confirmed'
WHERE f.flight_id = 1
ORDER BY s.seat_class, s.seat_number;

SELECT 
    b.booking_reference,
    f.flight_number,
    a.airline_name,
    f.departure_airport,
    f.arrival_airport,
    f.departure_time,
    b.booking_status,
    b.total_price,
    b.payment_status
FROM Bookings b
JOIN Flights f ON b.flight_id = f.flight_id
JOIN Airlines a ON f.airline_id = a.airline_id
WHERE b.customer_id = 1
ORDER BY b.booking_date DESC;

SELECT 
    DATE(b.booking_date) AS booking_date,
    a.airline_name,
    f.flight_number,
    COUNT(*) AS total_bookings,
    SUM(CASE WHEN b.booking_status = 'Confirmed' THEN 1 ELSE 0 END) AS confirmed_bookings,
    SUM(CASE WHEN b.booking_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_bookings,
    SUM(CASE WHEN b.payment_status = 'Paid' THEN b.total_price ELSE 0 END) AS total_revenue,
    AVG(b.total_price) AS average_ticket_price
FROM Bookings b
JOIN Flights f ON b.flight_id = f.flight_id
JOIN Airlines a ON f.airline_id = a.airline_id
GROUP BY DATE(b.booking_date), a.airline_name, f.flight_number
ORDER BY booking_date DESC, total_revenue DESC;

DELIMITER //
CREATE PROCEDURE CancelBooking(IN booking_ref VARCHAR(10))
BEGIN
    DECLARE booking_exists INT DEFAULT 0;
    
    SELECT COUNT(*) INTO booking_exists 
    FROM Bookings 
    WHERE booking_reference = booking_ref AND booking_status = 'Confirmed';
    
    IF booking_exists > 0 THEN
        UPDATE Bookings 
        SET booking_status = 'Cancelled', payment_status = 'Refunded'
        WHERE booking_reference = booking_ref;
        
        SELECT 'Booking cancelled successfully' AS message;
    ELSE
        SELECT 'Booking not found or already cancelled' AS message;
    END IF;
END //
DELIMITER ;

