# University Course Management System (MySQL)

## Overview
This project implements a University Course Management System using MySQL. It demonstrates relational database design, CRUD operations, joins, aggregate functions, subqueries, window functions, date functions, string functions, and common SQL queries.

## Database Schema
- Students
- Departments
- Courses
- Instructors
- Enrollments

### Relationships
- Departments -> Courses (1:M)
- Departments -> Instructors (1:M)
- Students -> Enrollments (1:M)
- Courses -> Enrollments (1:M)

## Features
- Create database and tables
- Primary and foreign key constraints
- AUTO_INCREMENT IDs
- Insert sample data
- CRUD operations
- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- Aggregate functions (COUNT, SUM, AVG, MAX)
- Subqueries
- Window functions
- Date functions
- CASE expressions

## Sample Queries
- Students enrolled after 2022
- Mathematics department courses
- Student count per course
- Students enrolled in both or either selected courses
- Average course credits
- Maximum instructor salary by department
- Student count by department
- Running total of enrollments
- Extract enrollment year
- Concatenate instructor names
- Student classification (Senior/Junior)

## Requirements
- MySQL 8.0 or later

## How to Run
1. Open MySQL Workbench.
2. Create or select a database.
3. Open `UniversityManagement.sql`.
4. Execute the script.
5. Run the included queries.

## Learning Concepts
- DDL
- DML
- Constraints
- Primary and Foreign Keys
- Joins
- Aggregate Functions
- Window Functions
- Subqueries
- CASE
- Date and String Functions

## Author
SQL practice project for learning MySQL database concepts.
