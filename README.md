
# Airline Flight Management Database

A relational database system built with **SQLite** to manage airline operations, including airports, aircraft, flights, passengers, and bookings. The project demonstrates database design principles, normalization, SQL querying, and business rule implementation through a realistic airline reservation scenario.

---

## Project Overview

This project models the core operations of an airline reservation system by designing a normalized relational database that supports:

* Airport management
* Aircraft inventory
* Flight scheduling
* Passenger records
* Seat reservations
* Revenue tracking
* Capacity monitoring

The database emphasizes **data integrity**, **referential consistency**, and **business rule enforcement** through primary keys, foreign keys, validation constraints, and SQL queries.

---

## Technologies Used

* SQLite
* SQL (DDL & DML)
* DB Browser for SQLite
* Entity Relationship (ER) Modeling

---

## Database Schema

The database contains five interconnected tables:

| Table          | Description                                  |
| -------------- | -------------------------------------------- |
| **airports**   | Stores airport information and IATA codes    |
| **aircraft**   | Stores aircraft details and seating capacity |
| **flights**    | Stores flight schedules, routes, and pricing |
| **passengers** | Stores passenger information                 |
| **bookings**   | Records reservations and seat assignments    |

### Relationships

* One Airport → Many Flights (Origin)
* One Airport → Many Flights (Destination)
* One Aircraft → Many Flights
* One Flight → Many Bookings
* One Passenger → Many Bookings

The **bookings** table serves as a junction table connecting passengers and flights.
![ER Diagram](images/er_diagram.png)

---

## Database Constraints

To ensure data quality and consistency, the schema implements:

* Primary Keys
* Foreign Keys
* UNIQUE constraints
* CHECK constraints
* DEFAULT values

Business rules enforced include:

* Flight arrival time must be later than departure time.
* Airport IATA codes must be unique.
* Aircraft tail numbers must be unique.
* Passenger passport numbers must be unique.
* Flight numbers must be unique.
* A seat cannot be assigned to more than one passenger on the same flight.
* Booking timestamps are generated automatically.

---

## Sample Dataset

The database was populated with realistic airline data for testing and analysis.

| Data       | Records |
| ---------- | ------- |
| Airports   | 4       |
| Aircraft   | 2       |
| Flights    | 3       |
| Passengers | 5       |
| Bookings   | 6       |

---

## SQL Operations Performed

### Create Database Schema (DDL)

Designed and implemented a normalized relational schema with integrity constraints and foreign key relationships.

### Populate Database (DML)

Inserted sample operational data representing airports, aircraft, scheduled flights, passengers, and bookings.

### Update Operations

* Updated passenger seat assignments while maintaining seat uniqueness.

### Reporting Queries

Developed SQL queries to generate:

* Flight passenger manifests
* Passenger seat assignments
* Revenue generated per flight
* Aircraft occupancy reports
* Available seats after booking cancellations

### Delete Operations

Simulated booking cancellations and verified seat availability updates.

---

## Example Business Questions Answered

* Which passengers are booked on a particular flight?
* How much revenue has each flight generated?
* Which aircraft are fully booked?
* How many seats remain available on each flight?
* How are seat assignments updated after booking changes?
* How does cancelling a booking affect flight occupancy?

---

## Results

The project successfully demonstrates the implementation of a production-style relational database with enforced business rules and analytical reporting.

### Key Achievements

* Designed a normalized relational database consisting of **5 interconnected tables**.
* Successfully implemented **primary keys, foreign keys, UNIQUE constraints, CHECK constraints, and DEFAULT values**.
* Enforced referential integrity across all airline entities.
* Prevented duplicate seat assignments using a composite unique constraint (`UNIQUE(flight_id, seat_no)`).
* Validated flight schedules by ensuring arrival times occur after departure times.
* Populated the database with realistic operational data for testing.
* Updated booking records while preserving database consistency.
* Generated passenger manifests using multi-table JOIN operations.
* Calculated total revenue per flight using aggregate SQL functions.
* Compared aircraft seating capacity against active bookings to identify fully booked flights.
* Simulated booking cancellations and dynamically recalculated seat availability.
* Verified that all SQL statements executed successfully within SQLite without violating integrity constraints.

---

## SQL Concepts Demonstrated

* CREATE TABLE
* INSERT
* UPDATE
* DELETE
* INNER JOIN
* LEFT JOIN
* GROUP BY
* Aggregate Functions (`SUM`, `COUNT`)
* PRIMARY KEY
* FOREIGN KEY
* UNIQUE Constraints
* CHECK Constraints
* DEFAULT Values
* Referential Integrity
* Relational Database Design
* Database Normalization

---

## Repository Structure

```text
Airline-Flight-Management-Database/
│
├── schema.sql                # Database schema and table creation            
├── analytical_queries.sql    # SQL queries and reports
├── images/
│   └── er_diagram.png
├── README.md
```

---

## Future Enhancements

Possible future improvements include:

* Passenger loyalty program
* Dynamic ticket pricing
* Flight delay tracking
* Aircraft maintenance records
* Multi-leg flight itineraries
* User authentication
* REST API integration
* Interactive Power BI or Tableau dashboard
* Predictive demand forecasting using machine learning

---


