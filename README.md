
# Airline Flight Management Database

## Project Description

This project delivers a relational database system designed to manage core airline operations including airport management, aircraft inventory, flight scheduling, passenger records, and ticket bookings.

The system was designed with a strong focus on **data integrity**, **business rule enforcement**, and **operational reporting** through the use of relational constraints, foreign keys, validation checks, and analytical SQL queries.

Key business rules implemented include:

* Preventing invalid flight schedules using chronological validation (`arrives_at > departs_at`)
* Preventing duplicate seat assignments using a composite uniqueness constraint (`UNIQUE(flight_id, seat_no)`)
* Enforcing referential integrity across all operational entities using foreign keys
* Automatically tracking booking creation timestamps

The database architecture is implemented using **SQLite** and follows relational database design best practices.

---

## Technologies Used

* SQLite
* SQL (DDL & DML)
* DB Browser for SQLite
* Entity Relationship Modeling (ERD)
* Relational Database Design

---

## Database Architecture

The database consists of five core entities:

* **Airports** — Stores airport metadata and IATA codes.
* **Aircraft** — Maintains fleet inventory and seating capacities.
* **Flights** — Manages routes, schedules, and pricing information.
* **Passengers** — Stores customer information and identification details.
* **Bookings** — Handles reservations, seat assignments, and ticket purchases.

### Entity Relationships

| Relationship                     | Cardinality |
| -------------------------------- | ----------- |
| Airports → Flights (Origin)      | One-to-Many |
| Airports → Flights (Destination) | One-to-Many |
| Aircraft → Flights               | One-to-Many |
| Flights → Bookings               | One-to-Many |
| Passengers → Bookings            | One-to-Many |

The `bookings` table acts as a junction table that resolves the many-to-many relationship between passengers and flights.

![ER Diagram](images/er_diagram.png)

---

## Database Features

### Data Integrity Constraints

* Unique airport IATA codes
* Unique aircraft registration numbers
* Unique passenger passport numbers
* Unique seat assignments per flight
* Automatic booking timestamps
* Default travel class assignment
* Flight schedule validation checks

### Business Rules Implemented

* Flights cannot arrive before departure time.
* Two passengers cannot occupy the same seat on the same flight.
* Every booking must belong to an existing passenger and an existing flight.
* Every flight must be linked to valid airports and an assigned aircraft.

---

## Sample Dataset

To validate business rules and query performance, the database was populated with:

* **4 Airports**
* **2 Aircraft Types**
* **3 Operational Flights**
* **5 Passenger Profiles**
* **6 Active Bookings**

This dataset was used to test relational integrity, booking workflows, and analytical reporting queries.

---

## Analytical Queries Implemented

### Seat Change Requests

Updated passenger seat assignments while maintaining seat uniqueness constraints.

### Flight Manifest Generation

Generated passenger manifests containing passenger names and seat allocations for individual flights.

### Revenue Reporting

Calculated total revenue generated per flight using aggregation queries.

### Capacity Monitoring

Identified flights operating at full seating capacity by comparing booking counts against aircraft seating limits.

### Booking Cancellation Workflow

Processed booking deletions and dynamically recalculated seat availability.

---

## Results

### Successful Schema Deployment

The complete database schema was implemented successfully in SQLite with all foreign keys, constraints, and validation rules functioning as expected.

### Data Integrity Validation

All business constraints performed correctly during testing:

* Invalid flight schedules were rejected.
* Duplicate seat assignments were prevented.
* Foreign key violations were blocked automatically.
* Unique passenger and aircraft identifiers were enforced.

### Flight Manifest Reporting

Successfully generated flight manifests containing passenger names and assigned seat numbers for operational flights.

### Revenue Analytics

Implemented revenue aggregation queries capable of calculating total ticket sales for each flight route.

### Capacity Analysis

Developed occupancy monitoring queries to compare active bookings against aircraft capacity.

Testing confirmed that no flights in the sample dataset exceeded seating capacity, validating the effectiveness of booking constraints.

### Dynamic Booking Management

Successfully processed booking modifications and cancellations while maintaining accurate seat availability records.

---

## Skills Demonstrated

* Relational Database Design
* Entity Relationship Modeling
* Database Normalization
* SQL Query Development
* Foreign Key Management
* Constraint Implementation
* Data Validation
* Aggregation Queries
* Business Intelligence Reporting
* Transactional Data Modeling

---

## Future Improvements

Potential extensions for future development include:

* Dynamic ticket pricing models
* Customer loyalty programs
* Multi-city itinerary support
* Flight delay tracking
* Aircraft maintenance scheduling
* Real-time booking APIs
* Predictive demand forecasting using machine learning

---
