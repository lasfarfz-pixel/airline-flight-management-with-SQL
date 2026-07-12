-- =======================================================================
-- PART 4: ANALYTICAL QUERIES & EXECUTION SCRIPTS
-- =======================================================================

-- Task 1: UPDATE a Booking's seat_no (Seat Change Request)
-- Scenario: Modify the seat assignment on booking ID 1 to seat '14A'.
UPDATE bookings
SET seat_no = '14A'
WHERE id = 1;


-- Task 2: SELECT All Bookings for a Flight with Passenger Names & Seat Numbers
-- Scenario: Generate a clean manifest list for Flight 'AA101' to confirm seat update results.
SELECT
    f.flight_no,
    p.full_name,
    b.seat_no
FROM bookings b
JOIN passengers p ON b.passenger_id = p.id
JOIN flights f ON b.flight_id = f.id
WHERE f.flight_no = 'AA101';


-- Task 3: SELECT Total Revenue Per Flight
-- Scenario: Aggregate total transactional fares received per unique route.
SELECT
    f.flight_no,
    SUM(b.price_paid) AS total_revenue
FROM flights f
JOIN bookings b ON f.id = b.flight_id
GROUP BY f.flight_no;


-- Task 4: SELECT Flights That Are Fully Booked
-- Scenario: Retrieve flights where active bookings match the total passenger capacity of the assigned plane.
SELECT
    f.flight_no,
    COUNT(b.id) AS booked_seats,
    a.total_seats
FROM flights f
JOIN aircraft a ON f.aircraft_id = a.id
LEFT JOIN bookings b ON f.id = b.flight_id
GROUP BY f.flight_no, a.total_seats
HAVING COUNT(b.id) = a.total_seats;


-- Task 5: DELETE a Cancelled Booking and Check Seat Availability Updates
-- Scenario: Delete booking ID 6 (SQ303 cancellation), then run a dynamic space-utilization inventory report.
DELETE FROM bookings
WHERE id = 6;

SELECT
    f.flight_no,
    a.total_seats,
    COUNT(b.id) AS booked_seats,
    (a.total_seats - COUNT(b.id)) AS available_seats
FROM flights f
JOIN aircraft a ON f.aircraft_id = a.id
LEFT JOIN bookings b ON f.id = b.flight_id
GROUP BY f.flight_no, a.total_seats;
