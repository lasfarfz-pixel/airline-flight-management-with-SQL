
-- ==========================================
-- PART 2: DATABASE SCHEMA (DDL)
-- ==========================================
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

-- ==========================================
-- PART 3: INITIAL DATA POPULATION (DML)
-- ==========================================
INSERT INTO airports (iata_code, name, city, country) VALUES
('JFK', 'John F. Kennedy International Airport', 'New York', 'USA'),
('LHR', 'London Heathrow Airport', 'London', 'UK'),
('DXB', 'Dubai International Airport', 'Dubai', 'UAE'),
('SIN', 'Singapore Changi Airport', 'Singapore', 'Singapore');

INSERT INTO aircraft (tail_no, model, total_seats) VALUES
('N123AA', 'Boeing 737-800', 180),
('A6-EEA', 'Airbus A380-800', 500);

INSERT INTO flights (flight_no, origin_id, dest_id, aircraft_id, departs_at, arrives_at, base_price) VALUES
('AA101', 1, 2, 1, '2026-07-15 08:00:00', '2026-07-15 20:00:00', 500.00),
('EK202', 3, 1, 2, '2026-07-16 02:00:00', '2026-07-16 14:00:00', 1000.00),
('SQ303', 4, 3, 2, '2026-07-17 23:00:00', '2026-07-18 06:00:00', 750.00);

INSERT INTO passengers (passport_no, full_name, email, nationality) VALUES
('P10001', 'John Smith', 'john@email.com', 'USA'),
('P10002', 'Emma Brown', 'emma@email.com', 'UK'),
('P10003', 'Ali Hassan', 'ali@email.com', 'UAE'),
('P10004', 'Chen Wei', 'chen@email.com', 'China'),
('P10005', 'Maria Garcia', 'maria@email.com', 'Spain');

INSERT INTO bookings (flight_id, passenger_id, seat_no, class, price_paid) VALUES
(1, 1, '12A', 'economy', 650),
(1, 2, '12B', 'economy', 650),
(2, 3, '1A', 'business', 1200),
(2, 4, '1B', 'business', 1200),
(3, 5, '22C', 'economy', 900),
(3, 1, '22D', 'economy', 900);
