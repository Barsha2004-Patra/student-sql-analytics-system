-- ============================================================
-- PROJECT: Student Performance & Engagement Analytics System
-- Author  : [Your Name] | Roll No: [Your Roll No] | Batch: [Your Batch]
-- Version : 1.0
-- ============================================================

-- ============================================================
-- SECTION 1: DATABASE & TABLE CREATION
-- ============================================================

CREATE DATABASE IF NOT EXISTS student_analytics_db;
USE student_analytics_db;

-- ---------------------------------------------------------
-- TABLE 1: students
-- Stores core student profile data
-- ---------------------------------------------------------
CREATE TABLE students (
    student_id    INT PRIMARY KEY AUTO_INCREMENT,
    full_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(100) UNIQUE NOT NULL,
    branch        VARCHAR(60)  NOT NULL,   -- e.g. CSE, ECE, MBA
    year_of_study INT          NOT NULL,   -- 1 / 2 / 3 / 4
    city          VARCHAR(60),
    gender        CHAR(1),                 -- M / F / O
    admission_year INT
);

-- ---------------------------------------------------------
-- TABLE 2: courses
-- Stores course catalogue
-- ---------------------------------------------------------
CREATE TABLE courses (
    course_id     INT PRIMARY KEY AUTO_INCREMENT,
    course_code   VARCHAR(15) UNIQUE NOT NULL,
    course_name   VARCHAR(120) NOT NULL,
    credits       INT NOT NULL,
    department    VARCHAR(60),
    course_type   VARCHAR(30)   -- Core / Elective / Lab
);

-- ---------------------------------------------------------
-- TABLE 3: enrollments
-- Many-to-many bridge: which student is in which course
-- ---------------------------------------------------------
CREATE TABLE enrollments (
    enrollment_id  INT PRIMARY KEY AUTO_INCREMENT,
    student_id     INT NOT NULL,
    course_id      INT NOT NULL,
    semester       VARCHAR(15) NOT NULL,  -- e.g. 2024-ODD
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id)  REFERENCES courses(course_id)
);

-- ---------------------------------------------------------
-- TABLE 4: attendance
-- Per-student per-course attendance tracking
-- ---------------------------------------------------------
CREATE TABLE attendance (
    attendance_id         INT PRIMARY KEY AUTO_INCREMENT,
    student_id            INT NOT NULL,
    course_id             INT NOT NULL,
    total_classes_held    INT NOT NULL,
    classes_attended      INT NOT NULL,
    attendance_percentage DECIMAL(5,2) GENERATED ALWAYS AS
                          (ROUND((classes_attended / total_classes_held) * 100, 2)) STORED,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id)  REFERENCES courses(course_id)
);

-- ---------------------------------------------------------
-- TABLE 5: marks
-- Per-student per-course assessment records
-- ---------------------------------------------------------
CREATE TABLE marks (
    mark_id      INT PRIMARY KEY AUTO_INCREMENT,
    student_id   INT NOT NULL,
    course_id    INT NOT NULL,
    semester     VARCHAR(15) NOT NULL,
    mid_marks    DECIMAL(5,2),
    end_marks    DECIMAL(5,2),
    total_marks  DECIMAL(5,2) GENERATED ALWAYS AS (mid_marks + end_marks) STORED,
    grade        VARCHAR(3),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id)  REFERENCES courses(course_id)
);


-- ============================================================
-- SECTION 2: DATA INSERTION
-- ============================================================

-- Students (18 records across CSE, ECE, MBA, DS branches)
INSERT INTO students (full_name, email, branch, year_of_study, city, gender, admission_year) VALUES
('Aarav Sharma',     'aarav.sharma@college.edu',    'CSE', 2, 'Delhi',      'M', 2023),
('Priya Nair',       'priya.nair@college.edu',      'CSE', 2, 'Kochi',      'F', 2023),
('Rohan Mehta',      'rohan.mehta@college.edu',     'ECE', 3, 'Mumbai',     'M', 2022),
('Sneha Patel',      'sneha.patel@college.edu',     'CSE', 1, 'Ahmedabad',  'F', 2024),
('Karan Singh',      'karan.singh@college.edu',     'MBA', 1, 'Chandigarh', 'M', 2024),
('Divya Rao',        'divya.rao@college.edu',       'DS',  2, 'Bangalore',  'F', 2023),
('Arjun Verma',      'arjun.verma@college.edu',     'CSE', 3, 'Lucknow',    'M', 2022),
('Meera Iyer',       'meera.iyer@college.edu',      'ECE', 2, 'Chennai',    'F', 2023),
('Nikhil Gupta',     'nikhil.gupta@college.edu',    'DS',  3, 'Pune',       'M', 2022),
('Tanvi Joshi',      'tanvi.joshi@college.edu',     'MBA', 2, 'Jaipur',     'F', 2023),
('Siddharth Das',    'siddharth.das@college.edu',   'CSE', 4, 'Kolkata',    'M', 2021),
('Ananya Kapoor',    'ananya.kapoor@college.edu',   'CSE', 1, 'Noida',      'F', 2024),
('Rahul Tiwari',     'rahul.tiwari@college.edu',    'ECE', 4, 'Bhopal',     'M', 2021),
('Pooja Desai',      'pooja.desai@college.edu',     'DS',  1, 'Surat',      'F', 2024),
('Vivek Malhotra',   'vivek.malhotra@college.edu',  'MBA', 2, 'Delhi',      'M', 2023),
('Ishita Bose',      'ishita.bose@college.edu',     'CSE', 3, 'Kolkata',    'F', 2022),
('Amit Pandey',      'amit.pandey@college.edu',     'DS',  4, 'Varanasi',   'M', 2021),
('Riya Chaudhary',   'riya.chaudhary@college.edu',  'ECE', 1, 'Agra',       'F', 2024);

-- Courses (6 records)
INSERT INTO courses (course_code, course_name, credits, department, course_type) VALUES
('CS501',  'Database Management Systems',       4, 'CSE',        'Core'),
('CS502',  'Python for Data Analytics',         3, 'CSE/DS',     'Elective'),
('EC401',  'Embedded Systems Design',           4, 'ECE',        'Core'),
('DS301',  'Machine Learning Fundamentals',     4, 'DS',         'Core'),
('MB201',  'Business Intelligence & Analytics', 3, 'MBA',        'Elective'),
('CS503',  'Cloud Computing & DevOps',          3, 'CSE',        'Elective');

-- Enrollments (students enrolled in multiple courses — allows multi-course queries)
INSERT INTO enrollments (student_id, course_id, semester, enrollment_date) VALUES
(1,  1, '2024-ODD', '2024-07-15'), (1,  2, '2024-ODD', '2024-07-15'),
(2,  1, '2024-ODD', '2024-07-15'), (2,  6, '2024-ODD', '2024-07-16'),
(3,  3, '2024-ODD', '2024-07-15'), (3,  4, '2024-ODD', '2024-07-17'),
(4,  1, '2024-ODD', '2024-07-15'), (4,  2, '2024-ODD', '2024-07-15'),
(5,  5, '2024-ODD', '2024-07-16'), (5,  2, '2024-ODD', '2024-07-16'),
(6,  4, '2024-ODD', '2024-07-15'), (6,  2, '2024-ODD', '2024-07-15'),
(7,  1, '2024-ODD', '2024-07-15'), (7,  6, '2024-ODD', '2024-07-18'),
(8,  3, '2024-ODD', '2024-07-15'), (8,  4, '2024-ODD', '2024-07-15'),
(9,  4, '2024-ODD', '2024-07-15'), (9,  5, '2024-ODD', '2024-07-16'),
(10, 5, '2024-ODD', '2024-07-16'), (10, 2, '2024-ODD', '2024-07-16'),
(11, 1, '2024-ODD', '2024-07-15'), (11, 6, '2024-ODD', '2024-07-15'),
(12, 1, '2024-ODD', '2024-07-15'), (12, 2, '2024-ODD', '2024-07-17'),
(13, 3, '2024-ODD', '2024-07-15'), (13, 6, '2024-ODD', '2024-07-15'),
(14, 4, '2024-ODD', '2024-07-15'), (14, 2, '2024-ODD', '2024-07-16'),
(15, 5, '2024-ODD', '2024-07-16'), (15, 6, '2024-ODD', '2024-07-18'),
(16, 1, '2024-ODD', '2024-07-15'), (16, 4, '2024-ODD', '2024-07-15'),
(17, 4, '2024-ODD', '2024-07-15'), (17, 5, '2024-ODD', '2024-07-16'),
(18, 3, '2024-ODD', '2024-07-15'), (18, 2, '2024-ODD', '2024-07-16');

-- Attendance (one record per student-course pair)
INSERT INTO attendance (student_id, course_id, total_classes_held, classes_attended) VALUES
(1,  1, 40, 38), (1,  2, 30, 28),
(2,  1, 40, 35), (2,  6, 30, 20),
(3,  3, 40, 36), (3,  4, 35, 34),
(4,  1, 40, 28), (4,  2, 30, 29),
(5,  5, 30, 25), (5,  2, 30, 22),
(6,  4, 35, 35), (6,  2, 30, 30),
(7,  1, 40, 32), (7,  6, 30, 27),
(8,  3, 40, 39), (8,  4, 35, 33),
(9,  4, 35, 26), (9,  5, 30, 29),
(10, 5, 30, 18), (10, 2, 30, 28),
(11, 1, 40, 40), (11, 6, 30, 30),
(12, 1, 40, 30), (12, 2, 30, 24),
(13, 3, 40, 31), (13, 6, 30, 23),
(14, 4, 35, 34), (14, 2, 30, 30),
(15, 5, 30, 27), (15, 6, 30, 26),
(16, 1, 40, 22), (16, 4, 35, 33),
(17, 4, 35, 35), (17, 5, 30, 28),
(18, 3, 40, 37), (18, 2, 30, 21);

-- Marks (one record per student-course pair; total auto-calculated)
INSERT INTO marks (student_id, course_id, semester, mid_marks, end_marks, grade) VALUES
(1,  1, '2024-ODD', 28, 55, 'A'),  (1,  2, '2024-ODD', 24, 48, 'B+'),
(2,  1, '2024-ODD', 22, 44, 'B'),  (2,  6, '2024-ODD', 18, 32, 'C'),
(3,  3, '2024-ODD', 27, 54, 'A'),  (3,  4, '2024-ODD', 30, 58, 'A+'),
(4,  1, '2024-ODD', 19, 36, 'C+'), (4,  2, '2024-ODD', 26, 52, 'A'),
(5,  5, '2024-ODD', 21, 42, 'B'),  (5,  2, '2024-ODD', 17, 31, 'C'),
(6,  4, '2024-ODD', 29, 57, 'A+'), (6,  2, '2024-ODD', 28, 55, 'A'),
(7,  1, '2024-ODD', 23, 46, 'B+'), (7,  6, '2024-ODD', 25, 49, 'A'),
(8,  3, '2024-ODD', 28, 56, 'A+'), (8,  4, '2024-ODD', 26, 51, 'A'),
(9,  4, '2024-ODD', 20, 38, 'C+'), (9,  5, '2024-ODD', 27, 52, 'A'),
(10, 5, '2024-ODD', 14, 28, 'D'),  (10, 2, '2024-ODD', 22, 43, 'B'),
(11, 1, '2024-ODD', 30, 60, 'A+'), (11, 6, '2024-ODD', 29, 58, 'A+'),
(12, 1, '2024-ODD', 20, 39, 'C+'), (12, 2, '2024-ODD', 18, 35, 'C'),
(13, 3, '2024-ODD', 22, 44, 'B'),  (13, 6, '2024-ODD', 16, 30, 'C'),
(14, 4, '2024-ODD', 27, 54, 'A'),  (14, 2, '2024-ODD', 25, 50, 'A'),
(15, 5, '2024-ODD', 23, 46, 'B+'), (15, 6, '2024-ODD', 24, 47, 'B+'),
(16, 1, '2024-ODD', 15, 28, 'D'),  (16, 4, '2024-ODD', 26, 50, 'A'),
(17, 4, '2024-ODD', 29, 57, 'A+'), (17, 5, '2024-ODD', 25, 50, 'A'),
(18, 3, '2024-ODD', 28, 54, 'A'),  (18, 2, '2024-ODD', 19, 35, 'C+');


-- ============================================================
-- SECTION 3: SQL QUERIES
-- ============================================================

-- ----------------------------------------------------------
-- Q1: SELECT  — Full student roster with branch and year
-- Purpose : Get a complete view of all enrolled students
-- ----------------------------------------------------------
SELECT
    student_id,
    full_name,
    branch,
    year_of_study,
    city
FROM students
ORDER BY branch, year_of_study;


-- ----------------------------------------------------------
-- Q2: WHERE — Students from CSE branch only
-- Purpose : Filter by department for branch-specific reports
-- ----------------------------------------------------------
SELECT
    student_id,
    full_name,
    year_of_study,
    city
FROM students
WHERE branch = 'CSE'
ORDER BY year_of_study;


-- ----------------------------------------------------------
-- Q3: WHERE — Students with ATTENDANCE BELOW 75%
-- Purpose : Identify at-risk students for intervention
-- (Uses JOIN to pull student names alongside attendance data)
-- ----------------------------------------------------------
SELECT
    s.student_id,
    s.full_name,
    s.branch,
    c.course_name,
    a.attendance_percentage
FROM attendance  a
JOIN students    s ON a.student_id = s.student_id
JOIN courses     c ON a.course_id  = c.course_id
WHERE a.attendance_percentage < 75.00
ORDER BY a.attendance_percentage ASC;


-- ----------------------------------------------------------
-- Q4: ORDER BY — Top 10 scorers across all courses (DESC)
-- Purpose : Leaderboard — rank students by total marks
-- ----------------------------------------------------------
SELECT
    s.full_name,
    s.branch,
    c.course_name,
    m.total_marks,
    m.grade
FROM marks    m
JOIN students s ON m.student_id = s.student_id
JOIN courses  c ON m.course_id  = c.course_id
ORDER BY m.total_marks DESC
LIMIT 10;


-- ----------------------------------------------------------
-- Q5: GROUP BY — Average marks per course
-- Purpose : Understand which courses students find hardest
-- ----------------------------------------------------------
SELECT
    c.course_code,
    c.course_name,
    COUNT(m.student_id)          AS total_students,
    ROUND(AVG(m.total_marks), 2) AS avg_marks,
    MAX(m.total_marks)           AS highest_marks,
    MIN(m.total_marks)           AS lowest_marks
FROM marks   m
JOIN courses c ON m.course_id = c.course_id
GROUP BY c.course_id, c.course_code, c.course_name
ORDER BY avg_marks DESC;


-- ----------------------------------------------------------
-- Q6: GROUP BY — Number of students per branch
-- Purpose : Branch-wise enrollment distribution
-- ----------------------------------------------------------
SELECT
    branch,
    COUNT(student_id)  AS total_students,
    MIN(year_of_study) AS min_year,
    MAX(year_of_study) AS max_year
FROM students
GROUP BY branch
ORDER BY total_students DESC;


-- ----------------------------------------------------------
-- Q7: GROUP BY + HAVING — Students enrolled in 2+ courses
-- Purpose : Identify multi-course learners (high engagement)
-- ----------------------------------------------------------
SELECT
    s.student_id,
    s.full_name,
    s.branch,
    COUNT(e.course_id) AS courses_enrolled
FROM enrollments e
JOIN students    s ON e.student_id = s.student_id
GROUP BY s.student_id, s.full_name, s.branch
HAVING COUNT(e.course_id) >= 2
ORDER BY courses_enrolled DESC;


-- ----------------------------------------------------------
-- Q8: JOIN + ORDER BY — Highest scorer in each course
-- Purpose : Per-course topper list for recognition
-- ----------------------------------------------------------
SELECT
    c.course_name,
    s.full_name       AS top_scorer,
    s.branch,
    m.total_marks,
    m.grade
FROM marks    m
JOIN students s ON m.student_id = s.student_id
JOIN courses  c ON m.course_id  = c.course_id
WHERE (m.course_id, m.total_marks) IN (
    SELECT course_id, MAX(total_marks)
    FROM marks
    GROUP BY course_id
)
ORDER BY m.total_marks DESC;


-- ----------------------------------------------------------
-- Q9: UNIQUE FEATURE 1 — Performance Category (Derived Column)
-- Maps total marks to a human-readable category:
--   Distinction  ≥ 80  |  First Class ≥ 60  |
--   Pass         ≥ 40  |  At Risk     < 40
-- ----------------------------------------------------------
SELECT
    s.full_name,
    s.branch,
    c.course_name,
    m.total_marks,
    m.grade,
    CASE
        WHEN m.total_marks >= 80 THEN 'Distinction'
        WHEN m.total_marks >= 60 THEN 'First Class'
        WHEN m.total_marks >= 40 THEN 'Pass'
        ELSE                          'At Risk'
    END AS performance_category
FROM marks    m
JOIN students s ON m.student_id = s.student_id
JOIN courses  c ON m.course_id  = c.course_id
ORDER BY m.total_marks DESC;


-- ----------------------------------------------------------
-- Q10: UNIQUE FEATURE 2 — Engagement Score
-- Formula: (attendance_percentage * 0.4) + (total_marks * 0.6)
-- Gives a weighted score combining presence + performance
-- Categories: Highly Engaged | Engaged | Needs Attention
-- ----------------------------------------------------------
SELECT
    s.full_name,
    s.branch,
    c.course_name,
    a.attendance_percentage,
    m.total_marks,
    ROUND(
        (a.attendance_percentage * 0.4) + (m.total_marks * 0.6),
    2) AS engagement_score,
    CASE
        WHEN ROUND((a.attendance_percentage * 0.4) + (m.total_marks * 0.6), 2) >= 75
             THEN 'Highly Engaged'
        WHEN ROUND((a.attendance_percentage * 0.4) + (m.total_marks * 0.6), 2) >= 50
             THEN 'Engaged'
        ELSE      'Needs Attention'
    END AS engagement_level
FROM attendance a
JOIN marks      m ON a.student_id = m.student_id AND a.course_id = m.course_id
JOIN students   s ON a.student_id = s.student_id
JOIN courses    c ON a.course_id  = c.course_id
ORDER BY engagement_score DESC;


-- ----------------------------------------------------------
-- Q11: ANALYTICAL — Branch-wise Performance Summary
-- Combines GROUP BY + AVG + COUNT for an executive overview
-- ----------------------------------------------------------
SELECT
    s.branch,
    COUNT(DISTINCT s.student_id)  AS total_students,
    ROUND(AVG(m.total_marks), 2)  AS avg_total_marks,
    ROUND(AVG(a.attendance_percentage), 2) AS avg_attendance,
    SUM(CASE WHEN m.grade IN ('A+','A') THEN 1 ELSE 0 END) AS grade_A_count,
    SUM(CASE WHEN m.total_marks < 40    THEN 1 ELSE 0 END) AS at_risk_count
FROM students   s
JOIN marks      m ON s.student_id = m.student_id
JOIN attendance a ON s.student_id = a.student_id AND m.course_id = a.course_id
GROUP BY s.branch
ORDER BY avg_total_marks DESC;


-- ----------------------------------------------------------
-- Q12: WHERE + ORDER BY — Students with Grade A+ (Merit List)
-- ----------------------------------------------------------
SELECT
    s.full_name,
    s.branch,
    c.course_name,
    m.mid_marks,
    m.end_marks,
    m.total_marks
FROM marks    m
JOIN students s ON m.student_id = s.student_id
JOIN courses  c ON m.course_id  = c.course_id
WHERE m.grade = 'A+'
ORDER BY m.total_marks DESC;


-- ============================================================
-- END OF FILE
-- ============================================================
