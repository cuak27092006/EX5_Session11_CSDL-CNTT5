CREATE DATABASE Session10_5;
USE Session10_5;

CREATE DATABASE HospitalDB;
USE HospitalDB;
CREATE TABLE Records_North (
    ID INT,
    Patient_Name VARCHAR(100),
    Diagnosis VARCHAR(255),
    Date DATE
);

CREATE TABLE Records_South (
    ID INT,
    Patient_Name VARCHAR(100),
    Diagnosis VARCHAR(255),
    Date DATE
);
INSERT INTO Records_North VALUES
(1, 'Nguyen Van A', 'Flu', '2025-01-10'),
(2, 'Tran Thi B', 'Covid', '2025-02-15'),
(3, 'Le Van C', 'Fever', '2025-03-01');

INSERT INTO Records_South VALUES
(2, 'Tran Thi B', 'Covid Severe', '2025-02-20'),
(4, 'Pham Van D', 'Headache', '2025-03-05'),
(5, 'Hoang Thi E', 'Allergy', '2025-03-10');

CREATE VIEW National_Record_View AS
SELECT 
    ID,
    Patient_Name,
    Diagnosis,
    Date,
    'North' AS Branch_Name
FROM Records_North

UNION ALL

SELECT 
    ID,
    Patient_Name,
    Diagnosis,
    Date,
    'South' AS Branch_Name
FROM Records_South;
SELECT * FROM National_Record_View;