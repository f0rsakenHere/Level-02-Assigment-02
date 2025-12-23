-- 1. Create the Tables

CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    role VARCHAR(50),
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    password VARCHAR(100),
    phone VARCHAR(20)
);

CREATE TABLE Vehicles (
    vehicle_id INT PRIMARY KEY,
    name VARCHAR(100),
    type VARCHAR(50),
    model VARCHAR(100),
    registration_number VARCHAR(50) UNIQUE,
    rental_price DECIMAL(10, 2),
    status VARCHAR(50)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    user_id INT,
    vehicle_id INT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    total_cost DECIMAL(10, 2),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (vehicle_id) REFERENCES Vehicles(vehicle_id)
);

-- 2. Insert the Sample

INSERT INTO Users VALUES 
(1, 'Customer', 'Alice', 'alice@example.com', 'pass1', '1234567890'),
(2, 'Admin', 'Bob', 'bob@example.com', 'pass2', '0987654321'),
(3, 'Customer', 'Charlie', 'charlie@example.com', 'pass3', '1122334455');

INSERT INTO Vehicles VALUES 
(1, 'Toyota Corolla', 'car', '2022', 'ABC-123', 50, 'available'),
(2, 'Honda Civic', 'car', '2021', 'DEF-456', 60, 'rented'),
(3, 'Yamaha R15', 'bike', '2023', 'GHI-789', 30, 'available'),
(4, 'Ford F-150', 'truck', '2020', 'JKL-012', 100, 'maintenance');

-- Query 1: JOIN — Retrieve booking info with customer name and vehicle name

SELECT b.booking_id,
       u.name AS customer_name,
       v.name AS vehicle_name,
       b.start_date,
       b.end_date,
       b.status
FROM Bookings b
INNER JOIN Users u ON b.user_id = u.user_id
INNER JOIN Vehicles v ON b.vehicle_id = v.vehicle_id
ORDER BY b.booking_id;

-- Query 2: NOT EXISTS — Find vehicles never booked

SELECT v.*
FROM Vehicles v
WHERE NOT EXISTS (
  SELECT 1 FROM Bookings b WHERE b.vehicle_id = v.vehicle_id
);

-- Query 3: WHERE — Retrieve available vehicles of a specific type (e.g., 'car')

SELECT *
FROM Vehicles
WHERE type = 'car' AND status = 'available';

-- Query 4: GROUP BY & HAVING — Vehicles with more than 2 bookings

SELECT v.name AS vehicle_name,
       COUNT(b.booking_id) AS total_bookings
FROM Vehicles v
JOIN Bookings b ON v.vehicle_id = b.vehicle_id
GROUP BY v.name
HAVING COUNT(b.booking_id) > 2;

INSERT INTO Bookings VALUES 
(1, 1, 2, '2023-10-01', '2023-10-05', 'completed', 240),
(2, 1, 2, '2023-11-01', '2023-11-03', 'completed', 120),
(3, 3, 2, '2023-12-01', '2023-12-02', 'confirmed', 60),
(4, 1, 1, '2023-12-10', '2023-12-12', 'pending', 100);