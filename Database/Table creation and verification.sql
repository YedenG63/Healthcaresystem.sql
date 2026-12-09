CREATE DATABASE HealthCareSystem;

-- creating Tables

USE HealthCareSystem;

CREATE TABLE Patients(
Patient_id int AUTO_INCREMENT PRIMARY KEY,
First_Name varchar(50) NOT NULL,
Last_Name varchar(50) NOT NULL,
Date_Of_Birth date NOT NULL,
Gender varchar(1) CHECK (Gender IN ('M','F','O')) NOT NULL,
Email varchar(50) NOT NULL UNIQUE , 
Phone_Number varchar(50),
Address varchar(100),
Patient_Status varchar(50)
);

CREATE TABLE Departments(
Department_id INt AUTO_INCREMENT PRIMARY KEY,
Department_Name varchar(50) NOT NULL,
Location varchar(50)
);

CREATE TABLE Staff(
Staff_id INt AUTO_INCREMENT PRIMARY KEY,
Department_id int,
First_name varchar(50) NOT NULL,
LAST_Name varchar(50) NOT NULL, 
Date_Of_Birth date,
Gender varchar (1) CHECK (Gender in('M','F','O')) NOT NULL,
Email varchar(50) NOT NULL UNIQUE,
Phone varchar(50),
Date_Joined date,
ROLE varchar (50) NOT NULL,
Specialization varchar(50),
FOREIGN KEY (Department_id) REFERENCES  Departments(Department_id)  
);

CREATE TABLE Appointments(
Appointment_Id int AUTO_INCREMENT PRIMARY KEY,
patient_id int NOT NULL,
Staff_schedule_id int NOT NULL,
Appointment_DateAnd_Time datetime,
Appointment_Status Varchar(50) NOT NULL
	CHECK (Appointment_Status IN ('Scheduled','completed','cancelled','Missed')),
FOREIGN KEY (patient_id) REFERENCES Patients(Patient_id),
FOREIGN KEY (Staff_Schedule_id) REFERENCES Staff_Schedules (Staff_Schedule_id) 
);

CREATE TABLE Medical_Records(
Medical_Record_Id int AUTO_INCREMENT PRIMARY KEY,
Appointment_Id int NOT NULL UNIQUE ,
Record_Date date,
symptoms varchar(100),
Diagnosis varchar(100),
Treatment varchar(100),
FOREIGN KEY (Appointment_Id) REFERENCES Appointments(Appointment_Id)  
);

CREATE TABLE Medications(
Medication_Id int AUTO_INCREMENT PRIMARY KEY,
Medication_Name varchar(50) NOT NULL UNIQUE ,
Manufacturer varchar(50) NOT NULL,
Strength varchar(50) NOT NULL UNIQUE ,
Medication_Type varchar(50) 
	CHECK(Medication_Type IN('Tablet','Capsule','Liquid','Injection','Ointment')),
Quantity_In_Stock int NOT NULL DEFAULT 0 CHECK(Quantity_In_Stock >=0),
Reorder_Level int NOT NULL DEFAULT 0 CHECK (Reorder_Level >=0),
Expiry_Date date
);

CREATE TABLE Prescription(
Prescription_Id int AUTO_INCREMENT PRIMARY KEY,
Medical_Record_Id int NOT NULL,
Prescription_Date date,
Prescription_Notes varchar(200),
FOREIGN KEY (Medical_Record_Id) REFERENCES Medical_Records(Medical_Record_Id)
);

CREATE TABLE Prescription_Items(
Prescription_Item_Id int AUTO_INCREMENT PRIMARY KEY,
Prescription_Id int NOT NULL,
Medication_Id int,
Dosage varchar(100),
Frequency varchar(100),
Duration varchar(100),
Quantity int,
FOREIGN KEY (Prescription_Id) REFERENCES prescription(Prescription_Id),
FOREIGN KEY (Medication_Id) REFERENCES medications(Medication_Id) 
); 

CREATE TABLE Staff_Schedules(
Staff_Schedule_Id int AUTO_INCREMENT PRIMARY KEY,
Staff_Id int NOT NULL,
Day_Of_Week varchar(50) 
	CHECK(Day_Of_Week IN('Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday')),
START_Time time,
End_Time time,
FOREIGN KEY (Staff_Id) REFERENCES staff(Staff_Id) 
);

CREATE TABLE Billing(
Billing_Id int AUTO_INCREMENT PRIMARY KEY,
Patient_Id int NOT NULL,
Appointment_Id int,
Total_Amount decimal(10,2) NOT null DEFAULT 0
	CHECK (Total_amount >=0),
Bill_Status varchar(50) 
	CHECK (Bill_Status IN ('Pending','Paid','Canceled')),
Bill_Date date,
Insurance_Provider varchar(50),
FOREIGN key(Patient_Id) REFERENCES Patients(Patient_Id),
FOREIGN KEY (Appointment_Id) REFERENCES Appointments(Appointment_Id)
);

CREATE TABLE Payment(
Payment_Id int AUTO_INCREMENT PRIMARY KEY,
Payment_Method varchar(50) NOT null
	CHECK (payment_method IN('Cash','Credit card','PayPal','Bank Transfer','Insurance')),
Billing_id int NOT NULL,
Amount_paid decimal(10,2) NOT NULL 
	check(Amount_Paid >0),
Payment_Date date NOT NULL DEFAULT (current_Date),	
FOREIGN KEY (Billing_Id) REFERENCES Billing(Billing_Id)
);

CREATE TABLE Room_Types(
Room_TYpe_Id int AUTO_INCREMENT PRIMARY KEY,
Room_Type_Name varchar (50) NOT NULL UNIQUE 
	CHECK (room_type_name IN('laboratory','Staff','ICU','Operating','General Ward')),
Description varchar(200)
);

CREATE TABLE Rooms(
Room_Id int AUTO_INCREMENT PRIMARY KEY,
Room_Number Varchar(20) NOT NULL UNIQUE,
Room_Type_Id int NOT NULL,
Capacity int NOT NULL DEFAULT 4
	CHECK(Capacity >0),
Room_Status varchar(50) NOT NULL DEFAULT 'Available'
	CHECK (Room_Status IN('Available','Full','In maintenance')),
FOREIGN key(Room_Type_Id) REFERENCES Room_Types (Room_Type_Id)
);

CREATE TABLE Room_Assignments(
Room_Assignment_Id int AUTO_INCREMENT PRIMARY KEY,
Room_id int NOT null,
Appointment_Id int NOT NULL,
Room_Assignment_Date datetime NOT NULL,
Assignment_End_Date datetime,
CHECK (Assignment_End_Date IS NULL OR Assignment_End_Date > Room_Assignment_Date),
FOREIGN KEY (Room_id) REFERENCES Rooms(Room_Id),
FOREIGN KEY (Appointment_Id) REFERENCES Appointments (Appointment_Id)
);

-- verify tables using the "show tables" and "Describe table" command.

USE HealthCareSystem;

SHOW TABLES; 

DESCRIBE Patients;
DESCRIBE Staff;
DESCRIBE Appointments;
DESCRIBE Rooms;
DESCRIBE Room_Types;
DESCRIBE Room_Assignments;
DESCRIBE Payment;
DESCRIBE Billing;

