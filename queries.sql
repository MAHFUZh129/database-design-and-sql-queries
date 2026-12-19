-- Query 1 · Booking history
SELECT * FROM users;

SELECT * FROM events;

SELECT * FROM bookings;

-- Return the booking ID, attendee’s name, event ID, event title, ticket quantity, original booking total, and status for every booking. Include cancelled bookings and order by booking ID from lowest to highest.
-- Required columns: booking_id, attendee_name, event_id, event_title, tickets_booked, total_price, status



SELECT
 b.id AS booking_id,
 u.name AS attendee_name,
 b.event_id AS event_id,
 e.title AS event_title,
 b.tickets_booked as tickets_booked,
 b.total_price as total_price,
 b.status as status
 FROM bookings AS b 
 INNER JOIN users AS u ON b.attendee_id = u.id
 INNER JOIN events AS e ON b.event_id = e.id
 ORDER BY b.id ASC