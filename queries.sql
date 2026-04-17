

USE RGI_Trucking;

-- ============================================
-- Query 1: Reconstruct Original Trucking Report
-- Joins all 5 tables to recreate the original flat report
-- ============================================

SELECT 
    d.Driver_ID,
    d.Driver_Name,
    d.Driver_Surname,
    l.Licence_Type,
    l.Driver_Desc,
    a.Truck_ID,
    t.Truck_Desc,
    r.Route_Name AS Route
FROM Assignment a
JOIN Driver d ON a.Driver_ID = d.Driver_ID
JOIN Licence l ON d.Licence_ID = l.Licence_ID
JOIN Truck t ON a.Truck_ID = t.Truck_ID
JOIN Route r ON a.Route_ID = r.Route_ID
ORDER BY d.Driver_ID;

-- ============================================
-- Query 2: Show All Drivers with Their Licence Information
-- ============================================

SELECT 
    d.Driver_ID,
    d.Driver_Name,
    d.Driver_Surname,
    l.Licence_Type,
    l.Driver_Desc
FROM Driver d
JOIN Licence l ON d.Licence_ID = l.Licence_ID
ORDER BY d.Driver_ID;

-- ============================================
-- Query 3: Show All Current Assignments
-- ============================================

SELECT 
    a.Assignment_ID,
    d.Driver_Name,
    d.Driver_Surname,
    t.Truck_ID,
    t.Truck_Desc,
    r.Route_Name,
    a.Assignment_Date
FROM Assignment a
JOIN Driver d ON a.Driver_ID = d.Driver_ID
JOIN Truck t ON a.Truck_ID = t.Truck_ID
JOIN Route r ON a.Route_ID = r.Route_ID
ORDER BY a.Assignment_Date;

-- ============================================
-- Query 4: Count Assignments per Driver
-- ============================================

SELECT 
    d.Driver_ID,
    d.Driver_Name,
    d.Driver_Surname,
    COUNT(a.Assignment_ID) AS Number_Of_Assignments
FROM Driver d
LEFT JOIN Assignment a ON d.Driver_ID = a.Driver_ID
GROUP BY d.Driver_ID, d.Driver_Name, d.Driver_Surname
ORDER BY Number_Of_Assignments DESC;

-- ============================================
-- Query 5: Show Trucks and Their Assigned Drivers
-- ============================================

SELECT 
    t.Truck_ID,
    t.Truck_Desc,
    d.Driver_Name,
    d.Driver_Surname,
    r.Route_Name
FROM Truck t
LEFT JOIN Assignment a ON t.Truck_ID = a.Truck_ID
LEFT JOIN Driver d ON a.Driver_ID = d.Driver_ID
LEFT JOIN Route r ON a.Route_ID = r.Route_ID
ORDER BY t.Truck_ID;