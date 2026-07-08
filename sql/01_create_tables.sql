CREATE TABLE Customers (
    CustomerID INTEGER PRIMARY KEY,
    FirstName TEXT NOT NULL,
    LastName TEXT NOT NULL,
    Phone TEXT,
    Email TEXT,
    Address TEXT,
    CustomerType TEXT NOT NULL,
    ContactPerson TEXT,
    ContactPhone TEXT
);

CREATE TABLE Vehicles (
    VehicleID INTEGER PRIMARY KEY,
    CustomerID INTEGER NOT NULL,
    VIN TEXT NOT NULL UNIQUE,
    LicensePlate TEXT,
    Brand TEXT NOT NULL,
    Model TEXT NOT NULL,
    KBA TEXT,
    FirstRegistration TEXT,
    TUVExpiration TEXT,
    CurrentMileage INTEGER,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)

);

CREATE TABLE Employees (
    EmployeeID INTEGER PRIMARY KEY,
    FirstName TEXT NOT NULL,
    LastName TEXT NOT NULL,
    Role TEXT NOT NULL
);

CREATE TABLE Appointments (
    AppointmentID INTEGER PRIMARY KEY,
    VehicleID INTEGER NOT NULL,
    CreatedByEmployeeID INTEGER NOT NULL,
    AssignedMechanicID INTEGER,
    Title TEXT NOT NULL,
    AppointmentDate TEXT NOT NULL,
    AppointmentTime TEXT NOT NULL,
    PreferredPickupTime TEXT,
    STATUS TEXT NOT NULL,

    FOREIGN KEY (VehicleID) REFERENCES Vehicles(VehicleID),
    FOREIGN KEY (CreatedByEmployeeID) REFERENCES Employees(EmployeeID),
    FOREIGN KEY (AssignedMechanicID) REFERENCES Employees(EmployeeID)
);

CREATE TABLE Services (
    ServiceID INTEGER PRIMARY KEY,
    Name TEXT NOT NULL UNIQUE
);

CREATE TABLE AppointmentServices (
    AppointmentID INTEGER NOT NULL,
    ServiceID INTEGER NOT NULL,

    PRIMARY KEY (AppointmentID, ServiceID),

    FOREIGN KEY (AppointmentID) REFERENCES Appointments(AppointmentID),
    FOREIGN KEY (ServiceID) REFERENCES Services(ServiceID)
);

CREATE TABLE RepairOrders (
    RepairOrderID INTEGER PRIMARY KEY,
    AppointmentID INTEGER NOT NULL,
    VehicleID INTEGER NOT NULL,
    AssignedMechanicID INTEGER,
    MileageAtVisit INTEGER NOT NULL,
    CustomerComplaint TEXT NOT NULL,
    InternalNotes TEXT,
    Status TEXT NOT NULL,

    FOREIGN KEY (AppointmentID) REFERENCES Appointments(AppointmentID),
    FOREIGN KEY (VehicleID) REFERENCES Vehicles(VehicleID),
    FOREIGN KEY (AssignedMechanicID) REFERENCES Employees(EmployeeID)
);

CREATE TABLE RepairOrderItems (
    RepairOrderItemID INTEGER PRIMARY KEY,
    RepairOrderID INTEGER NOT NULL,
    ItemType TEXT NOT NULL,
    Description TEXT NOT NULL,
    Quantity REAL NOT NULL,
    Unit TEXT NOT NULL,
    UnitPrice REAL NOT NULL,

    FOREIGN KEY (RepairOrderID) REFERENCES RepairOrders(RepairOrderID)
);