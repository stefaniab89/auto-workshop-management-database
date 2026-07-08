--------------------------------------------------
-- VIEW 1 - Customer Vehicles
--------------------------------------------------

CREATE VIEW CustomerVehicles AS
SELECT
    Customers.CustomerID,
    Customers.FirstName,
    Customers.LastName,
    Vehicles.VehicleID,
    Vehicles.Brand,
    Vehicles.Model,
    Vehicles.LicensePlate,
    Vehicles.CurrentMileage
FROM Customers
INNER JOIN Vehicles
    ON Customers.CustomerID = Vehicles.CustomerID;

--------------------------------------------------
-- VIEW 2 - Appointment Schedule
--------------------------------------------------

CREATE VIEW AppointmentSchedule AS
SELECT
    Appointments.AppointmentDate,
    Appointments.AppointmentTime,
    Appointments.Title,
    Vehicles.Brand,
    Vehicles.Model,
    Vehicles.LicensePlate,
    Employees.FirstName,
    Employees.LastName
FROM Appointments
INNER JOIN Vehicles
    ON Appointments.VehicleID = Vehicles.VehicleID
INNER JOIN Employees
    ON Appointments.AssignedMechanicID = Employees.EmployeeID;

--------------------------------------------------
-- VIEW 3 - Repair History
--------------------------------------------------

CREATE VIEW RepairHistory AS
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
-- VIEW 4 - Repair Order Details
--------------------------------------------------

CREATE VIEW RepairOrderDetails AS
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
-- VIEW 5 - Mechanic Workload
--------------------------------------------------

CREATE VIEW MechanicWorkload AS
SELECT
    Employees.EmployeeID,
    Employees.FirstName,
    Employees.LastName,
    COUNT(Appointments.AppointmentID) AS TotalAppointments
FROM Employees
INNER JOIN Appointments
    ON Employees.EmployeeID = Appointments.AssignedMechanicID
GROUP BY
    Employees.EmployeeID,
    Employees.FirstName,
    Employees.LastName;