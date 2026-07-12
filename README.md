# Airline Flight Management Database Design & Predictive Analytics

## Project Overview
This repository contains a production-grade relational database layout built to manage commercial airline operations. The system handles core transaction pathways including airport routing, aircraft operational assignments, passenger profile mapping, and real-time flight seat bookings.

The database architecture is built using **SQLite**, optimizing data integrity with relational foreign keys, complex validation check constraints, and composite uniqueness indexes.

---

## Entity-Relationship (ER) Diagram
The transactional logic resolves entity mapping constraints via explicit relational cardinality:

* **One-to-Many Relationships:** 
  * `airports` ➔ `flights` (maps separate inbound and outbound routes).
  * `aircraft` ➔ `flights` (assigns inventory hulls to active flights).
  * `flights` ➔ `bookings` (tracks seat inventory on individual routes).
  * `passengers` ➔ `bookings` (associates passenger accounts to active bookings).
* **Associative Transaction Resolution:** The `bookings` entity serves as a resolving matrix between `flights` and `passengers` to protect seat selection parameters.

![ER Diagram](images/er_diagram.png)

---

## Database Schema Design (DDL)

The core relational infrastructure enforces strict structural constraints:
* **Chronological Integrity:** Uses analytical `CHECK` logic forcing `arrives_at > departs_at` to prevent temporal logic paradoxes.
* **Double-Booking Prevention:** A composite structural constraint `UNIQUE(flight_id, seat_no)` guarantees that no two passengers can be assigned the exact same seat on the same flight.

```sql
PRAGMA foreign_keys = ON;

CREATE TABLE airports (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    iata_code CHAR(3) NOT NULL UNIQUE,
    name TEXT NOT NULL,
    city TEXT NOT NULL,
    country TEXT NOT NULL
);

CREATE TABLE aircraft (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    tail_no TEXT NOT NULL UNIQUE,
    model TEXT NOT NULL,
    total_seats INTEGER NOT NULL
);

CREATE TABLE flights (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    flight_no TEXT NOT NULL UNIQUE,
    origin_id INTEGER NOT NULL,
    dest_id INTEGER NOT NULL,
    aircraft_id INTEGER NOT NULL,
    departs_at TEXT NOT NULL,
    arrives_at TEXT NOT NULL,
    base_price REAL NOT NULL,
    FOREIGN KEY (origin_id) REFERENCES airports(id),
    FOREIGN KEY (dest_id) REFERENCES airports(id),
    FOREIGN KEY (aircraft_id) REFERENCES aircraft(id),
    CHECK (arrives_at > departs_at)
);

CREATE TABLE passengers (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    passport_no TEXT NOT NULL UNIQUE,
    full_name TEXT NOT NULL,
    email TEXT UNIQUE,
    nationality TEXT
);

CREATE TABLE bookings (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    flight_id INTEGER NOT NULL,
    passenger_id INTEGER NOT NULL,
    seat_no TEXT,
    class TEXT DEFAULT 'economy',
    booked_at TEXT DEFAULT CURRENT_TIMESTAMP,
    price_paid REAL NOT NULL,
    FOREIGN KEY (flight_id) REFERENCES flights(id),
    FOREIGN KEY (passenger_id) REFERENCES passengers(id),
    UNIQUE(flight_id, seat_no)
);
