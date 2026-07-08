INSERT INTO Customers (
    FirstName,
    LastName,
    Phone,
    Email,
    Address,
    CustomerType,
    ContactPerson,
    ContactPhone
)

VALUES
('Hans', 'Müller', '017612345678', 'hans.mueller@email.de', 'Leipzig', 'Private', NULL, NULL),

('Maria', 'Schmidt', '017612345679', 'maria.schmidt@email.de', 'Leipzig', 'Private', NULL, NULL),

('Auto Logistic', 'GmbH', '0341123456', 'info@autologistic.de', 'Leipzig', 'Business', 'Thomas Weber', '017612345680'),

('Peter', 'Fischer', '017612345681', NULL, 'Halle', 'Private', NULL, NULL),

('Julia', 'Becker', '017612345682', 'julia.becker@email.de', 'Leipzig', 'Private', NULL, NULL);

INSERT INTO Employees (
    FirstName,
    LastName,
    Role
)

VALUES 
('Anca', 'Bolota', 'Service Advisor'),
('Peter', 'Fischer', 'Mechanic'),
('Thomas', 'Weber', 'Mechanic'),
('Michael', 'Hoffmann', 'Manager');

INSERT INTO Vehicles (
    CustomerID,
    VIN,
    LicensePlate,
    Brand,
    Model,
    KBA,
    FirstRegistration,
    TUVExpiration,
    CurrentMileage
)

VALUES
(1,'WBA12345678901234','L-AB123','BMW','320d','0005/ABC','2019-05-15','2027-05-15',152430),

(1,'WVW12345678901234','L-AB456','VW','Golf VII','0008/ABB','2020-01-25','2027-02-20',52430),

(2,'WAU12345678901234','L-MS436','Audi','A4 Avant','0004/ABF','2017-11-20','2026-11-20',98407),

(3,'WBA98765432101234','L-BG555','BMW','X5','0012/XYZ','2021-04-18','2028-04-18',74320),

(4,'WVW56789012345678','HAL-PF88','VW','Passat','0009/KLM','2018-07-12','2026-07-12',167500),

(5,'VF112345678901234','L-JB777','Renault','Clio','0015/RTY','2022-09-03','2029-09-03',28500);

INSERT INTO Services (Name)
VALUES
('Inspection'),
('Oil Change'),
('Wheel Change'),
('Brake Service'),
('Diagnostics'),
('Air Conditioning Service'),
('Timing Belt Replacement'),
('Battery Replacement');

INSERT INTO Appointments (
    VehicleID,
    CreatedByEmployeeID,
    AssignedMechanicID,
    Title,
    AppointmentDate,
    AppointmentTime,
    PreferredPickupTime,
    Status
)
VALUES
(1,1,2,'Oil change and inspection','2026-07-10','08:00','15:00','Planned'),

(2,1,3,'Wheel change','2026-07-10','09:00','12:00','Planned'),

(3,1,2,'Brake noise diagnosis','2026-07-11','08:30','16:00','Planned'),

(4,1,3,'Annual inspection','2026-07-11','10:00','17:00','Planned'),

(5,1,2,'Engine warning light','2026-07-12','08:00','16:30','Planned');

INSERT INTO AppointmentServices
VALUES
(1,2),
(1,1),

(2,3),

(3,5),

(4,1),

(5,5),
(5,4);

INSERT INTO RepairOrders (
    AppointmentID,
    VehicleID,
    AssignedMechanicID,
    MileageAtVisit,
    CustomerComplaint,
    InternalNotes,
    Status
)
VALUES
(1,1,2,152430,'Oil change and inspection','Customer waiting','Open'),

(2,2,3,52430,'Wheel change','Summer wheels','Open'),

(3,3,2,98407,'Brake noise diagnosis','Road test required','Open'),

(4,4,3,74320,'Annual inspection','Check brakes','Open'),

(5,5,2,167500,'Engine warning light','Read fault codes','Open');

INSERT INTO RepairOrderItems (
    RepairOrderID,
    ItemType,
    Description,
    Quantity,
    Unit,
    UnitPrice
)
VALUES

(1,'LABOR','Oil Change',10,'AW',12.50),
(1,'LABOR','Inspection',15,'AW',12.50),
(1,'PART','Oil Filter',1,'pcs',18.90),
(1,'PART','Engine Oil 5W30',5,'L',14.20),

(2,'LABOR','Wheel Change',8,'AW',12.50),

(3,'LABOR','Diagnostics',12,'AW',12.50),

(4,'LABOR','Inspection',18,'AW',12.50),

(5,'LABOR','Diagnostics',15,'AW',12.50);