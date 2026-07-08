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
(
    1,
    'WBA12345678901234',
    'L-AB123',
    'BMW',
    '320d',
    '0005/ABC',
    '2019-05-15',
    '2027-05-15',
    152430
),
(
    1,
    'WAUZZZ45678901234',
    'L-AB456',
    'VW',
    'Golf',
    '0008/ABB',
    '2020-01-25',
    '2027-02-20',
    52430
),
(
    2,
    'WAUZZZ45698501234',
    'L-MS436',
    'Audi',
    'A4',
    '0004/ABF',
    '2017-11-20',
    '2026-11-20',
    98407
)