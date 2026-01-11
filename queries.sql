CREATE TABLE Users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone_number int,
    user_role VARCHAR(10) 
        CHECK (user_role IN ('Admin', 'Customer')) 
        DEFAULT 'Customer'
);

CREATE TABLE Vehicles (
    id SERIAL PRIMARY KEY,
    vehicle_name VARCHAR(50) NOT NULL,
    type VARCHAR(10) 
        CHECK (type IN ('car', 'bike', 'truck')) 
        NOT NULL,
    model int,
    registration_number VARCHAR(20) UNIQUE NOT NULL,
    rental_price_per_day DECIMAL(10,2) NOT NULL,
    availability_status VARCHAR(15) 
        CHECK (availability_status IN ('available', 'rented', 'maintenance')) 
        DEFAULT 'available'
);

CREATE TABLE Bookings (
    id SERIAL PRIMARY KEY,
    user_id int NOT NULL,
    vehicle_id int NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    booking_status VARCHAR(15) 
        CHECK (booking_status IN ('pending', 'confirmed', 'completed', 'cancelled')) 
        DEFAULT 'pending',
    total_cost DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(id),
    FOREIGN KEY (vehicle_id) REFERENCES Vehicles(id)
);

-- insert into users
INSERT INTO Users (name, email, password, phone_number, user_role) VALUES
('John Smith', 'john.smith@email.com', 'password123', 1234567890, 'Customer'),
('Sarah Johnson', 'sarah.j@email.com', 'sarahpass', 1234567891, 'Customer'),
('Mike Brown', 'mike.brown@email.com', 'mikepass', 1234567892, 'Customer'),
('Admin User', 'admin@rental.com', 'adminpass', 1234567893, 'Admin'),
('Emma Wilson', 'emma.w@email.com', 'emmapass', 1234567894, 'Customer');

-- insert into vehicles
INSERT INTO Vehicles (vehicle_name, type, model, registration_number, rental_price_per_day, availability_status) VALUES
('Toyota Camry', 'car', 2023, 'DHK-1234', 50.00, 'available'),
('Honda Civic', 'car', 2022, 'DHK-5678', 45.00, 'rented'),
('Yamaha R15', 'bike', 2023, 'BIKE-001', 25.00, 'available'),
('Ford F-150', 'truck', 2022, 'TRK-101', 80.00, 'available'),
('Toyota Corolla', 'car', 2023, 'DHK-9012', 48.00, 'available'),
('Suzuki Hayabusa', 'bike', 2022, 'BIKE-002', 35.00, 'maintenance'),
('Tesla Model 3', 'car', 2023, 'DHK-3456', 90.00, 'available');

-- insert into bookings
INSERT INTO Bookings (user_id, vehicle_id, start_date, end_date, booking_status, total_cost) VALUES
(1, 1, '2024-01-10', '2024-01-15', 'completed', 250.00),
(2, 2, '2024-01-20', '2024-01-22', 'confirmed', 90.00),
(3, 1, '2024-02-01', '2024-02-05', 'completed', 200.00),
(1, 3, '2024-02-10', '2024-02-12', 'pending', 50.00),
(4, 5, '2024-02-15', '2024-02-17', 'confirmed', 96.00),
(1, 1, '2024-03-01', '2024-03-03', 'completed', 100.00),
(2, 1, '2024-03-05', '2024-03-07', 'confirmed', 100.00),
(1, 7, '2024-03-10', '2024-03-12', 'completed', 180.00);


-- Query 1: JOIN = Retrieve booking information along with: Customer name, Vehicle name (Concepts used: INNER JOIN)
SELECT b.*, u.name AS customer_name, v.vehicle_name
FROM Bookings as b
INNER JOIN Users as u ON b.user_id = u.id
INNER JOIN Vehicles as v ON b.vehicle_id = v.id;

-- Query 2: EXISTS = Find all vehicles that have never been booked.(Concepts used: NOT EXISTS)
SELECT *
FROM Vehicles as v
WHERE NOT EXISTS (
    SELECT 1
    FROM Bookings as b
    WHERE b.vehicle_id = v.id
);

-- Query 3: WHERE = Retrieve all available vehicles of a specific type (e.g. cars).(Concepts used: SELECT, WHERE)
SELECT *
FROM Vehicles
WHERE type = 'car' AND availability_status = 'available'

-- Query 4: GROUP BY and HAVING = Find the total number of bookings for each vehicle and display only those vehicles that have more than 2 bookings.(Concepts used: GROUP BY, HAVING, COUNT)
SELECT 
    vehicle_id,
    COUNT(*) AS total_bookings
FROM Bookings
GROUP BY vehicle_id
HAVING COUNT(*) > 2;
