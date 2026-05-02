-- Insert Sample Guests
INSERT INTO guests (full_name, email, phone, id_type, id_number, address, city, country) VALUES
('Ahmed Hassan', 'ahmed@email.com', '03001234567', 'CNIC', '12345-1234567-1', '123 Main Street', 'Karachi', 'Pakistan'),
('Fatima Khan', 'fatima@email.com', '03021234568', 'CNIC', '12346-1234567-2', '456 North Avenue', 'Islamabad', 'Pakistan'),
('Muhammad Ali', 'ali@email.com', '03031234569', 'Passport', 'AB123456', '789 East Road', 'Lahore', 'Pakistan'),
('Sara Ahmed', 'sara@email.com', '03041234570', 'CNIC', '12347-1234567-3', '321 South Park', 'Multan', 'Pakistan'),
('Hassan Raza', 'hassan@email.com', '03051234571', 'Driving License', 'DL-2024-001', '654 West Lane', 'Peshawar', 'Pakistan'),
('Ayesha Malik', 'ayesha@email.com', '03061234572', 'CNIC', '12348-1234567-4', '987 Central Square', 'Rawalpindi', 'Pakistan');

-- Insert Sample Rooms
INSERT IGNORE INTO rooms (room_number, room_type, floor_number, price_per_night, capacity, status, description) VALUES
('101', 'Single', 1, 5000, 1, 'Available', 'Comfortable single room with all basic amenities'),
('102', 'Double', 1, 8000, 2, 'Available', 'Spacious double room with queen bed'),
('103', 'Suite', 2, 15000, 4, 'Available', 'Luxury suite with living area'),
('104', 'Deluxe', 2, 12000, 2, 'Available', 'Deluxe room with premium furnishings'),
('105', 'Single', 1, 5000, 1, 'Available', 'Single room with modern design'),
('201', 'Double', 2, 8000, 2, 'Available', 'Double room with city view');
