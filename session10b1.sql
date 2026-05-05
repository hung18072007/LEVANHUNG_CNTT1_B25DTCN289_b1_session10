CREATE DATABASE B1;
USE B1;
CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100) NOT NULL,
    Age INT NOT NULL,
    Room_Number INT NOT NULL,
    HIV_Status VARCHAR(50) NOT NULL,
    Mental_Health_History VARCHAR(255) NOT NULL
);

INSERT INTO Patients (Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History)
VALUES 
(1, 'Minh Thu', 30, 101, 'Negative', 'None'),
(2, 'Hồng Vân', 40, 102, 'Positive', 'Anxiety'),
(3, 'Cao Cường', 25, 103, 'Negative', 'None');

CREATE VIEW Reception_Patient_View AS
SELECT Patient_ID, Full_Name, Age, Room_Number FROM PATIENTS
WHERE AGE > 0
WITH CHECK OPTION;

SELECT * FROM Reception_Patient_View;

UPDATE Reception_Patient_View
SET Age = 31
WHERE Patient_ID = 1;

SELECT * FROM Reception_Patient_View WHERE Patient_ID = 1;
