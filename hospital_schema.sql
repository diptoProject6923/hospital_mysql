


CREATE DATABASE IF NOT EXISTS hospital_management;
USE hospital_management;

--Table creation

CREATE TABLE Department (
    dept_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE Doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    phone VARCHAR(15),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

CREATE TABLE Patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    gender ENUM('Male','Female','Other'),
    dob DATE,
    phone VARCHAR(15),
    address VARCHAR(255)
);

CREATE TABLE Appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_id INT,
    patient_id INT,
    appointment_date DATETIME,
    reason VARCHAR(255),
    status ENUM('Scheduled','Completed','Cancelled') DEFAULT 'Scheduled',
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id),
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id)
);

CREATE TABLE Billing (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT,
    amount DECIMAL(10,2),
    billing_date DATE,
    payment_status ENUM('Pending','Paid') DEFAULT 'Pending',
    FOREIGN KEY (appointment_id) REFERENCES Appointment(appointment_id)
);

--sample data

INSERT INTO Department (dept_name, location)
VALUES 
('Cardiology', 'Building A'),
('Neurology', 'Building B'),
('Orthopedics', 'Building C');

INSERT INTO Doctor (doctor_name, specialization, phone, dept_id)
VALUES 
('Dr. Rahman', 'Cardiologist', '01711111111', 1),
('Dr. Karim', 'Neurologist', '01722222222', 2),
('Dr. Nahar', 'Orthopedic Surgeon', '01733333333', 3);

INSERT INTO Patient (patient_name, gender, dob, phone, address)
VALUES
('Ali Hossain', 'Male', '1990-05-10', '01811111111', 'Dhaka'),
('Sara Akter', 'Female', '1985-02-15', '01822222222', 'Chittagong');

INSERT INTO Appointment (doctor_id, patient_id, appointment_date, reason, status)
VALUES
(1, 1, '2025-10-25 10:00:00', 'Chest Pain', 'Completed'),
(2, 2, '2025-10-26 11:00:00', 'Migraine', 'Scheduled');

INSERT INTO Billing (appointment_id, amount, billing_date, payment_status)
VALUES
(1, 2000.00, '2025-10-25', 'Paid'),
(2, 1500.00, '2025-10-26', 'Pending');

