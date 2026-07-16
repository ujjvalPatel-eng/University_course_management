CREATE DATABASE UniversityCourseManagement;

USE UniversityCourseManagement;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    BirthDate DATE NOT NULL,
    EnrollmentDate DATE NOT NULL
)AUTO_INCREMENT=1001;

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY AUTO_INCREMENT,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE
) AUTO_INCREMENT = 101;

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY AUTO_INCREMENT,
    CourseName VARCHAR(100) NOT NULL,
    DepartmentID INT NOT NULL,
    Credits INT NOT NULL CHECK (Credits BETWEEN 1 AND 6),

    CONSTRAINT fk_courses_department
        FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) AUTO_INCREMENT = 201;

CREATE TABLE Enrollments (
	EnrollmentID INT PRIMARY KEY AUTO_INCREMENT,
	StudentID INT NOT NULL,
	CourseID INT NOT NULL,
	 EnrollmentDate DATE NOT NULL,

	CONSTRAINT fk_enrollment_student
	FOREIGN KEY (StudentID)
	REFERENCES Students(StudentID)
	ON UPDATE CASCADE
	ON DELETE CASCADE,

	CONSTRAINT fk_enrollment_course
	FOREIGN KEY (CourseID)
	REFERENCES Courses(CourseID)
	ON UPDATE CASCADE
	ON DELETE CASCADE
) AUTO_INCREMENT = 401;

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    DepartmentID INT NOT NULL,

    CONSTRAINT fk_instructors_department
        FOREIGN KEY (DepartmentID)
        REFERENCES Departments(DepartmentID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) AUTO_INCREMENT = 301;

INSERT INTO Students
(FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
('John', 'Smith', 'john.smith@example.com', '2003-05-14', '2024-07-01'),
('Emma', 'Johnson', 'emma.johnson@example.com', '2002-11-20', '2023-07-01'),
('Liam', 'Brown', 'liam.brown@example.com', '2004-01-10', '2024-07-01'),
('Olivia', 'Davis', 'olivia.davis@example.com', '2003-08-18', '2023-07-01'),
('Noah', 'Wilson', 'noah.wilson@example.com', '2002-12-05', '2022-07-01'),
('Sophia', 'Taylor', 'sophia.taylor@example.com', '2004-03-27', '2024-07-01');

INSERT INTO Departments (DepartmentName)
VALUES
('Computer Science'),
('Mathematics'),
('Physics'),
('Chemistry'),
('Biology'),
('Mechanical Engineering'),
('Civil Engineering'),
('Electrical Engineering');

INSERT INTO Courses (CourseName, DepartmentID, Credits)
VALUES
('Database Management Systems', 101, 4),
('Data Structures', 101, 4),
('Operating Systems', 101, 3),
('Computer Networks', 102, 4),
('Web Development', 102, 3),
('Calculus', 103, 4),
('Linear Algebra', 103, 3);

INSERT INTO Enrollments (StudentID, CourseID, EnrollmentDate)
VALUES
(1001, 201, '2025-07-15'),
(1002, 202, '2025-07-15'),
(1003, 203, '2025-07-16'),
(1004, 204, '2025-07-16'),
(1005, 205, '2025-07-17'),
(1006, 206, '2025-07-17'),
(1007, 207, '2025-07-18');

INSERT INTO Instructors (FirstName, LastName, Email, DepartmentID)
VALUES
('John', 'Smith', 'john.smith@university.edu', 101),
('Emma', 'Johnson', 'emma.johnson@university.edu', 102),
('Michael', 'Brown', 'michael.brown@university.edu', 103),
('Sophia', 'Davis', 'sophia.davis@university.edu', 104),
('William', 'Wilson', 'william.wilson@university.edu', 105),
('Olivia', 'Taylor', 'olivia.taylor@university.edu', 106),
('James', 'Anderson', 'james.anderson@university.edu', 107),
('Charlotte', 'Thomas', 'charlotte.thomas@university.edu', 108);

-- perform CRUD operation on all tables

INSERT INTO Students (FirstName, LastName, Email, BirthDate, EnrollmentDate) VALUES ('David', 'Miller', 'david.miller@example.com', '2004-02-15', '2025-07-01');
UPDATE Students SET Email = 'davidmiller@example.com' WHERE Email='david.miller@example.com';
SELECT * FROM Students;
DELETE FROM Students WHERE StudentID = 1007;

INSERT INTO Departments (DepartmentName) VALUES ('Artificial Intelligence');
UPDATE Departments SET DepartmentName = 'AI & Data Science' WHERE DepartmentID = 110;
SELECT * FROM Departments ORDER BY DepartmentID;
DELETE FROM Departments WHERE DepartmentID = 110;

INSERT INTO Courses (CourseName, DepartmentID, Credits) VALUES ('Machine Learning', 101, 4);
SELECT * FROM Courses WHERE CourseID = 201;
SELECT * FROM Courses;
UPDATE Courses SET CourseName="Data Structures and Algorithms" WHERE CourseID = 202;
DELETE FROM Courses WHERE CourseID = 208;

INSERT INTO Instructors (FirstName, LastName, Email, DepartmentID) VALUES ('Chris', 'King', 'chris.king@university.edu', 101);
SELECT * FROM Instructors WHERE InstructorID = 301;
UPDATE Instructors SET DepartmentID = 102 WHERE InstructorID = 301;
DELETE FROM Instructors WHERE InstructorID = 301;

INSERT INTO Enrollments (StudentID, CourseID, EnrollmentDate)
VALUES(1002, 209, '2025-08-02'),
(1003, 209, '2025-08-02'),
(1004, 209, '2025-08-03');
SELECT * FROM Enrollments WHERE StudentID = 1002;
UPDATE Enrollments SET EnrollmentDate = '2020-08-10' WHERE EnrollmentID = 402;
DELETE FROM Enrollments WHERE EnrollmentID = 416;

-- Retrieve students who enrolled after 2022.
SELECT * FROM Students WHERE YEAR(EnrollmentDate) > 2022 ORDER BY EnrollmentDate;

-- Retrieve courses offered by the Mathematics department with a limit of 5 courses.
SELECT c.CourseID,
       c.CourseName,
       c.Credits,
       d.DepartmentName
FROM Courses c
JOIN Departments d
ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;

-- Get the number of students enrolled in each course, filtering for courses with more than 5
SELECT 
    c.CourseID,
    c.CourseName,
    COUNT(e.StudentID) AS TotalStudents
FROM Courses c
JOIN Enrollments e
ON c.CourseID = e.CourseID
GROUP BY c.CourseID
HAVING TotalStudents > 5;

-- Find students who are enrolled in both introduction to SOL and Data Structures
SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    GROUP_CONCAT(e.EnrollmentID) AS Enrollment_ID,
	GROUP_CONCAT(c.CourseName) AS Courses,
    GROUP_CONCAT(c.CourseID) AS Courses_ID
FROM Students s
JOIN Enrollments e
ON s.StudentID = e.StudentID
JOIN Courses c
ON e.CourseID = c.CourseID
WHERE c.CourseName = 'SQL'
   OR c.CourseName = 'Data Structures'
GROUP BY s.StudentID
HAVING COUNT(DISTINCT c.CourseName) = 2;

-- Find students who are either enrolled in Introduction to SQL or Data Structures.
SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    GROUP_CONCAT(e.EnrollmentID) AS Enrollment_ID,
	GROUP_CONCAT(c.CourseName) AS Courses,
    GROUP_CONCAT(c.CourseID) AS Courses_ID
FROM Students s
JOIN Enrollments e
ON s.StudentID = e.StudentID
JOIN Courses c
ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('SQL', 'Data Structures')
GROUP BY s.StudentID;

-- Calculate the average number of credits for all courses
SELECT AVG(Credits) AS AverageCredits FROM Courses;


-- Find the maximum salary of instructors in the Computer Science department.

SELECT i.InstructorID,
i.FirstName,
i.LastName,
i.Salary,
d.DepartmentName
FROM Instructors i
JOIN Departments d
ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science'
AND i.Salary = (
    SELECT MAX(Salary)
    FROM Instructors
    WHERE DepartmentID = d.DepartmentID
);

-- Count the number of students enrolled in each department
SELECT
    d.DepartmentID,
    d.DepartmentName,
    COUNT(e.StudentID) AS TotalStudents
FROM Departments d
JOIN Courses c
ON d.DepartmentID = c.DepartmentID
JOIN Enrollments e
ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

-- INNER JOIN: Retrieve students and their corresponding courses.
SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    c.CourseID,
    c.CourseName
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID
INNER JOIN Courses c
ON e.CourseID = c.CourseID;

-- LEFT JOIN: Retrieve all students and their corresponding courses, if any.
SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    c.CourseID,
    c.CourseName
FROM Students s
LEFT JOIN Enrollments e
ON s.StudentID = e.StudentID
LEFT JOIN Courses c
ON e.CourseID = c.CourseID;

-- Subquery: Find students enrolled in courses that have more than 10 students.
SELECT
    s.StudentID,
    s.FirstName,
    s.LastName,
    c.CourseName
FROM Students s
JOIN Enrollments e
ON s.StudentID = e.StudentID
JOIN Courses c
ON e.CourseID = c.CourseID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 10
);

-- Extract the year from the EnrollmentDate of students
SELECT *,YEAR(EnrollmentDate) AS EnrollmentYear FROM Students;

-- Concatenate the instructor's first and last name.
SELECT InstructorID, CONCAT(FirstName, ' ', LastName) AS FullName, Salary FROM Instructors;

-- Calculate the running total of students enrolled in courses.
SELECT c.CourseID,
c.CourseID,
COUNT(e.StudentID) as EnrolledStudents,
SUM(COUNT(e.StudentID)) OVER (ORDER BY c.CourseID) as runningTotal
FROM Courses c
JOIN Enrollments e
ON c.CourseID = e.CourseID
GROUP BY CourseID;


-- Label students as 'Senior' or 'Junior' based on their year of enrollment. 
-- (If the enrollment date is more than 4 years from the currendate, put the label 'Senior otherwise Junior')
SELECT
    StudentID,
    FirstName,
    LastName,
    EnrollmentDate,
    CASE
        WHEN TIMESTAMPDIFF(YEAR, EnrollmentDate, CURDATE()) > 4
        THEN 'Senior'
        ELSE 'Junior'
    END AS StudentLevel
FROM Students;

		