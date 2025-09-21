-- to create Clinical_database
CREATE DATABASE Clinical_database;

-- to use Clinical_database
USE Clinical_database;

-- to use clinical_booking
use clinical_booking; 

-- Step 2: Patients table
CREATE TABLE IF NOT EXISTS patients (
  patient_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  date_of_birth DATE NOT NULL,
  gender ENUM('Male','Female','Other') DEFAULT 'Other',
  phone VARCHAR(20),
  email VARCHAR(255) UNIQUE,
  address TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Step 3: Doctors table
CREATE TABLE IF NOT EXISTS doctors (
  doctor_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  specialization VARCHAR(150),
  phone VARCHAR(20),
  email VARCHAR(255) UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Step 4: Departments
CREATE TABLE IF NOT EXISTS departments (
  department_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT
);

-- Step 5: Doctor–Department (many-to-many)
CREATE TABLE IF NOT EXISTS doctor_department (
  doctor_id INT NOT NULL,
  department_id INT NOT NULL,
  PRIMARY KEY (doctor_id, department_id),
  FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id) ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Step 6: Services
CREATE TABLE IF NOT EXISTS services (
  service_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150) NOT NULL UNIQUE,
  description TEXT,
  duration_minutes INT NOT NULL DEFAULT 30,
  price DECIMAL(10,2) DEFAULT 0.00
);

-- Step 7: Appointments
CREATE TABLE IF NOT EXISTS appointments (
  appointment_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  doctor_id INT NOT NULL,
  appointment_datetime DATETIME NOT NULL,
  duration_minutes INT NOT NULL DEFAULT 30,
  status ENUM('Scheduled','Completed','Cancelled','No-Show') DEFAULT 'Scheduled',
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id) ON DELETE CASCADE,
  FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id) ON DELETE RESTRICT,
  UNIQUE KEY ux_doctor_slot (doctor_id, appointment_datetime)
);

-- Step 8: Appointment–Services (many-to-many)
CREATE TABLE IF NOT EXISTS appointment_services (
  appointment_id INT NOT NULL,
  service_id INT NOT NULL,
  PRIMARY KEY (appointment_id, service_id),
  FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id) ON DELETE CASCADE,
  FOREIGN KEY (service_id) REFERENCES services(service_id) ON DELETE RESTRICT
);

-- Step 9: Rooms (optional)
CREATE TABLE IF NOT EXISTS rooms (
  room_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  location VARCHAR(255)
);
ALTER TABLE appointments
  ADD COLUMN room_id INT NULL,
  ADD FOREIGN KEY (room_id) REFERENCES rooms(room_id) ON DELETE SET NULL;

-- Step 10: Insurance Providers

CREATE TABLE IF NOT EXISTS insurance_providers (
  provider_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150) NOT NULL UNIQUE,
  contact_number VARCHAR(20),
  email VARCHAR(255),
  address TEXT
);

-- Step 11: Patient Insurance (many-to-many)

CREATE TABLE IF NOT EXISTS patient_insurance (
  patient_id INT NOT NULL,
  provider_id INT NOT NULL,
  policy_number VARCHAR(100) NOT NULL,
  PRIMARY KEY (patient_id, provider_id),
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id) ON DELETE CASCADE,
  FOREIGN KEY (provider_id) REFERENCES insurance_providers(provider_id) ON DELETE CASCADE
);

-- Step 12: Billing (invoices)

CREATE TABLE IF NOT EXISTS billing (
  bill_id INT AUTO_INCREMENT PRIMARY KEY,
  appointment_id INT NOT NULL,
  total_amount DECIMAL(10,2) NOT NULL,
  paid_amount DECIMAL(10,2) DEFAULT 0.00,
  status ENUM('Unpaid','Partially Paid','Paid') DEFAULT 'Unpaid',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id) ON DELETE CASCADE
);

-- Step 13: Medicines (pharmacy catalog)

CREATE TABLE IF NOT EXISTS medicines (
  medicine_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(150) NOT NULL UNIQUE,
  description TEXT,
  price DECIMAL(10,2) NOT NULL,
  stock_quantity INT NOT NULL DEFAULT 0
);

-- Step 14: Prescriptions

CREATE TABLE IF NOT EXISTS prescriptions (
  prescription_id INT AUTO_INCREMENT PRIMARY KEY,
  appointment_id INT NOT NULL,
  doctor_id INT NOT NULL,
  patient_id INT NOT NULL,
  issued_date DATE NOT NULL DEFAULT (CURRENT_DATE),
  notes TEXT,
  FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id) ON DELETE CASCADE,
  FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id) ON DELETE RESTRICT,
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id) ON DELETE CASCADE
);

-- Step 15: Prescription-Medicines (many-to-many)

CREATE TABLE IF NOT EXISTS prescription_medicines (
  prescription_id INT NOT NULL,
  medicine_id INT NOT NULL,
  dosage VARCHAR(100) NOT NULL,
  duration_days INT NOT NULL,
  PRIMARY KEY (prescription_id, medicine_id),
  FOREIGN KEY (prescription_id) REFERENCES prescriptions(prescription_id) ON DELETE CASCADE,
  FOREIGN KEY (medicine_id) REFERENCES medicines(medicine_id) ON DELETE CASCADE
);

-- Step 16: Medical Records

CREATE TABLE IF NOT EXISTS medical_records (
  record_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  doctor_id INT NOT NULL,
  diagnosis TEXT NOT NULL,
  allergies TEXT,
  record_date DATE NOT NULL DEFAULT (CURRENT_DATE),
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id) ON DELETE CASCADE,
  FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id) ON DELETE RESTRICT
);


-- Step 17: SAMPLE DATA

INSERT IGNORE INTO departments (name, description) VALUES
  ('General Medicine','General health and consultations'),
  ('Pediatrics','Child health care'),
  ('Dermatology','Skin and allergy services');

INSERT IGNORE INTO doctors (first_name, last_name, specialization, phone, email) VALUES
  ('Asha','Mhando','General Practitioner','+255700000001','asha.mhando@example.com'),
  ('John','Kibwana','Pediatrics','+255700000002','john.kibwana@example.com'),
  ('Grace','Kimaro','Dermatologist','+255700000003','grace.kimaro@example.com');

INSERT IGNORE INTO patients (first_name, last_name, date_of_birth, gender, phone, email) VALUES
  ('Waziri','Shaban','1998-03-12','Male','+255700000101','waziri.shaban@example.com'),
  ('Fatma','Ali','2010-07-01','Female','+255700000102','fatma.ali@example.com');

INSERT IGNORE INTO services (name, description, duration_minutes, price) VALUES
  ('Consultation','General consultation',30,20.00),
  ('Blood Test','Full blood count',15,10.00),
  ('X-Ray','Chest X-ray',20,50.00);

INSERT IGNORE INTO rooms (name, location) VALUES
  ('Consultation Room 1','First Floor'),
  ('Lab Room','Ground Floor');
  
  INSERT IGNORE INTO appointments (patient_id, doctor_id, appointment_datetime, duration_minutes, status, notes)
  VALUES (1, 1, '2025-10-01 09:00:00', 30, 'Scheduled', 'First consultation');

INSERT IGNORE INTO appointment_services (appointment_id, service_id)
  VALUES (1, 1);
INSERT IGNORE INTO departments (name, description) VALUES
  ('General Medicine','General health and consultations'),
  ('Pediatrics','Child health care');

INSERT IGNORE INTO doctors (first_name, last_name, specialization, phone, email) VALUES
  ('Asha','Mhando','General Practitioner','+255700000001','asha.mhando@example.com'),
  ('John','Kibwana','Pediatrics','+255700000002','john.kibwana@example.com');



