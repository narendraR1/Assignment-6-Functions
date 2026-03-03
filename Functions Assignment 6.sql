create database Assignment6_functions;
use Assignment6_functions;

## Table creation

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    course VARCHAR(50),
    score INT,
    attendance INT,
    join_date DATE,
    city VARCHAR(50)
);

INSERT INTO students VALUES
(1, 'Amit', 'SQL', 85, 90, '2023-06-15', 'Mumbai'),
(2, 'Riya', 'Python', 92, 88, '2023-07-10', 'Delhi'),
(3, 'Rahul', 'SQL', 78, 85, '2023-05-20', 'Mumbai'),
(4, 'Sneha', 'Python', 88, 95, '2023-08-05', 'Chennai'),
(5, 'Karan', 'SQL', 95, 80, '2023-09-12', 'Mumbai'),
(6, 'Neha', 'Python', 70, 75, '2023-04-18', 'Kolkata');

## Q1.  Create a ranking of students based on score (highest first).

SELECT student_name, score,
       RANK() OVER (ORDER BY score DESC) AS ranking
FROM students;

## Q2.  Show each student's score and the previous student’s score (based on score order).

SELECT student_name, score,
       LAG(score) OVER (ORDER BY score DESC) AS previous_score
FROM students;

## Q3. Convert all student names to uppercase and extract the month name from join_date. 

SELECT UPPER(student_name) AS student_name,
       MONTHNAME(join_date) AS join_month
FROM students;

## Q4.  Show each student's name and the next student’s attendance (ordered by attendance).

SELECT student_name, attendance,
       LEAD(attendance) OVER (ORDER BY attendance) AS next_attendance
FROM students;

## Q5. Assign students into 4 performance groups using NTILE().

SELECT student_name, score,
       NTILE(4) OVER (ORDER BY score DESC) AS performance_group
FROM students;

## Q6.  For each course, assign a row number based on attendance (highest first).

SELECT student_name, course, attendance,
       ROW_NUMBER() OVER (PARTITION BY course ORDER BY attendance DESC) AS row_num
FROM students;

## Q7. Calculate the number of days each student has been enrolled (from join_date to today). (Assume current date = '2025-01-01')

SELECT student_name,
       DATEDIFF('2025-01-01', join_date) AS days_enrolled
FROM students;

## Q8.  Format join_date as “Month Year” (e.g., “June 2023”).

SELECT student_name,
       DATE_FORMAT(join_date, '%M %Y') AS formatted_date
FROM students;

## Q9. Replace the city ‘Mumbai’ with ‘MUM’ for display purposes.

SELECT student_name,
       REPLACE(city, 'Mumbai', 'MUM') AS city_display
FROM students;

## Q10. For each course, find the highest score using FIRST_VALUE().

SELECT student_name, course, score,
       FIRST_VALUE(score) OVER (
           PARTITION BY course
           ORDER BY score DESC
       ) AS highest_score_in_course
FROM students;


