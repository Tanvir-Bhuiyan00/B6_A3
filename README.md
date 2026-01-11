# 🚗 Vehicle Rental System – Database Design & SQL Queries

## 📌 Project Overview

This project implements a **Vehicle Rental System database** designed to manage users, vehicles, and rental bookings efficiently.  
It demonstrates proper **relational database design**, **ERD relationships**, and **SQL querying techniques** such as `JOIN`, `EXISTS`, `WHERE`, `GROUP BY`, and `HAVING`.

The system supports real-world rental scenarios including:

- User role management (Admin & Customer)
- Vehicle availability tracking
- Rental bookings with cost calculation
- Querying data for reporting and analysis

---

## 🗂 Database Schema

### 1️⃣ Users Table

Stores all system users.

**Key Fields**

- `id` – Primary Key
- `name`, `email`, `password`, `phone_number`
- `user_role` – Admin or Customer
- Email is **unique** to prevent duplicate accounts

---

### 2️⃣ Vehicles Table

Stores all rental vehicles.

**Key Fields**

- `id` – Primary Key
- `vehicle_name`, `type` (car/bike/truck), `model`
- `registration_number` – **Unique**
- `rental_price_per_day`
- `availability_status` – available / rented / maintenance

---

### 3️⃣ Bookings Table

Stores rental booking records.

**Key Fields**

- `id` – Primary Key
- `user_id` – Foreign Key → `Users(id)`
- `vehicle_id` – Foreign Key → `Vehicles(id)`
- `start_date`, `end_date`
- `booking_status`
- `total_cost`

---

## 🔗 ERD Relationships

- **One-to-Many**: One User → Many Bookings
- **Many-to-One**: Many Bookings → One Vehicle
- **Logical One-to-One**: Each Booking connects exactly one User and one Vehicle

---

## 📄 SQL Queries Explanation (`queries.sql`)

### 🔹 Query 1: Retrieve Booking Details (INNER JOIN)

**Purpose:**  
Retrieve booking details along with the **customer name** and **vehicle name**.

**Concepts Used:** `INNER JOIN`

```sql
SELECT b.*, u.name AS customer_name, v.vehicle_name
FROM Bookings AS b
INNER JOIN Users AS u ON b.user_id = u.id
INNER JOIN Vehicles AS v ON b.vehicle_id = v.id;
```

**Explanation:**
This query joins the Bookings, Users, and Vehicles tables to display complete booking information in a single result set.

### 🔹 Query 2: Vehicles Never Booked (NOT EXISTS)

**Purpose:**
Find vehicles that have never been booked.

**Concepts Used:** `NOT EXISTS`

```sql
SELECT *
FROM Vehicles AS v
WHERE NOT EXISTS (
    SELECT 1
    FROM Bookings AS b
    WHERE b.vehicle_id = v.id
);
```

**Explanation:**
The query checks for vehicles whose IDs do not appear in the Bookings table.

### 🔹 Query 3: Available Vehicles by Type

**Purpose:**
Retrieve all available vehicles of a specific type (e.g., cars).
**Concepts Used:** `SELECT`, `WHERE`

```sql
SELECT *
FROM Vehicles
WHERE type = 'car'
AND availability_status = 'available';
```

**Explanation:**
Filters vehicles based on type and availability status.

### 🔹 Query 4: Vehicles with More Than 2 Bookings

**Purpose:**
Find vehicles that have been booked more than two times.
**Concepts Used:** `GROUP BY`, `HAVING` , `COUNT`

```sql
SELECT
    vehicle_id,
    COUNT(*) AS total_bookings
FROM Bookings
GROUP BY vehicle_id
HAVING COUNT(*) > 2;
```

**Explanation:**
Groups bookings by vehicle and filters results using the HAVING clause.
