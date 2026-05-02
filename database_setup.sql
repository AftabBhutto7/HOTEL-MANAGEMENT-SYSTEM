-- ============================================
-- HOTEL MANAGEMENT SYSTEM - DATABASE SETUP
-- Run this in MySQL Workbench or phpMyAdmin
-- ============================================

CREATE DATABASE IF NOT EXISTS hotel_management;
USE hotel_management;

-- Users Table (Login/Signup)
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin', 'staff', 'receptionist') DEFAULT 'receptionist',
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

-- Rooms Table
CREATE TABLE IF NOT EXISTS rooms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10) UNIQUE NOT NULL,
    room_type ENUM('Single', 'Double', 'Suite', 'Deluxe', 'Presidential') NOT NULL,
    floor_number INT NOT NULL,
    price_per_night DECIMAL(10,2) NOT NULL,
    capacity INT NOT NULL DEFAULT 1,
    status ENUM('Available', 'Occupied', 'Maintenance', 'Reserved') DEFAULT 'Available',
    amenities TEXT,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Guests Table
CREATE TABLE IF NOT EXISTS guests (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20) NOT NULL,
    id_type ENUM('CNIC', 'Passport', 'Driving License') NOT NULL,
    id_number VARCHAR(50) NOT NULL,
    address TEXT,
    city VARCHAR(50),
    country VARCHAR(50) DEFAULT 'Pakistan',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Bookings Table
CREATE TABLE IF NOT EXISTS bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    booking_number VARCHAR(20) UNIQUE NOT NULL,
    guest_id INT NOT NULL,
    room_id INT NOT NULL,
    user_id INT NOT NULL,
    check_in_date DATE NOT NULL,
    check_out_date DATE NOT NULL,
    total_nights INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    advance_payment DECIMAL(10,2) DEFAULT 0,
    remaining_amount DECIMAL(10,2),
    status ENUM('Confirmed', 'Checked-In', 'Checked-Out', 'Cancelled') DEFAULT 'Confirmed',
    special_requests TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (guest_id) REFERENCES guests(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Services Table
CREATE TABLE IF NOT EXISTS services (
    id INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,
    category ENUM('Food', 'Laundry', 'Spa', 'Transport', 'Other') NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    description TEXT
);

-- Service Orders Table
CREATE TABLE IF NOT EXISTS service_orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT NOT NULL,
    service_id INT NOT NULL,
    quantity INT DEFAULT 1,
    total_price DECIMAL(10,2) NOT NULL,
    status ENUM('Pending', 'Completed', 'Cancelled') DEFAULT 'Pending',
    ordered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (booking_id) REFERENCES bookings(id),
    FOREIGN KEY (service_id) REFERENCES services(id)
);

-- Payments Table
CREATE TABLE IF NOT EXISTS payments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    booking_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method ENUM('Cash', 'Card', 'Bank Transfer', 'Online') DEFAULT 'Cash',
    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT,
    FOREIGN KEY (booking_id) REFERENCES bookings(id)
);

-- Staff Table
CREATE TABLE IF NOT EXISTS staff (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    designation VARCHAR(100) NOT NULL,
    department ENUM('Front Desk', 'Housekeeping', 'Restaurant', 'Security', 'Maintenance', 'Management') NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100),
    salary DECIMAL(10,2),
    join_date DATE,
    status ENUM('Active', 'Inactive') DEFAULT 'Active'
);

-- ============================================
-- INSERT DEFAULT ADMIN USER
-- Password: admin123 (plain text for demo - use hashed in production)
-- ============================================
INSERT INTO users (full_name, username, email, password, role)
VALUES ('Admin User', 'admin', 'admin@hotel.com', 'admin123', 'admin')
ON DUPLICATE KEY UPDATE id=id;

-- Insert Sample Rooms
INSERT INTO rooms (room_number, room_type, floor_number, price_per_night, capacity, amenities) VALUES
('101', 'Single', 1, 5000.00, 1, 'WiFi, TV, AC'),
('102', 'Single', 1, 5000.00, 1, 'WiFi, TV, AC'),
('201', 'Double', 2, 8000.00, 2, 'WiFi, TV, AC, Mini Bar'),
('202', 'Double', 2, 8000.00, 2, 'WiFi, TV, AC, Mini Bar'),
('301', 'Deluxe', 3, 12000.00, 2, 'WiFi, TV, AC, Mini Bar, Balcony'),
('401', 'Suite', 4, 20000.00, 4, 'WiFi, TV, AC, Mini Bar, Jacuzzi, Living Room'),
('501', 'Presidential', 5, 50000.00, 6, 'WiFi, TV, AC, Full Kitchen, Private Pool, Butler Service')
ON DUPLICATE KEY UPDATE id=id;

-- Insert Sample Services
INSERT INTO services (service_name, category, price, description) VALUES
('Breakfast Buffet', 'Food', 500.00, 'Full breakfast buffet per person'),
('Lunch', 'Food', 800.00, 'Set lunch menu'),
('Dinner', 'Food', 1200.00, 'Fine dining dinner'),
('Room Service', 'Food', 300.00, 'Room service delivery charge'),
('Laundry (per piece)', 'Laundry', 100.00, 'Laundry service per clothing item'),
('Dry Cleaning', 'Laundry', 300.00, 'Dry cleaning per item'),
('Spa Treatment', 'Spa', 3000.00, 'Full body spa treatment 60 min'),
('Airport Transfer', 'Transport', 2000.00, 'One way airport transfer'),
('City Tour', 'Transport', 5000.00, 'Full day city tour');

SELECT 'Database setup complete!' AS Status;
