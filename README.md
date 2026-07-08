# Auto Workshop Management Database

## Project Overview

This project demonstrates the design and implementation of a relational SQL database for an automotive workshop management system.

The database models the daily workflow of an auto repair shop, including customer management, vehicles, appointments, repair orders, employees and workshop services.

The project was built using SQLite and demonstrates database design, normalization and SQL querying.

---

## Technologies

- SQLite
- SQL
- Git
- GitHub
- Visual Studio Code

---

## Project Structure

```
SQL-Data-Analysis/
│
├── README.md
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_insert_sample_data.sql
│   ├── 03_queries.sql
│   └── 04_views.sql
│
├── database/
│   └── workshop.db
│
├── docs/
│   ├── database-schema.md
│   └── business-rules.md
│
└── images/
```

---

## Database Tables

The project contains the following tables:

- Customers
- Vehicles
- Employees
- Appointments
- Services
- AppointmentServices
- RepairOrders
- RepairOrderItems

---

## Features

- Normalized relational database
- Primary Keys
- Foreign Keys
- One-to-Many relationships
- Many-to-Many relationships
- Sample data
- SQL queries
- SQL Views

---

## SQL Topics Covered

The project demonstrates:

- SELECT
- DISTINCT
- WHERE
- LIKE
- BETWEEN
- AND / OR
- ORDER BY
- LIMIT
- COUNT
- AVG
- MIN
- MAX
- GROUP BY
- HAVING
- INNER JOIN
- Multiple INNER JOIN
- SQL Views

---

## Example Business Questions

Examples of questions answered by the database:

- Which customers own multiple vehicles?
- Which vehicle has the highest mileage?
- How many vehicles exist for each brand?
- Which mechanic has the most appointments?
- What services are requested most frequently?
- What is the repair history of a customer?

---

## How to Run

Create the database:

```bash
sqlite3 database/workshop.db < sql/01_create_tables.sql
```

Insert sample data:

```bash
sqlite3 database/workshop.db < sql/02_insert_sample_data.sql
```

Create the views:

```bash
sqlite3 database/workshop.db < sql/04_views.sql
```

Open SQLite:

```bash
sqlite3 database/workshop.db
```

---

## Future Improvements

Possible future enhancements include:

- Parts catalog
- Suppliers
- Inventory management
- Invoice management
- Insurance claims
- Vehicle service history
- Parts ordering integration
- TecDoc integration

---

## Author

Stefania-Anca Bolota