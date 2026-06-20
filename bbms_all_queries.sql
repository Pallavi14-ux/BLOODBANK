CREATE DATABASE blood_bank;
USE blood_bank;

-- USERS TABLE
CREATE TABLE users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100) UNIQUE,
  phone VARCHAR(15),
  role ENUM('admin', 'donor', 'hospital'),
  password VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Add Admin manually
INSERT INTO users (name, email, phone, role, password)
VALUES ('Admin', 'admin@gmail.com', '0000000000', 'admin', 'admin123');

-- DONOR TABLE
CREATE TABLE donors (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  email VARCHAR(100),
  phone VARCHAR(15),
  blood_group VARCHAR(10),
  camp_id INT,
  FOREIGN KEY(camp_id) REFERENCES blood_camps(id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO blood_stock (blood_group, quantity)
VALUES ('A+', 25), ('B+', 15), ('O+', 30), ('AB+', 10);

CREATE TABLE billing (
  id INT AUTO_INCREMENT PRIMARY KEY,
  hospital_id VARCHAR(50),
  hospital_name VARCHAR(255),
  status VARCHAR(20)
);

CREATE TABLE blood_camps (
  id INT AUTO_INCREMENT PRIMARY KEY,
  camp_name VARCHAR(150),
  location VARCHAR(150),
  date DATE,
  staff varchar(100),
  role varchar(100),
  phone varchar(100),
  email varchar(100)
);

CREATE TABLE donations (
  id INT AUTO_INCREMENT PRIMARY KEY,
  donor_id INT,
  camp_id INT,
  donation_date DATE,
  FOREIGN KEY (donor_id) REFERENCES donors(id) ON DELETE CASCADE,
  FOREIGN KEY (camp_id) REFERENCES blood_camps(id) ON DELETE CASCADE
);

CREATE TABLE staff (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  role VARCHAR(100),
  phone VARCHAR(15),
  email VARCHAR(100)
);

CREATE TABLE camp_staff (
  id INT AUTO_INCREMENT PRIMARY KEY,
  camp_id INT,
  staff_id INT,
  assigned_date DATE,
  FOREIGN KEY (camp_id) REFERENCES blood_camps(id) ON DELETE CASCADE,
  FOREIGN KEY (staff_id) REFERENCES staff(id) ON DELETE CASCADE
);

CREATE TABLE donors (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) NOT NULL,
  age INT NOT NULL,
  blood_group VARCHAR(10) NOT NULL,
  camp_id INT,
  registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

select * from hospitals;
SELECT id FROM blood_camps WHERE camp_name LIKE '%camp%' OR location LIKE '%camp%' LIMIT 1;

CREATE TABLE hospitals (
  id INT AUTO_INCREMENT PRIMARY KEY,
  hospital_name VARCHAR(100),
  email VARCHAR(100),
  hospital_id VARCHAR(50),
  address VARCHAR(255),
  contact_number VARCHAR(20),
  blood_stock TEXT,
  requested_units TEXT,
  payment_status VARCHAR(20) DEFAULT 'Pending'
);

CREATE TABLE IF NOT EXISTS blood_stock (
  id INT AUTO_INCREMENT PRIMARY KEY,
  blood_group VARCHAR(5) NOT NULL,
  quantity INT DEFAULT 0,
  last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS hospital_requests (
  id INT AUTO_INCREMENT PRIMARY KEY,
  hospital_id INT NOT NULL,
  blood_group VARCHAR(5) NOT NULL,
  units INT NOT NULL,
  price_per_unit DECIMAL(10,2) DEFAULT 1500.00,
  total_cost DECIMAL(12,2) GENERATED ALWAYS AS (units * price_per_unit) STORED,
  status ENUM('pending','approved','rejected') DEFAULT 'pending',
  payment_status ENUM('unpaid','paid') DEFAULT 'unpaid',
  request_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (hospital_id) REFERENCES hospitals(id) ON DELETE CASCADE
);

desc hospitals;
select * from hospitals;
select * from blood_stock;
alter table hospitals
add column created_at timestamp default 
current_timestamp; 

