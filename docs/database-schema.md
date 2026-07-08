# Auto Workshop Management Database

## Project Overview

This project models the database of an automotive workshop management system.

The goal is to provide a normalized relational database that manages:

- Customers
- Vehicles
- Employees
- Appointments
- Repair Orders
- Services
- Repair Order Items

The project is built using SQLite and SQL and demonstrates:

- Database Design
- Database Normalization
- Primary Keys
- Foreign Keys
- One-to-Many Relationships
- Many-to-Many Relationships
- SQL Queries
- Views
- Data Analysis

---

# Database Tables

## Customers

Stores customer information.

| Column | Type |
|---------|------|
| CustomerID | INTEGER |
| FirstName | TEXT |
| LastName | TEXT |
| Phone | TEXT |
| Email | TEXT |
| Address | TEXT |
| CustomerType | TEXT |
| ContactPerson | TEXT |
| ContactPhone | TEXT |

---

## Vehicles

Stores all customer vehicles.

Relationship:

Customers (1) → Vehicles (Many)

Important business rule:

- Every vehicle belongs to one customer.
- A customer can own multiple vehicles.
- CurrentMileage stores the latest known mileage.

---

## Employees

Stores workshop employees.

Roles include:

- Service Advisor
- Mechanic
- Manager

---

## Appointments

Stores workshop appointments.

Business rules:

- Every appointment belongs to one vehicle.
- Every appointment is created by one employee.
- Every appointment can have one assigned mechanic.
- Every appointment can include multiple services.

---

## Services

Stores predefined workshop services.

Examples:

- Inspection
- Oil Change
- Diagnostics
- Wheel Change

---

## AppointmentServices

Junction table between Appointments and Services.

Relationship:

Appointments (Many)

↓

AppointmentServices

↑

Services (Many)

---

## RepairOrders

Stores workshop repair orders.

Business rules:

- A repair order is usually created from an appointment.
- Stores the vehicle mileage at arrival.
- Stores customer complaint.
- Stores internal workshop notes.

MileageAtVisit creates the historical mileage record.

---

## RepairOrderItems

Stores every line of the repair order.

Each item can be either:

- PART
- LABOR

Business rule:

Labor is displayed before parts inside a repair order.

Examples:

| Type | Description | Quantity | Unit |
|------|-------------|---------:|------|
| LABOR | Oil Change | 10 | AW |
| LABOR | Diagnostics | 5 | AW |
| PART | Oil Filter | 1 | pcs |
| PART | Engine Oil | 5 | L |

---

# Relationships

Customers
│
└── Vehicles
        │
        └── Appointments
                │
                ├── AppointmentServices ─── Services
                │
                └── RepairOrders
                        │
                        └── RepairOrderItems

Employees
│
├── Appointments
└── RepairOrders

---

# Future Improvements

Possible future extensions:

- Parts catalog
- Suppliers
- Inventory management
- Invoices
- Payments
- Insurance claims
- Vehicle history
- Parts ordering
- TecDoc integration