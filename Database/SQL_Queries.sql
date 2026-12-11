USE HealthCareSystem;

SHOW tables;

-- basic sql queries

-- Data retrieval

-- 1) select all from payments
SELECT * FROM payment p;

-- 2) select names of patients with email ending with "@gmail.com"
SELECT First_Name, Last_Name, Email
FROM patients 
WHERE Email LIKE '%@gmail.com'

-- Data manipulation

-- 1) insert
INSERT INTO Staff 
(Department_id, First_name, LAST_Name, Date_Of_Birth, Gender, Email, Phone, Date_Joined, ROLE, Specialization) 
VALUES 
(1, 'Yedidya', 'Irishura', '1990-03-15', 'M', 'yeds.101@gmail.com', '+49 151 00012350',
'2015-03-10', 'Nurse', 'Cardiologist');

-- 2) update
UPDATE Staff 
SET Gender = 'O', ROLE = 'Doctor'
WHERE Email = 'yeds.101@gmail.com';

-- 3) Delete
DELETE FROM staff 
WHERE Email = 'yeds.101@gmail.com';

SELECT * FROM staff 
WHERE Email = 'yeds.101@gmail.com';

-- Data filtering

-- 1) patient with appointments missed
SELECT First_Name, LAST_Name, Appointment_Status 
FROM Appointments a
JOIN patients p ON a.patient_id = p.Patient_id 
WHERE a.Appointment_Status = 'Missed'

-- 2) staff joined after 2015
SELECT First_Name, Last_Name, Date_Joined 
FROM Staff 
WHERE Date_Of_Birth  > '1985-01-01';

-- Data sorting and ordering 

-- 1) order the patients name asc
SELECT First_Name, Last_Name
FROM Patients 
ORDER BY First_Name ASC; 

-- 2) order the bills desc
SELECT First_Name, Last_Name, Total_Amount
FROM patients p 
JOIN billing b ON b.Patient_Id = p.Patient_id 
ORDER BY b.Total_Amount DESC; 

-- Basic Aggretions

-- 1) count 
-- the appointments that are completed
SELECT Appointment_Status, count(Appointment_Status) AS Total_Appountments_Completed
FROM Appointments 
WHERE Appointment_Status = 'Completed';

-- the number of staff that are doctors
SELECT ROLE, count(Role) AS Number_Of_Doctors
FROM staff 
WHERE ROLE = 'Doctor';

-- 2) sum 
-- the total amount of bills paid
SELECT sum(Total_Amount) AS Sum_of_bills_paid
FROM billing 
WHERE Bill_status = 'paid';

-- the total revenue
SELECT sum(Amount_paid) AS Total_Revenue
FROM Payment;

-- 3) avrg
-- average bill
SELECT AVG(Total_Amount) AS Average_Bill
FROM Billing;

-- 4) min and max
-- minimum prescribed items
SELECT MIN(Quantity) AS Minimum_Quanity
FROM prescription_items; 

-- maximum bill
SELECT MAX(Total_amount) AS Maximum_Bill
FROM billing;

-- group by

-- 1) most common prescribed quantity
SELECT Quantity, count(Quantity) AS Prescribed_Quantity
FROM prescription_items 
GROUP BY Quantity 
ORDER BY prescribed_quantity DESC; 

-- 2) Highest number room tye
SELECT rt.Room_Type_Name , count(Room_Type_Name) AS Highest_Number_of_Room_Type
FROM room_types rt 
JOIN rooms r ON r.Room_Type_Id = rt.Room_TYpe_Id 
GROUP BY rt.Room_Type_Name 
ORDER BY highest_number_of_room_type DESC;

-- having
-- staff having more than two shift
SELECT First_Name, Last_Name
FROM staff s
JOIN staff_schedules ss ON ss.Staff_Id = s.Staff_id 
GROUP BY s.FIRST_name, s.LAST_Name, s.Staff_id 
HAVING COUNT(*) >2;

-- patient with total bill above 80
SELECT Patient_Id, SUM(Total_Amount) AS Total_Patient_Billing
FROM Billing
GROUP BY Patient_Id
HAVING SUM(Total_Amount) > 80;

-- join operations

-- !)join to fetch the staff meber and their departements they belong to 
SELECT FIRST_Name, Last_Name, Department_Name, ROLE
FROM staff s 
JOIN departments d ON d.Department_id  = s.Department_id; 

-- 2) left join to fetch all the staff including those who doesnt have a departemnt
SELECT FIRST_Name, Last_Name, Department_Name, ROLE
FROM staff s 
LEFT JOIN departments d ON d.Department_id  = s.Department_id; 

-- 3) right join medical records with thier appointments including the appointment yet to have a record
	-- in this case the missed, cancelled and the scheduled appointments
SELECT a.Appointment_Id, a.Appointment_Status, mr.Medical_record_id, mr.Diagnosis, mr.Treatment  
FROM medical_records mr
RIGHT JOIN appointments a ON a.Appointment_Id = mr.Appointment_Id;

-- full join to display all the medical records whether they have matches or not and all the appointments 
	-- whether they have records or not
SELECT a.Appointment_Id, a.Appointment_Status, mr.Medical_record_id, mr.Diagnosis, mr.Treatment 
FROM medical_records mr
LEFT JOIN appointments a ON a.Appointment_Id = mr.Appointment_Id

UNION

SELECT a.Appointment_Id, a.Appointment_Status, mr.Medical_record_id, mr.Diagnosis, mr.Treatment 
FROM medical_records mr
RIGHT JOIN appointments a ON a.Appointment_Id = mr.Appointment_Id;


-- Stored procedure and triggers

-- Stored procedure that retrieve appointment for a patient
DELIMITER //

CREATE PROCEDURE GetAppointmentByPatientName (IN Name varchar(50))
BEGIN 
	SELECT p.First_Name, p.Last_name, a.Appointment_Status, a.Appointment_DateAnd_Time
	FROM Patients p
	JOIN Appointments a ON a.Patient_Id = p.Patient_Id
	WHERE concat(p.FIRST_Name,' ',p.LAST_Name) = Name;
END //

DELIMITER ;

CALL GetAppointmentByPatientName('Yedidya Irishura');

-- procedure that gets all the sigts of a staff by name
DELIMITER //

CREATE PROCEDURE GetStaffScheduleByStaffName (IN Name varchar(50))
BEGIN
	SELECT s.First_Name, s.Last_Name, ss.Day_Of_Week, ss.Start_Time, ss.End_Time
	FROM staff s
	JOIN Staff_Schedules ss ON ss.Staff_id = s.Staff_Id
	WHERE concat(s.First_Name, ' ' , s.Last_Name) = Name;
END //

DELIMITER ;

CALL GetStaffScheduleByStaffName('Thomas Becker');

-- check a medication if it is in stock before prescribing to patient
DELIMITER //
CREATE PROCEDURE CheckInStockMedication (IN MedicationName varchar(50), OUT stock_Status varchar(20))
BEGIN
	DECLARE Stock_In int; 
	SELECT Quantity_In_Stock INTO Stock_In FROM Medications WHERE Medication_Name = MedicationName;
	
	
	IF stock_In >0 THEN 
		SET Stock_Status = 'In stock';
	ELSE
		SET Stock_Status = 'Not in stock';
	END IF;
END //
DELIMITER ;

CALL CheckInStockMedication('Paracetamol', @status);
SELECT @status AS stock_status

-- triggers

-- before an insert of a  medication into prescription_items table reduce the number of the medication in stock accordingly
 -- Automatically reduce medication stock before prescription insertion
DELIMITER //

CREATE TRIGGER Reduce_Medication_Stock
BEFORE INSERT ON Prescription_Items
FOR EACH ROW

BEGIN

    -- Check that prescribed quantity is positive
    IF NEW.Quantity IS NULL OR NEW.Quantity <= 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid prescription quantity';

    END IF;

    -- Reduce stock only if sufficient quantity is available
    UPDATE Medications
    SET Quantity_In_Stock = Quantity_In_Stock - NEW.Quantity
    WHERE Medication_Id = NEW.Medication_Id
    AND Quantity_In_Stock >= NEW.Quantity;

    -- Reject insertion if medication does not exist
    -- or there is insufficient stock
    IF ROW_COUNT() = 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock or medication not found';

    END IF;

END //

DELIMITER ;

SELECT Medication_Id, Medication_Name, Quantity_In_Stock
FROM Medications;

INSERT INTO Prescription_Items
(Prescription_Id, Medication_Id, Dosage, Frequency, Duration, Quantity)
VALUES
(1, 29, '500mg', 'Twice daily', '5 days', 5);

SELECT Medication_Name, Quantity_In_Stock
FROM Medications
WHERE Medication_Id = 29;

-- transaction
START TRANSACTION;

-- 1. Check and reduce medication stock
UPDATE Medications
SET Quantity_In_Stock = Quantity_In_Stock - 5
WHERE Medication_Id = 29
AND Quantity_In_Stock >= 5;

-- 2. Check whether stock was successfully reduced
SELECT ROW_COUNT() AS Rows_Updated;
-- If 0 rows were affected, ROLLBACK.
-- Otherwise, continue.

-- 3. Insert prescription item
INSERT INTO Prescription_Items
(Prescription_Id, Medication_Id, Dosage,
 Frequency, Duration, Quantity)
VALUES
(1, 29, '500mg', 'Twice daily', '5 days', 5);

COMMIT;

SELECT Medication_Name, Quantity_In_Stock 
FROM medications 
WHERE Medication_Id =29;

-- view of a patient summary 
CREATE VIEW Patient_Summary AS

SELECT p.Patient_Id, p.First_Name, p.Last_Name, p.Date_Of_Birth, p.Gender, p.Email,
p.Phone_Number, a.Appointment_Id, a.Appointment_DateAnd_Time, a.Appointment_Status,
mr.Diagnosis, mr.Symptoms, mr.Treatment,b.Total_Amount,b.Bill_Status
FROM Patients p
LEFT JOIN Appointments a
    ON p.Patient_Id = a.Patient_Id
LEFT JOIN Medical_Records mr
    ON a.Appointment_Id = mr.Appointment_Id
LEFT JOIN Billing b
    ON a.Appointment_Id = b.Appointment_Id;
-- index
SHOW INDEX FROM Medications;
