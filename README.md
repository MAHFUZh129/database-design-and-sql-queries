# EventHive – Event & Ticket Booking Database

> A PostgreSQL relational database project designed to manage users, events, and ticket bookings. This project demonstrates database design principles, entity relationships, constraints, and practical SQL queries.

## Project Overview

EventHive is a PostgreSQL database system for an event and ticket booking platform.

It stores users, events, and booking records while maintaining relationships between event organizers, attendees, and events. The database supports event management, ticket reservations, booking history, and structured data retrieval.

The project demonstrates relational database design using primary keys, foreign keys, constraints, and four fundamental SQL query techniques.

---

## Design Considerations

- The database consists of three tables: `users`, `events`, and `bookings`.
- A user can act as an attendee or an organizer, controlled through the `role` column.
- One organizer can create multiple events, but each event belongs to exactly one organizer.
- One attendee can make multiple bookings, and each booking belongs to one attendee.
- An event can receive multiple bookings, and each booking belongs to one event.
- Users and events have a Many-to-Many (M:N) relationship through the `bookings` junction table.
- Primary keys uniquely identify records, while foreign keys maintain referential integrity.
- User roles and booking statuses are restricted using CHECK constraints.
- Event seat availability must never be negative or exceed the total number of seats.
- Ticket bookings must be greater than zero.
- Booking records store the total booking price at the time of reservation.
- Passwords are stored as hashed values, never as plain text.
- Every table includes `created_at` and `updated_at` timestamps for record tracking.
- SQL queries use parameterized values where applicable to support safe database operations.

---

## Database Tables

### Users Table

Stores information about registered users, including attendees and event organizers.

**Attributes:**

- `id` (Primary Key, auto-generated)
- `name` (required)
- `email` (Unique, required)
- `password` (required, hashed)
- `role` (attendee or organizer, default attendee)
- `created_at` (automatically generated timestamp)
- `updated_at` (automatically updated timestamp)

### Events Table

Stores event information, ticket availability, pricing, and organizer details.

**Attributes:**

- `id` (Primary Key, auto-generated)
- `title` (required)
- `description` (event description)
- `category` (event category)
- `date` (event date)
- `location` (event location)
- `total_seats` (greater than zero)
- `available_seats` (between zero and total_seats)
- `price` (ticket price, non-negative)
- `organizer_id` (Foreign Key referencing users.id)
- `created_at` (automatically generated timestamp)
- `updated_at` (automatically updated timestamp)

### Bookings Table

Stores ticket reservation records and connects attendees with events.

**Attributes:**

- `id` (Primary Key, auto-generated)
- `event_id` (Foreign Key referencing events.id)
- `attendee_id` (Foreign Key referencing users.id)
- `tickets_booked` (greater than zero)
- `total_price` (total booking amount, non-negative)
- `status` (confirmed or cancelled, default confirmed)
- `created_at` (automatically generated timestamp)
- `updated_at` (automatically updated timestamp)

---

## Table Relationships

| Relationship | Forward | Reverse | Meaning |
|---|---|---|---|
| User → Events | 1:N | N:1 | An organizer can create zero or more events. Each event belongs to one organizer. |
| User → Bookings | 1:N | N:1 | An attendee can make zero or more bookings. Each booking belongs to one attendee. |
| Event → Bookings | 1:N | N:1 | An event can receive zero or more bookings. Each booking belongs to one event. |
| Users ↔ Events | M:N | M:N | An attendee can book multiple events, and an event can have multiple attendees. The bookings table connects them and stores additional booking information. |

---

## ERD (Entity Relationship Diagram)

The ERD illustrates the database structure, including tables, primary keys, foreign keys, constraints, and relationships.

**ERD Link:** [View EventHive Database ERD](YOUR_PUBLIC_ERD_URL)

---

## queries.sql Explanation

All four SQL queries are implemented in the `queries.sql` file in the required order.

Each query is labeled using SQL comments (`-- Query 1`, `-- Query 2`, etc.) and follows the assignment's specified column aliases, filtering conditions, and sorting requirements.

### Query 1: INNER JOIN

**Requirement:**

Retrieve booking information along with the attendee's name and the corresponding event title.

**Explanation:**

The `bookings` table is joined with the `users` table using `attendee_id` and with the `events` table using `event_id`.

Both relationships use `INNER JOIN` to retrieve matching records from all three tables.

The query returns booking details together with attendee and event information. The result is sorted according to the required booking ID order.

### Query 2: NOT EXISTS

**Requirement:**

Find events that have never received any bookings.

**Explanation:**

The query uses a correlated subquery with `NOT EXISTS` to check whether a booking record exists for each event.

For every event, the inner query searches the `bookings` table using the matching `event_id`.

`NOT EXISTS` returns only those events for which no matching booking record is found.

This approach identifies events with no booking history.

### Query 3: WHERE

**Requirement:**

Retrieve events that satisfy the assignment's specified filtering conditions.

**Explanation:**

The `WHERE` clause filters event records based on the required conditions.

Multiple conditions can be combined using logical operators such as `AND` and `OR`.

Only events satisfying all specified filtering criteria are included in the result.

The output is sorted according to the required sorting rules.

### Query 4: GROUP BY and HAVING

**Requirement:**

Generate a grouped booking report using aggregate functions.

**Explanation:**

The query uses `GROUP BY` to organize booking records into groups based on the specified grouping column.

Aggregate functions such as `COUNT()` and `SUM()` calculate the required statistics for each group.

The `HAVING` clause filters grouped results based on aggregate conditions, while `WHERE` filters individual records before grouping.

The final result is sorted according to the assignment's specified sorting requirements.

---

## Key Features

- Three-table relational database architecture.
- Proper implementation of primary keys and foreign keys.
- One-to-Many and Many-to-Many relationships.
- Database constraints for data integrity.
- User roles and booking status validation.
- Event seat availability management.
- Booking and attendee information tracking.
- Practical SQL implementation using `INNER JOIN`, `NOT EXISTS`, `WHERE`, `GROUP BY`, `HAVING`, and aggregate functions.
- Structured and readable SQL queries following the assignment requirements.

---

## Project Structure

```text
eventhive-database-assignment/
│
├── README.md
├── queries.sql
└── eventhive-erd.png
```

---

## Viva Video

The viva video contains answers to all four assignment questions.

Each answer is recorded with the camera on and the face visible throughout the answer, following the assignment's recording requirements.

**Viva Video Link:** [Watch EventHive Viva](YOUR_PUBLIC_VIVA_VIDEO_URL)

---

## Submission Links

| Deliverable | Link |
|---|---|
| GitHub Repository | [View Repository](YOUR_GITHUB_REPOSITORY_URL) |
| ERD Diagram | [View ERD](YOUR_PUBLIC_ERD_URL) |
| Viva Video | [Watch Viva](YOUR_PUBLIC_VIVA_VIDEO_URL) |

All three submission links should be publicly accessible and verified in incognito mode.

---

## Conclusion

EventHive demonstrates how a relational database can be designed to manage users, events, and ticket bookings efficiently.

Through proper database relationships, keys, constraints, and SQL queries, this project establishes a structured foundation for an event and ticket booking platform.

It also demonstrates practical understanding of relational database concepts and SQL techniques for retrieving, filtering, joining, and aggregating data.

---

**Project:** EventHive – Event & Ticket Booking Database  
**Database:** PostgreSQL  
