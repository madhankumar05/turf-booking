USE turf_booking_system;

CREATE TABLE turfs (
    turf_id INT PRIMARY KEY AUTO_INCREMENT,
    turf_name VARCHAR(100) NOT NULL,
    address VARCHAR(255),
    phone_no BIGINT,
    owner_name VARCHAR(100),
    slot_count INT,
    price INT
);

CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_candidate VARCHAR(100) NOT NULL,
    turf_id INT NOT NULL,
    booking_date DATE NOT NULL,
    slot INT NOT NULL,
    FOREIGN KEY (turf_id) REFERENCES turfs(turf_id)
);
INSERT INTO turfs (turf_name, address, phone_no, owner_name, slot_count, price)
VALUES 
('Green Turf', '123 Main Street', 9876543210, 'John Doe', 8, 500),
('Sports Arena', '456 Stadium Road', 9876543220, 'Jane Smith', 10, 700);

