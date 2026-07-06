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