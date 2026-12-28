--1. Drivers who had an accident but have NO insurance
SELECT DISTINCT Driver_License
FROM Report

MINUS

SELECT DISTINCT Driver_License
FROM Track_Status;

-- 2.City (or cities) with the maximum number of accidents  
SELECT City, COUNT(*) AS Num_Accidents
FROM Accident
GROUP BY City
HAVING COUNT(*) = (
 SELECT MAX(COUNT(*))
 FROM Accident
 GROUP BY City
);

--3. Drivers who own a sedan, with their plate numbers
SELECT d.Driver_License, d.F_name, d.L_name,
v.License_plate, v.Ve_Type
FROM Driver d
JOIN Vehicle v ON d.Driver_License = v.Driver_License
WHERE v.Ve_Type = 'Sedan';

-- 4. Police who handled more than one accident
SELECT p.Police_ID, p.Police_name, COUNT(*) AS Num_Accidents
FROM Police p
GROUP BY p.Police_ID, p.Police_name
HAVING COUNT(*) > 1;

-- 5.Show accidents where driver fault percentage is more than 0.5
SELECT Accident_ID, Acc_Date, City, Street, Fault_per
FROM Accident
WHERE Fault_per > 0.5;

--6.Count how many accidents happened in each city 
SELECT City, COUNT(*) AS Num_Accidents
FROM Accident
GROUP BY City;

--  DELETE a tracking record for a driver 
DELETE FROM Track_Status
WHERE Driver_License = '1000000003';
 
--UPDATE Vehicle PLATE 
UPDATE Vehicle
SET License_plate = 'SSS1613'
WHERE License_plate = 'DSD1613';
