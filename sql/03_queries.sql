--------------------------------------------------
-- BASIC SELECT
--------------------------------------------------

--------------------------------------------------
-- 1. Display all customers
--------------------------------------------------

SELECT *
FROM Customers;

--------------------------------------------------
-- 2. Display selected customer columns
--------------------------------------------------

SELECT
    FirstName,
    LastName,
    Phone
FROM Customers;

--------------------------------------------------
-- 3. Display unique vehicle brands
--------------------------------------------------

SELECT DISTINCT
    Brand
FROM Vehicles;

--------------------------------------------------
-- WHERE
--------------------------------------------------

--------------------------------------------------
-- 4. Display all BMW vehicles
--------------------------------------------------

SELECT *
FROM Vehicles
WHERE Brand = 'BMW';

--------------------------------------------------
-- 5. Display vehicles over 100000 km
--------------------------------------------------

SELECT *
FROM Vehicles
WHERE CurrentMileage > 100000;

--------------------------------------------------
-- 6. Display vehicles between 50000 and 150000 km
--------------------------------------------------

SELECT *
FROM Vehicles
WHERE CurrentMileage
BETWEEN 50000 AND 150000;

--------------------------------------------------
-- 7. Display customers whose last name starts with M
--------------------------------------------------

SELECT *
FROM Customers
WHERE LastName LIKE 'M%';

--------------------------------------------------
-- AND / OR
--------------------------------------------------

--------------------------------------------------
-- 8. BMW vehicles over 100000 km
--------------------------------------------------

SELECT *
FROM Vehicles
WHERE Brand = 'BMW'
AND CurrentMileage > 100000;

--------------------------------------------------
-- 9. BMW or Audi vehicles
--------------------------------------------------

SELECT *
FROM Vehicles
WHERE Brand = 'BMW'
OR Brand = 'Audi';

--------------------------------------------------
-- ORDER BY
--------------------------------------------------

--------------------------------------------------
-- 10. Sort customers by last name
--------------------------------------------------

SELECT *
FROM Customers
ORDER BY LastName;

--------------------------------------------------
-- 11. Highest mileage first
--------------------------------------------------

SELECT *
FROM Vehicles
ORDER BY CurrentMileage DESC;

--------------------------------------------------
-- LIMIT
--------------------------------------------------

--------------------------------------------------
-- 12. Top 3 highest mileage vehicles
--------------------------------------------------

SELECT *
FROM Vehicles
ORDER BY CurrentMileage DESC
LIMIT 3;

--------------------------------------------------
-- AGGREGATE FUNCTIONS
--------------------------------------------------

--------------------------------------------------
-- 13. Number of customers
--------------------------------------------------

SELECT
    COUNT(*) AS TotalCustomers
FROM Customers;

--------------------------------------------------
-- 14. Average vehicle mileage
--------------------------------------------------

SELECT
    AVG(CurrentMileage) AS AverageMileage
FROM Vehicles;

--------------------------------------------------
-- 15. Lowest mileage
--------------------------------------------------

SELECT
    MIN(CurrentMileage) AS LowestMileage
FROM Vehicles;

--------------------------------------------------
-- 16. Highest mileage
--------------------------------------------------

SELECT
    MAX(CurrentMileage) AS HighestMileage
FROM Vehicles;

--------------------------------------------------
-- GROUP BY
--------------------------------------------------

--------------------------------------------------
-- 17. Number of vehicles by brand
--------------------------------------------------

SELECT
    Brand,
    COUNT(*) AS TotalVehicles
FROM Vehicles
GROUP BY Brand;

--------------------------------------------------
-- 18. Average mileage by brand
--------------------------------------------------

SELECT
    Brand,
    AVG(CurrentMileage) AS AverageMileage
FROM Vehicles
GROUP BY Brand;

--------------------------------------------------
-- HAVING
--------------------------------------------------

--------------------------------------------------
-- 19. Brands with more than one vehicle
--------------------------------------------------

SELECT
    Brand,
    COUNT(*) AS TotalVehicles
FROM Vehicles
GROUP BY Brand
HAVING COUNT(*) > 1;

--------------------------------------------------
-- INNER JOIN
--------------------------------------------------

--------------------------------------------------
-- 20. Customers and their vehicles
--------------------------------------------------

SELECT
    Customers.FirstName,
    Customers.LastName,
    Vehicles.Brand,
    Vehicles.Model,
    Vehicles.LicensePlate
FROM Customers
INNER JOIN Vehicles
ON Customers.CustomerID = Vehicles.CustomerID;

--------------------------------------------------
-- 21. Appointments with vehicle information
--------------------------------------------------

SELECT
    Appointments.AppointmentDate,
    Appointments.AppointmentTime,
    Appointments.Title,
    Vehicles.Brand,
    Vehicles.Model,
    Vehicles.LicensePlate
FROM Appointments
INNER JOIN Vehicles
ON Appointments.VehicleID = Vehicles.VehicleID;

--------------------------------------------------
-- 22. Appointment and assigned mechanic
--------------------------------------------------

SELECT
    Appointments.AppointmentDate,
    Appointments.Title,
    Employees.FirstName,
    Employees.LastName
FROM Appointments
INNER JOIN Employees
ON Appointments.AssignedMechanicID = Employees.EmployeeID;

--------------------------------------------------
-- MULTIPLE INNER JOIN
--------------------------------------------------

--------------------------------------------------
-- 23. Customer, vehicle and appointment
--------------------------------------------------

SELECT
    Customers.FirstName,
    Customers.LastName,
    Vehicles.Brand,
    Vehicles.Model,
    Appointments.AppointmentDate,
    Appointments.AppointmentTime,
    Appointments.Title
FROM Customers
INNER JOIN Vehicles
    ON Customers.CustomerID = Vehicles.CustomerID
INNER JOIN Appointments
    ON Vehicles.VehicleID = Appointments.VehicleID;

--------------------------------------------------
-- 24. Number of vehicles per customer
--------------------------------------------------

SELECT
    Customers.CustomerID,
    Customers.FirstName,
    Customers.LastName,
    COUNT(Vehicles.VehicleID) AS VehiclesOwned
FROM Customers
INNER JOIN Vehicles
    ON Customers.CustomerID = Vehicles.CustomerID
GROUP BY
    Customers.CustomerID,
    Customers.FirstName,
    Customers.LastName;

--------------------------------------------------
-- 25. Repair history
--------------------------------------------------

SELECT
    Customers.FirstName,
    Customers.LastName,
    Vehicles.Brand,
    Vehicles.Model,
    RepairOrders.MileageAtVisit,
    RepairOrders.Status
FROM RepairOrders
INNER JOIN Vehicles
    ON RepairOrders.VehicleID = Vehicles.VehicleID
INNER JOIN Customers
    ON Vehicles.CustomerID = Customers.CustomerID;

--------------------------------------------------
-- 26. Repair orders with assigned mechanic
--------------------------------------------------

SELECT
    RepairOrders.RepairOrderID,
    Employees.FirstName,
    Employees.LastName,
    RepairOrders.Status
FROM RepairOrders
INNER JOIN Employees
    ON RepairOrders.AssignedMechanicID = Employees.EmployeeID;

--------------------------------------------------
-- 27. Repair order items
--------------------------------------------------

SELECT
    RepairOrders.RepairOrderID,
    RepairOrderItems.ItemType,
    RepairOrderItems.Description,
    RepairOrderItems.Quantity,
    RepairOrderItems.Unit,
    RepairOrderItems.UnitPrice
FROM RepairOrders
INNER JOIN RepairOrderItems
    ON RepairOrders.RepairOrderID = RepairOrderItems.RepairOrderID;

--------------------------------------------------
-- 28. Most frequently requested services
--------------------------------------------------

SELECT
    Services.Name,
    COUNT(*) AS TimesRequested
FROM AppointmentServices
INNER JOIN Services
    ON AppointmentServices.ServiceID = Services.ServiceID
GROUP BY Services.Name
ORDER BY TimesRequested DESC;