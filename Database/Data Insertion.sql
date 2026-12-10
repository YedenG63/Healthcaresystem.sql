USE HealthCareSystem;

SHOW tables; 

-- Populating the tables with data
INSERT INTO Departments (Department_Name, Location)
VALUES 
('Cardiology','Floor1'),
('Pediatrics','Floor1'),
('Emergency','Ground Floor'),
('GENERAL Medecine','Floor2'),
('Neurology','Floor2'),
('Orthopedics','Floor3');

INSERT INTO Patients (First_Name, Last_Name, Date_Of_Birth, Gender,Email, Phone_Number, Address, Patient_Status)
VALUES 
('john', 'smith','1993-12-3','M','Jsmith123@yahoo.com','+1 0101-1111111','Hamburg','Out_patient'),
('Ineza','Nandy','2007-4-23','O','nandyineza@gmail.com','+257 0102-2222222','Berlin','In_patient'),
('Yedidya','Irishura','2008-02-1','M','yedidyairi@gmail.com','01764672905','Bristol','Out_patient'),
('Khaled','Osama','1995-12-20','M','khaledO@gmail.com','+257 0117-7777777','Berlin','Out_Patient'),
('Hana','Tawfik', '1971-07-14', 'M', 'hanatwafik@yahoo.com' , '+257 0119-9999999','Berlin', 'In_patient'),
('Sherif',  'Mahmoud', '1988-05-21', 'M', 'Sherif@yahoo.com' , '+49 0121-1212121','Hanover','In_patient'),
('Michael', 'Brown', '2001-02-15', 'M','michael.brown@gmail.com', '+49 01763456789', 'Berlin','In_patient'),
('Emily', 'Davis', '1975-11-30', 'F', 'emily.davis@email.com', '+49 01764567890', 'Munich', 'In_patient'),
('David', 'Wilson', '1960-06-08', 'M', 'david.wilson@email.com', '+1 01765678901', 'Minnesotta','Out_patient'),
('Nadia',   'Fathy', '1995-09-10', 'F', 'Nadie123@Gmail.com' , '+49 0116-6666666','Bremen','Out_patient'),
('Noha',    'Galal', '1979-12-19', 'O', 'Nohagail@gmail.com' , '0128-1919191','Berlin','In_patient'),
('ishime','Fleury','2005-11-21','M','fleuryishi@yahoo.com','+49 0108-8888888', 'Berlin','Out_patient'),
('Layla', 'Mansour', '1990-08-22', 'F','layla@yahoo.com', '+49 0112-2222222', 'Berlin' ,'In_patient'),
('Tarek', 'Nasser', '1985-04-12', 'M', 'Tarek@yahoo.com' , '+49 0111-1111111', 'Hanover' , 'In_patient'),
('Piotr', 'Kaminski', '1965-10-21', 'M', 'piotr.kaminski@gmail.com', '+49 176 23456780', 'Munich','In_patient'),
('Katarzyna', 'Wojcik', '1998-06-17', 'F', 'katarzyna.wojcik@yahoo.com', '+49 171 12345679', 'Berlin', 'Out_patient'),
('Zofia', 'Nowak', '1989-12-05', 'F', 'zofia.nowak@gmail.com', '+49 152 89123457', 'Frankfurt', 'In_patient'),
('Marie', 'Fischer', '1996-01-14', 'F', 'marie.fischer@Gmail.com', '+49 171 56781234', 'Berlin', 'In_Patient'),
('Jakub', 'Kowalski', '1991-08-12', 'M', 'jakub.kowalski@gmail.com', '+49 151 78912346', 'Berlin', 'In_patient'),
('Felix', 'Weber', '2000-11-09', 'M', 'felix.weber@yahoo.com', '+49 160 45678123', 'Munich', 'Out_patient'),
('Anna', 'Schneider', '1985-07-22', 'F', 'anna.schneider@yahoo.com', '+49 152 34567812', 'Hamburg', 'Out_patient'),
('intore','Victor','2000-01-1','O', 'victor1o1@gmail.com','+254 01764567890', 'Berlin', 'Out_patient');

INSERT INTO Staff (Department_id, First_name, LAST_Name, Date_Of_Birth, Gender, Email, Phone, Date_Joined, ROLE, Specialization) 
VALUES 
(1, 'Thomas', 'Becker', '1980-04-15', 'M', 'thomas.becker@gmail.com', '+49 151 23456781',
'2015-03-10', 'Doctor', 'Cardiologist'),
(NULL, 'Katarzyna', 'Kowalska', '1991-12-09', 'F', 'katarzyna.kowalska@gmail.com', '+49 151 23456787',
 '2024-02-01', 'Receptionist', NULL),
(1, 'Julia', 'Hoffmann', '1987-09-22', 'O', 'julia.hoffmann@yahoo.com', '+49 152 34567812',
 '2018-06-01', 'Nurse', 'Cardiology'),
(2, 'Anna', 'Kowalska', '1985-02-11', 'F', 'anna.kowalska@yahoo.com', '+49 160 45678123',
 '2017-01-15', 'Doctor', 'Pediatrics'),
(NULL, 'Zofia', 'Zielinska', '1995-10-11', 'O', 'zofia.zielinska@gmail.com', '+49 151 23456789',
 '2023-04-05', 'Cleaner', NULL),
(2, 'Maximilian', 'Schmidt', '1990-12-05', 'M', 'max.schmidt@gmail.com', '+49 171 56781234',
 '2020-08-20', 'Nurse', 'Child Healthcare'),
(3, 'Piotr', 'Merk', '1978-07-19', 'M', 'piotr.Merk@gmail.com', '+49 176 67812345',
 '2012-04-12', 'Doctor', 'Emergency Medicine'),
(3, 'Sophie', 'Weber', '1993-05-28', 'F', 'sophie.weber@yahoo.com', '+49 151 78912346',
 '2021-02-01', 'Nurse', 'Emergency Care'),
(NULL, 'Piotr', 'Nowak', '1980-04-25', 'M', 'piotr.nowak@gmail.com', '+49 151 23456786',
 '2021-05-17', 'Driver', NULL),
(4, 'Michael', 'Fischer', '1975-11-14', 'M', 'michael.fischer@yahoo.com', '+49 152 89123457',
 '2010-09-05', 'Doctor', 'General Medicine'),
(5, 'Katarzyna', 'Wisniewska', '1982-03-08', 'F', 'katarzyna.wisniewska@gmail.com', '+49 160 91234568',
 '2016-05-16', 'Doctor', 'Neurology'),
(6, 'Lukas', 'Wagner', '1988-08-30', 'M', 'lukas.wagner@gmail.com', '+49 171 12345679',
 '2019-11-11', 'Doctor', 'Orthopedics'),
(6, 'Marta', 'Zielinska', '1991-06-17', 'F', 'marta.zielinska@gmail.com', '+49 176 23456780',
 '2022-07-04', 'Nurse', 'Orthopedics'),
(NULL, 'Michael', 'Wagner', '1984-06-30', 'O', 'michael.wagner@gmail.com', '+49 151 23456788',
 '2022-08-15', 'Maintenance Worker', NULL),
(NULL, 'Jakub', 'Wisniewski', '1988-01-19', 'O', 'jakub.wisniewski@gmail.com', '+49 151 23456790',
 '2022-12-01', 'Driver', NULL);

INSERT INTO Room_Types(Room_Type_Name, Description)
VALUES 
('ICU', 'ICU for critical care patients'),
('Laboratory', 'Laboratories for medical testing and diagnostics'),
('Operating', 'Operating rooms for surgeries'),    
('Staff', 'Staff rooms for hospital employees'),
('General Ward', 'Inpatient area for routine treatment and recovery');

INSERT INTO Rooms (Room_Number, Room_Type_Id, Capacity, Room_Status)
VALUES 
('ICU-101', 7, 1, 'Full'),
('GW-103', 11, 6, 'Available'),
('OR-103', 9, 1, 'Available'),
('ICU-102', 7, 1, 'Available'),
('LAB-102', 8, 6, 'Available'),
('LAB-103', 8, 4, 'Available'),
('STAFF-101', 10, 2, 'Full'),
('LAB-101', 8, 4, 'In maintenance'),
('STAFF-102', 10, 3, 'Available'),
('GW-101', 11, 4, 'Full'),
('GW-102', 11, 4, 'Available'),
('ICU-103', 7, 2, 'In maintenance'),
('STAFF-103', 10, 2, 'Available');


INSERT INTO staff_schedules(Staff_Id, Day_Of_Week, START_Time, End_Time)
VALUES 
-- Monday
-- Morning shift
(1, 'Monday', '08:00:00', '16:00:00'),
(2, 'Monday', '08:00:00', '16:00:00'),
(5, 'Monday', '07:00:00', '15:00:00'),
-- Night shift
(3, 'monday', '23:00:00', '7:00:00'),
(4,'monday', '23:00:00', '7:00:00'),
(15,'monday', '23:00:00','7:00:00'),
(9,'monday', '00:00:00', '8:00:00'),

-- Tuesday

-- Morning shift
(3, 'Tuesday', '08:00:00', '16:00:00'),
(4, 'Tuesday', '09:00:00', '17:00:00'),
(9, 'Tuesday', '07:00:00', '15:00:00'),

-- Night shift
(1, 'Tuesday', '00:00:00','8:00:00'),
(8, 'Tuesday', '23:00:00','7:00:00'),
(11, 'Tuesday', '23:00:00','7:00:00'),

-- Wednesday

-- Morning shift
(6, 'Wednesday', '08:00:00', '16:00:00'),
(7, 'Wednesday', '08:00:00', '16:00:00'),
(14, 'Wednesday', '07:00:00', '15:00:00'),

-- Night shift
(5, 'Wednesday','23:00:00','7:00:00'),
(4, 'Wednesday','00:00:00','8:00:00'),
(13, 'Wednesday','23:00:00','7:00:00'),
-- Thursday

-- Morning shift
(8, 'Thursday', '09:00:00', '17:00:00'),
(10, 'Thursday', '08:00:00', '16:00:00'),
(11, 'Thursday', '08:00:00', '16:00:00'),
-- Night shift
(6, 'Thursday','23:00:00','7:00:00'),
(7, 'Thursday','23:00:00','7:00:00'),
(9, 'Thursday','00:00:00','8:00:00'),
-- Friday

-- Morning shift
(12, 'Friday', '08:00:00', '16:00:00'),
(13, 'Friday', '09:00:00', '17:00:00'),
(15, 'Friday', '07:00:00', '15:00:00'),

-- Night shift
(1, 'Friday','00:00:00','8:00:00'),
(3, 'Friday','23:00:00','7:00:00'),
(6, 'Friday','23:00:00','8:00:00');

-- Because appointments table has a foreign key "staff_Schedule_id", which is from a table staff_Schedules that has staffs with different roles.
-- so we have to first distinguish staff that attend patients and staff that do not
SELECT s.Staff_Id, s.First_Name, s.LAST_Name, s.ROLE, ss.Staff_Schedule_Id  
FROM staff s
JOIN staff_schedules ss ON ss.Staff_Id = s.Staff_id 
WHERE ROLE IN ('Doctor','Nurse');

INSERT INTO Appointments(patient_id, Staff_Schedule_id, Appointment_DateAnd_Time, Appointment_Status)
VALUES 
(1, 1, '2026-12-20 09:00:00', 'Scheduled'),
(2, 8, '2026-12-14 13:30:00', 'Cancelled'),
(3, 22, '2026-10-14 10:30:00', 'Completed'),
(4, 8, '2026-12-2 09:00:00', 'Completed'),
(5, 9, '2026-12-15 10:00:00', 'Scheduled'),
(6, 11, '2026-9-15 07:00:00', 'Missed'),
(7, 12, '2026-12-15 23:30:00', 'Cancelled'),
(8, 13, '2026-10-15 23:30:00', 'Completed'),
(9, 15, '2026-12-3 09:00:00', 'Completed'),
(10, 16, '2026-12-16 09:00:00', 'Scheduled'),
(11, 18, '2026-9-16 07:00:00', 'Completed'),
(12, 19, '2026-12-16 23:30:00', 'Scheduled'),
(13, 20, '2026-12-17 10:00:00', 'Scheduled'),
(14, 21, '2026-12-17 09:00:00', 'Cancelled'),
(15, 22, '2026-12-17 09:00:00', 'Completed'),
(16, 23, '2026-12-17 23:30:00', 'Scheduled'),
(17, 24, '2026-12-17 23:30:00', 'Scheduled'),
(18, 26, '2026-11-28 09:00:00', 'Missed'),
(19, 27, '2026-12-1 10:00:00', 'Completed'),
(20, 9, '2026-12-18 15:00:00', 'Scheduled'),
(21, 29, '2026-12-18 6:00:00', 'Scheduled'),
(22, 31, '2026-12-17 23:30:00', 'Cancelled');

INSERT INTO Medical_Records (Appointment_Id, Record_Date, Symptoms, Diagnosis, Treatment)
VALUES 
(25, '2026-10-14', 'Ear pain and fever' , 'Ear infection','Antibiotics'),
(26, '2026-12-02', 'cough and sore throat', 'Bronchilis', 'Rest cough syrup'),
(30, '2026-10-15', 'Stomach pain and nausea', 'Gastritis', 'Antacids and dietary changes'),
(31, '2026-12-03', 'Back pain', 'Muscle strain', 'Pain relief and physiotherapy'),
(33, '2026-09-16', 'Fatigue and dizziness', 'Iron deficiency', 'Iron supplements and dietary advice'),
(35, '2026-12-17', 'Sore throat and fever', 'Tonsillitis', 'Prescribed medication and rest'),
(37, '2026-12-17', 'Joint pain', 'Mild arthritis', 'Anti-inflammatory medication'),
(41, '2026-12-01', 'Skin irritation and itching', 'Contact dermatitis', 'Topical cream');

INSERT INTO Medications(Medication_Name, Manufacturer, Strength, Medication_Type, Quantity_In_Stock, Reorder_Level, Expiry_Date) 
VALUES 
('Paracetamol', 'Bayer', '500mg', 'Tablet', 500, 100, '2028-06-30'),
('Ibuprofen', 'Pfizer', '400mg', 'Tablet', 350, 80, '2028-09-30'),
('Amoxicillin', 'Sandoz', '550mg', 'Capsule', 250, 60, '2027-12-31'),
('Omeprazole', 'AstraZeneca', '20mg', 'Capsule', 200, 50, '2028-03-31'),
('Cetirizine', 'UCB Pharma', '10mg', 'Tablet', 300, 75, '2028-05-31'),
('Metformin', 'Merck', '450mg', 'Tablet', 400, 100, '2028-08-31'),
('Aspirin', 'Bayer', '100mg', 'Tablet', 450, 100, '2028-11-30'),
('Azithromycin', 'Pfizer', '250mg', 'Tablet', 180, 50, '2027-10-31'),
('Ferrous Sulfate', 'Teva', '325mg', 'Tablet', 220, 60, '2028-04-30'),
('Hydrocortisone', 'Johnson & Johnson', '1%', 'Liquid', 150, 40, '2027-09-30'),
('Cough Syrup', 'Benylin', '100ml', 'Liquid', 120, 25, '2028-06-30'),
('Amoxicillin Suspension', 'Sandoz', '250mg/5ml', 'Liquid', 100, 25, '2027-12-31'),
('Mupirocin Ointment', 'GSK', '2%', 'Ointment', 75, 20, '2028-02-28'),
('Zinc Oxide Ointment', 'Bayer', '11%', 'Ointment', 90, 20, '2028-08-31');

INSERT INTO Prescription(Medical_Record_Id, Prescription_Date, Prescription_Notes)
VALUES 
(1, '2026-10-14', 'Amoxicillin - 250mg, every 8 hours, 7 days.'),
(2, '2026-12-02', 'Cough Syrup - 10ml, 3 times daily, 5 days.'),
(3, '2026-10-15', 'Omeprazole - 20mg, once daily, 14 days.'),
(4, '2026-12-03', 'Ibuprofen - 200mg, every 8 hours, 3 days.'),
(5, '2026-09-16', 'Ferrous Sulfate - 325mg, once daily, 30 days.'),
(6, '2026-12-17', 'Amoxicillin - 250mg, every 8 hours, 7 days.'),
(7, '2026-12-17', 'Diclofenac Gel - topical application as directed.'),
(8, '2026-12-01', 'Hydrocortisone Cream - topical application as directed.');


INSERT INTO Prescription_Items(Prescription_Id, Medication_Id, Dosage, Frequency, Duration, Quantity)
VALUES
(1, 31, '250mg', 'Every 8 hours', '7 days', 2),
(2, 39, '10ml', '3 times daily', '5 days', 1),
(3, 32, '20mg', 'Once daily', '14 days', 3),
(4, 29, '200mg', 'Every 8 hours', '3 days', 1),
(5, 37, '325mg', 'Once daily', '30 days', 6),
(6, 36, '250mg', 'Every 8 hours', '7 days', 1),
(7, 30, 'As directed', 'Topical application', '7 days', 1),
(8, 38, 'As directed', 'Topical application', '7 days', 1);

INSERT INTO Room_Assignments (Room_Id, Appointment_Id, Room_Assignment_Date, Assignment_End_Date)
VALUES

-- Completed appointments
(77, 25, '2026-10-14 10:30:00', '2026-10-14 11:15:00'),
(76, 26, '2026-12-02 09:00:00', '2026-12-02 09:45:00'),
(85, 30, '2026-10-15 23:30:00', '2026-10-16 00:15:00'),
(76, 31, '2026-12-03 09:00:00', '2026-12-03 09:40:00'),
(79, 33, '2026-09-16 07:00:00', '2026-09-16 07:45:00'),
(77, 37, '2026-12-17 09:00:00', '2026-12-17 09:45:00'),
(80, 41, '2026-12-01 10:00:00', '2026-12-01 10:30:00'),

-- Scheduled appointments
(76, 23, '2026-12-20 09:00:00', NULL),
(85, 27, '2026-12-15 10:00:00', NULL),
(79, 32, '2026-12-16 09:00:00', NULL),
(78, 34, '2026-12-16 23:00:00', NULL),
(80, 35, '2026-12-17 10:00:00', NULL),
(76, 38, '2026-12-17 23:00:00', NULL),
(85, 39, '2026-12-17 23:00:00', NULL),
(77, 42, '2026-12-18 15:00:00', NULL),
(78, 43, '2026-12-18 06:00:00', NULL);

INSERT INTO Billing (Patient_Id, Appointment_Id, Total_Amount, Bill_Status, Bill_Date, Insurance_Provider)
VALUES
(3, 25, 85.00, 'Paid', '2026-10-14', 'TK'),
(4, 26, 65.00, 'Paid', '2026-12-02', 'AOK'),
(8, 30, 75.00, 'Pending', '2026-10-15', 'Barmer'),
(9, 31, 90.00, 'Paid', '2026-12-03', 'TK'),
(11, 33, 45.00, 'Paid', '2026-09-16', 'AOK'),
(15, 37, 80.00, 'Pending', '2026-12-17', 'Private'),
(19, 41, 55.00, 'Paid', '2026-12-01', 'Barmer');

INSERT INTO Payment
(Payment_Method, Billing_Id, Amount_Paid, Payment_Date)
VALUES
('Cash', 1, 85.00, '2026-10-14'),
('Credit card', 2, 65.00, '2026-12-02'),
('Insurance', 4, 90.00, '2026-12-03'),
('Bank Transfer', 5, 45.00, '2026-09-16'),
('PayPal', 7, 55.00, '2026-12-01');

SELECT * FROM payment p2 ; 