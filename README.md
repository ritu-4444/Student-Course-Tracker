# Student Course Tracker (Day 6 SQL Project)

A relational database built using MySQL to manage student details, available courses, and student enrollments.

---

## Project Overview

This project uses a three-table relational database with primary and foreign keys:

- **Students:** Stores student details (`student_id` PK, `name`, `email`, `year`).
- **Courses:** Stores course information (`course_id` PK, `course_name`, `duration`, `instructor`).
- **Enrollments:** Connects students and courses (`enrollment_id` PK, `student_id` FK, `course_id` FK, `enrollment_date`).

---

## Database Details

- Database Name: `StudentCourseTracker`
- DBMS: MySQL 8.0
- Total Students: 5
- Total Courses: 3
- Total Enrollments: 6

---

## How to Run (MySQL CLI)

1. Open MySQL Command Line Client.
2. Select the database:

   `USE StudentCourseTracker;`

3. Execute the SQL statements from `student_course_tracker.sql`.
4. Run the queries to view and analyse the results.

---

## Queries Included

1. Display all student records using `SELECT`.
2. Retrieve selected student and course columns.
3. Filter students using `WHERE`.
4. Sort student records alphabetically using `ORDER BY`.
5. Display limited records using `LIMIT`.
6. Count total students and courses using `COUNT()`.
7. Group students by academic year using `GROUP BY`.
8. Count course enrollments using aggregate functions.
9. Display student and course details using `INNER JOIN`.
10. Find students enrolled in SQL Foundations.
11. Update a student's academic year and verify using `SELECT`.

---

## Additional Features

1. **Student Name Search:** Search for students whose names begin with a specific letter using `LIKE`.
2. **Multiple Course Enrollment:** Identify students enrolled in more than one course using `GROUP BY` and `HAVING`.
3. **Most Popular Course:** Find the course with the highest number of enrollments using `JOIN`, `COUNT()`, and `ORDER BY`.

---

## Reflection

- **What was easiest:** Creating tables, inserting sample records, and writing basic SQL queries.
- **What was challenging:** Understanding joins and grouping related records across multiple tables.
- **What I learned:** How primary keys and foreign keys establish relationships between tables and how SQL queries can retrieve, update, and analyse related data.
