# Airline Flight Management Database Design & Predictive Analytics

## Project Description
This project delivers a relational database system designed to manage commercial airline operations, including airports, fleet aircraft assets, flight schedules, passenger details, and ticketing transactions[cite: 1]. The primary goal of the system is to ensure transactional integrity through strict relational constraints—such as enforcing chronological flight timelines (`arrives_at > departs_at`) and preventing multi-passenger seat duplication on a single flight using a composite unique index constraint (`UNIQUE(flight_id, seat_no)`)[cite: 1].

The data architecture is structured around five core tables: `airports`, `aircraft`, `flights`, `passengers`, and `bookings`[cite: 1]. In this architecture, the `bookings` table serves as a crucial resolving transaction bridge that maps the many-to-many relationship between passengers and flights[cite: 1].

The database architecture is built using **SQLite**, optimizing data integrity with relational foreign keys, complex validation check constraints, and composite uniqueness indexes.

---

## What I Did

### 1. Database Architecture & ER Diagram Design
* Designed a relational structure mapping out one-to-many relationships across key entities[cite: 1].
* Configured dual pathways between `airports` and `flights` (`origin_id` and `dest_id`) to track unique route pathways dynamically[cite: 1].
* Isolated passenger profiles from active operations using a standalone transactional table (`bookings`) to serve as a central data hub[cite: 1].

* **One-to-Many Relationships:** 
  * `airports` ➔ `flights` (maps separate inbound and outbound routes).
  * `aircraft` ➔ `flights` (assigns inventory hulls to active flights).
  * `flights` ➔ `bookings` (tracks seat inventory on individual routes).
  * `passengers` ➔ `bookings` (associates passenger accounts to active bookings).
* **Associative Transaction Resolution:** The `bookings` entity serves as a resolving matrix between `flights` and `passengers` to protect seat selection parameters.

![ER Diagram](images/er_diagram.png)

---

### 2. Schema Blueprint Enactments (DDL)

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



```sql

### 3. Dataset Baseline Ingestion (DML)
* Built a mock operational dataset to evaluate edge cases, check validation traps, and test business logic[cite: 1].
* Seeded records capturing global structural metrics across 4 distinct airports, 2 high-capacity commercial aircraft setups, 3 operational flight vectors, 5 individual passenger profiles, and 6 active ticket reservations[cite: 1].

### 4. Analytical Operation Implementations
* Engineered operational commands to handle dynamic business requirements, including updating live seat allocations upon request[cite: 1].
* Designed multiple relational queries utilizing deep table `JOIN` connections, conditional constraints, and `GROUP BY` structural groupings to compile real-time reporting dashboards[cite: 1].
* Developed proactive space-utilization audits, overbooking alert diagnostics, and dynamic fleet inventory logic to monitor cancellations and passenger capacity[cite: 1].

---

## Results

* **Successful Schema Setup:** All data definitions, cascading safety rules, and unique entity validations executed flawlessly across the SQLite environment without any structural errors[cite: 1].
* **Clean Manifest Tracking:** Generated complete flight manifest rosters matching individual flight codes, which successfully verified that dynamic passenger seat updates apply instantly[cite: 1].
* **Automated Financial Tracking:** Generated accurate sales revenue aggregations broken down per unique route, proving the database's capacity for real-time business intelligence reporting[cite: 1].
* **Proactive Capacity Monitoring:** Verified plane asset distribution logic by evaluating seat limits against live bookings; the system dynamically proved that no flights in the mock dataset had breached their physical capacity constraints[cite: 1].
* **Live Inventory Updates:** Successfully processed reservation removal tasks (such as flight cancellations) while dynamically keeping an automated inventory of total booked versus available seating capacity across the entire active fleet[cite: 1].
