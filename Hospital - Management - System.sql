CREATE DATABASE HospitalDB;
USE HospitalDB;
CREATE TABLE Patients(
Patient_ID INT PRIMARY KEY,
Patient_Name VARCHAR(30),
Age INT,
Gender VARCHAR(6),
City VARCHAR(20),
Phone VARCHAR(15)

);

CREATE TABLE Doctors(
Doctor_ID INT PRIMARY KEY,
Doctor_Name VARCHAR(30),
Specialization VARCHAR(50),
Salary DECIMAL (10,2)
);

CREATE TABLE Appoinments(
Appoinment_ID INT PRIMARY KEY,
Patient_ID INT,
Doctor_ID INT,
Appoinment_Date DATE,
Status VARCHAR(20),
FOREIGN KEY (Patient_ID)
REFERENCES Patients(Patient_ID),
FOREIGN KEY (Doctor_ID)
REFERENCES Doctors(Doctor_ID)
);

INSERT INTO Patients 
VALUES
(1,'Ravi',24,'Male','Kurnool','8074383379'),
(2,'Priya',28,'Female','Bangalore','9876543211'),
(3,'Kumar',35,'Male','Hyderabad','9876432167'),
(4,'Anusha',22,'Male','Chennai','9465435643'),
(5,'Rahul',45,'Male','Bangalore','3424564322');

INSERT INTO Doctors
VALUES
(101,'Dr.Suresh','Cardialogy',80000),
(102,'Dr.Priya','Neurology',90000),
(103,'Dr.Kumar','Orthopetic',75000),
(104,'Dr.Anil','Dermatology',70000);

INSERT INTO Appoinments
(Appoinment_ID,Patient_ID,Doctor_ID,Appoinment_Date,Status)
VALUES
(201,1,101,'2026-12-20','Completed'),
(202,2,102,'2026-12-21','Pending'),
(203,3,103,'2026-12-22','Completed'),
(204,4,104,'2026-12-23','Cancelled'),
(205,5,101,'2026-12-24','Pending');

-- Display All Patience
SELECT * FROM Patients;

-- Display Only Patience names
SELECT Patient_Name
FROM Patients;

-- Find Patients Above 30 Years
SELECT *
FROM Patients
WHERE Age > 30;

-- Find Bangalore Patients
SELECT * FROM Patients WHERE City = 'Bangalore';

-- Count Total Patients
SELECT COUNT(*) AS Total_Patients
FROM Patients;

-- Find Patients Whos Age is Above 25
SELECT * FROM Patients WHERE Age > 25;

-- Find Female Patients Who Age is 25
SELECT * FROM Patients WHERE Gender = 'Female' AND Age > 25;

-- Find Patients from Bangalore or Kurnool
SELECT * FROM Patients WHERE City = 'Kurnool' OR City = 'Bangalore';

-- Find Patient Same City And Same Age
SELECT * FROM Patients WHERE Patient_Name = 'Ravi' AND Age = 24;

-- Find Patient Phone Number 
SELECT * FROM Patients WHERE Phone = '8074383379';

-- Find Patients Who are not From Bangalore
SELECT * FROM Patients WHERE NOT City = 'Bangalore';

-- Find Only Patients who is From Kurnool
SELECT * FROM Patients WHERE City = 'Kurnool';

-- Find Patients Ages 20 and 30
SELECT * FROM Patients WHERE Age BETWEEN 20 AND 30;

-- Count Only Chennai Patients
SELECT Count(*) AS all_chennai_patients
FROM Patients
WHERE City = 'Chennai';

-- IN Operator
SELECT * FROM Patients WHERE City IN ("Bangalore","Kurnool");

-- NOT Operator
SELECT * FROM Patients WHERE NOT  City = "Kurnool"; 

-- Like Operator
-- Like Operator Used To for a Particular Text Pattern
-- It Is Working Patient_Name Based On First Latter
SELECT * FROM Patients WHERE Patient_Name LIKE 'R%';

-- Last Patient_Name Latter
SELECT * FROM Patients WHERE Patient_Name LIKE '%a';

--  Patient_Name Second Latter
SELECT * FROM Patients WHERE Patient_Name Like '_a%';

-- ORDER BY 
-- Oreder By is Used to Arrange Records Asending Oder or Desending Order 
-- Arrange Patients Name Asending Oredr Or Desending Order
SELECT * FROM Patients ORDER BY  Patient_Name ASC;
SELECT * FROM Patients ORDER BY  Patient_Name DESC;

-- Find Patient Age Lowest or Highest
SELECT * FROM Patients ORDER BY Age ASC;
SELECT * FROM Patients ORDER BY Age DESC;

-- DISTINCT
-- DISTINCT is Used to Remove Dupliacte Values From the Result
-- Display  Unique Patient Citys
SELECT DISTINCT City FROM Patients;
-- Display Unique Patient Phone Number
SELECT DISTINCT Phone FROM Patients;
-- Dispaly Unique Pateints Names or Ages
SELECT DISTINCT Patient_Name FROM Patients;
SELECT DISTINCT Age FROM Patients; 

-- LIMIT
-- LIMIT IS USED TO DISPLAY A SPECIFIC NUMBER OF ROWS IN THE TABLE
SELECT * FROM Patients LIMIT 1;
SELECT * FROM Patients LIMIT 5;
SELECT * FROM Patients LIMIT 2;

-- Find The two oldest Patients
SELECT *
FROM Patients
ORDER BY Age DESC 
LIMIT 2;

-- Find the two lowest Patients Age
SELECT *
FROM Patients
ORDER BY Age ASC 
Limit 2; 

-- GROUP BY 
-- Group by used to Grouping All Records In the Table that have same Values
SELECT City,Count(*) AS Total_Patients
FROM Patients
GROUP BY City;

-- GROUP BY With SUM()
SELECT Specialization,SUM(Salary) AS Total_Salary
FROM Doctors
GROUP BY Specialization;
-- Sum all Doctors Salary
SELECT SUM(Salary) AS Sum_Doctors_Salary
FROM Doctors;

-- Find Average all ON Salary
SELECT AVG(Salary)
FROM Doctors;

-- Find MAX Salary In the Doctor Table
SELECT MAX(Salary) AS MAX_SALARY
FROM Doctors;

-- Find MIN Salary In the Doctor Table
SELECT MIN(Salary) AS MIN_SAL
FROM Doctors;

SELECT City,COUNT(*) AS Total_Patients
FROM Patients
GROUP BY City
HAVING COUNT(*) = 1;

SELECT City,COUNT(*) AS Total_Patients
FROM Patients
WHERE Age > 20
GROUP BY City
HAVING COUNT(*) >= 1;


-- 1) COUNT(), 2) SUM(),3)AVG(),4) MIN(),5) MAX()
SELECT COUNT(*) AS Total_Patients
FROM Patients;

SELECT SUM(Salary) AS Total_Salary
FROM Doctors;

SELECT AVG(Age) AS Average_Age
FROM Patients;


-- Combine all five Function 
-- You can use all functions inn the one Query
SELECT 
COUNT(*) AS Total_Patients,
SUM(Age) AS Total_Age,
AVG(Age) AS Average_Age,
MIN(Age) AS Minimum_Age,
MAX(Age) AS Maximum_Age
FROM Patients;


-- INNER JOIN
SELECT 
Patients.Patient_Name,
Appoinments.Appoinment_ID
FROM Patients
INNER JOIN  Appoinments
 ON Patients.Patient_ID = Appoinments.Patient_ID;
 
 -- LEFT JOIN
 SELECT 
Patients.Patient_Name,
Appoinments.Appoinment_ID
FROM Patients
LEFT JOIN  Appoinments
 ON Patients.Patient_ID = Appoinments.Patient_ID;
 
 -- RIGHT JOIN
 SELECT 
Patients.Patient_Name,
Appoinments.Appoinment_ID
FROM Patients
RIGHT JOIN  Appoinments
ON Patients.Patient_ID = Appoinments.Patient_ID;
 
 
 
 -- CROSS JOIN
 SELECT * 
 FROM Patients
 CROSS JOIN Doctors;
 
 -- SELF JOIN
 SELECT 
 A.Patient_Name,
 B.Patient_Name,
 A.City
 FROM Patients A
 JOIN PatientS B
 ON A.City = B.city
 AND A.Patient_ID < B.Patient_ID;
 
 -- SUB QUERIES
 
 SELECT * 
 FROM Patients
 WHERE Age > (SELECT AVG(Age) FROM Patients);
 
 SELECT  MAX(Salary) AS Max_Salary
 FROM Doctors;
 
 SELECT *
 FROM Doctors
 WHERE Salary = (SELECT MAX(Salary) FROM Doctors);
 
 SELECT *
 FROM Patients
 WHERE Patient_ID IN (SELECT Patient_ID FROM Appoinments WHERE Doctor_ID IN (SELECT Doctor_ID FROM Doctors WHERE Specialization IN ('Cardiology','Neurology')));

SELECT CONCAT(Patient_Name, '-' ,City ) AS Patient_Details
FROM Patients;

SELECT UPPER(Patient_Name) AS Upper_Name 
FROM Patients;

SELECT LOWER(Patient_Name) AS Lower_Name
FROM Patients;

