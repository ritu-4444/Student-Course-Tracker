
-- Day 6: Student Course Tracker
-- DBMS: MySQL

-- 1. Create and select database
CREATE DATABASE IF NOT EXISTS StudentCourseTracker;
USE StudentCourseTracker;

-- 2. Create Students table
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    year INT NOT NULL
);

-- 3. Create Courses table
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    duration INT NOT NULL,
    instructor VARCHAR(100)
);

-- 4. Create Enrollments table with foreign keys
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- 5. Insert student records
INSERT INTO Students VALUES
(1, 'Aarav Sharma', 'aarav@example.com', 1),
(2, 'Meera Nair', 'meera@example.com', 2),
(3, 'Rohan Verma', 'rohan@example.com', 2),
(4, 'Ananya Iyer', 'ananya@example.com', 3),
(5, 'Kiran Reddy', 'kiran@example.com', 2);

-- 6. Insert course records
INSERT INTO Courses VALUES
(101, 'SQL Foundations', 3, 'Dr. Rao'),
(102, 'Python Programming', 4, 'Dr. Kumar'),
(103, 'Web Development Basics', 2, 'Ms. Priya');

-- 7. Insert enrollment records
INSERT INTO Enrollments VALUES
(1, 1, 101, '2026-08-01'),
(2, 2, 101, '2026-08-01'),
(3, 3, 101, '2026-08-02'),
(4, 1, 102, '2026-08-03'),
(5, 4, 103, '2026-08-04'),
(6, 5, 102, '2026-08-05');

-- 8. Display all students
SELECT * FROM Students;

-- 9. Display selected columns
SELECT name, year FROM Students;

-- 10. Filter students using WHERE
SELECT * FROM Students WHERE year = 1;

-- 11. Sort students by name
SELECT * FROM Students ORDER BY name ASC;

-- 12. Display only 3 records
SELECT * FROM Students LIMIT 3;

-- 13. Count total students
SELECT COUNT(*) AS total_students FROM Students;

-- 14. Group students by academic year
SELECT year, COUNT(*) AS student_count
FROM Students
GROUP BY year;

-- 15. Count total courses
SELECT COUNT(*) AS total_courses FROM Courses;

-- 16. Count enrollments for each course
SELECT course_id, COUNT(*) AS total_enrollments
FROM Enrollments
GROUP BY course_id;

-- 17. Join Students, Courses and Enrollments
SELECT Students.name, Courses.course_name,
       Enrollments.enrollment_date
FROM Enrollments
INNER JOIN Students
ON Enrollments.student_id = Students.student_id
INNER JOIN Courses
ON Enrollments.course_id = Courses.course_id;

-- 18. Display students enrolled in SQL Foundations
SELECT Students.name, Courses.course_name
FROM Enrollments
INNER JOIN Students
ON Enrollments.student_id = Students.student_id
INNER JOIN Courses
ON Enrollments.course_id = Courses.course_id
WHERE Courses.course_name = 'SQL Foundations';

-- 19. Update a student's academic year
UPDATE Students
SET year = 2
WHERE student_id = 3;

-- 20. Verify the updated record
SELECT * FROM Students WHERE student_id = 3;

-- Additional Query 1: Search students by name
SELECT * FROM Students
WHERE name LIKE 'A%';

-- Additional Query 2: Find students enrolled in multiple courses
SELECT Students.student_id, Students.name,
       COUNT(Enrollments.course_id) AS total_courses
FROM Students
INNER JOIN Enrollments
ON Students.student_id = Enrollments.student_id
GROUP BY Students.student_id, Students.name
HAVING COUNT(Enrollments.course_id) > 1;

-- Additional Query 3: Find the most popular course
SELECT Courses.course_name,
       COUNT(Enrollments.enrollment_id) AS total_enrollments
FROM Courses
LEFT JOIN Enrollments
ON Courses.course_id = Enrollments.course_id
GROUP BY Courses.course_id, Courses.course_name
ORDER BY total_enrollments DESC
LIMIT 1;
