CREATE DATABASE hotel_booking_system;

USE hotel_booking_system;

-- creating hotels table

CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_name VARCHAR(100) NOT NULL,
    hotel_type VARCHAR(50) NOT NULL,
    owner_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15) UNIQUE,
    address VARCHAR(255) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state VARCHAR(50) NOT NULL,
    country VARCHAR(50) NOT NULL,
    pincode VARCHAR(10),
    star_rating INT CHECK (star_rating BETWEEN 1 AND 5),
    check_in_time TIME,
    check_out_time TIME,
    total_rooms INT,
    gst_number VARCHAR(30),
    status VARCHAR(30) DEFAULT 'Open',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- creating rooms table

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_id INT NOT NULL,
    room_number VARCHAR(10) NOT NULL,
    room_type VARCHAR(50) NOT NULL,
    floor_number INT,
    bed_type VARCHAR(30),
    occupancy INT,
    price_per_night DECIMAL(10,2) NOT NULL,
    room_size DECIMAL(8,2),
    air_conditioned BOOLEAN DEFAULT FALSE,
    wifi_available BOOLEAN DEFAULT FALSE,
    tv_available BOOLEAN DEFAULT FALSE,
    room_status VARCHAR(30) DEFAULT 'Available',

    CONSTRAINT fk_rooms_hotels
    FOREIGN KEY (hotel_id)
    REFERENCES Hotels(hotel_id),

    CHECK (price_per_night > 0),
    UNIQUE (hotel_id, room_number)
);

-- creating customers table

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15) UNIQUE,
    password VARCHAR(255) NOT NULL,
    gender VARCHAR(15),
    date_of_birth DATE,
    address VARCHAR(255),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    pincode VARCHAR(10),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    account_status VARCHAR(20) DEFAULT 'Active'
);

-- creating booking table

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    hotel_id INT NOT NULL,
    room_id INT NOT NULL,
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    check_in_date DATE NOT NULL,
    check_out_date DATE NOT NULL,
    adults INT NOT NULL,
    children INT DEFAULT 0,
    total_nights INT,
    room_charge DECIMAL(10,2),
    tax_amount DECIMAL(10,2),
    discount DECIMAL(10,2) DEFAULT 0,
    total_amount DECIMAL(10,2),
    booking_status VARCHAR(30) DEFAULT 'Pending',

    CONSTRAINT fk_bookings_customers
    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id),

    CONSTRAINT fk_bookings_hotels
    FOREIGN KEY (hotel_id)
    REFERENCES Hotels(hotel_id),

    CONSTRAINT fk_bookings_rooms
    FOREIGN KEY (room_id)
    REFERENCES Rooms(room_id),

    CHECK (check_out_date > check_in_date),
    CHECK (adults > 0),
    CHECK (children >= 0)
);

-- creating payments table

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT NOT NULL UNIQUE,
    payment_method VARCHAR(30),
    transaction_id VARCHAR(100) UNIQUE,
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(10,2) NOT NULL,
    payment_status VARCHAR(20) DEFAULT 'Pending',
    refund_amount DECIMAL(10,2) DEFAULT 0,

    CONSTRAINT fk_payments_bookings
    FOREIGN KEY (booking_id)
    REFERENCES Bookings(booking_id),

    CHECK (amount >= 0),
    CHECK (refund_amount >= 0)
);

-- creating employees table

CREATE TABLE Employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    designation VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15) UNIQUE,
    salary DECIMAL(10,2),
    joining_date DATE,
    shift VARCHAR(20),
    department VARCHAR(50),
    employee_status VARCHAR(20) DEFAULT 'Active',

    CONSTRAINT fk_employees_hotels
    FOREIGN KEY (hotel_id)
    REFERENCES Hotels(hotel_id)
);

-- creating services table

CREATE TABLE Services (
    service_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_id INT NOT NULL,
    service_name VARCHAR(100) NOT NULL,
    description TEXT,
    service_charge DECIMAL(10,2) DEFAULT 0,
    availability VARCHAR(20) DEFAULT 'Available',

    CONSTRAINT fk_services_hotels
    FOREIGN KEY (hotel_id)
    REFERENCES Hotels(hotel_id),

    CHECK (service_charge >= 0)
);

-- creating reviews table

CREATE TABLE Reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT NOT NULL,
    customer_id INT NOT NULL,
    hotel_id INT NOT NULL,
    rating INT NOT NULL,
    review_title VARCHAR(150),
    review_description TEXT,
    review_date DATE DEFAULT (CURRENT_DATE),

    CONSTRAINT fk_reviews_bookings
    FOREIGN KEY (booking_id)
    REFERENCES Bookings(booking_id),

    CONSTRAINT fk_reviews_customers
    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id),

    CONSTRAINT fk_reviews_hotels
    FOREIGN KEY (hotel_id)
    REFERENCES Hotels(hotel_id),

    CHECK (rating BETWEEN 1 AND 5)
);

show tables;

DESC Hotels;
DESC Customers;
DESC Rooms;
DESC Employees;
DESC Services;
DESC Bookings;
DESC Payments;
DESC Reviews;

show create table bookings;