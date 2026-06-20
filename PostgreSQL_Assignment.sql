-- Active: 1753858922128@@127.0.0.1@5432@university_db
CREATE DATABASE university_db;

CREATE TABLE students(
  student_id SERIAL PRIMARY KEY,
  student_name VARCHAR(50) NOT NULL,
  age INTEGER NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  frontend_mark INTEGER NOT NULL,
  backend_mark INTEGER NOT NULL,
  status TEXT
);

CREATE TABLE courses(
  course_id SERIAL PRIMARY KEY,
  course_name VARCHAR(50) NOT NULL,
  credits INTEGER NOT NULL
);

CREATE TABLE enrollment(
  enrollment_id SERIAL PRIMARY KEY,
  student_id INTEGER REFERENCES students(student_id) NOT NULL,
  course_id INTEGER REFERENCES courses(course_id) NOT NULL
);

INSERT INTO students(student_name, age, email, frontend_mark, backend_mark, status)
VALUES
('Sameer',	21,	'sameer@example.com',	48,	60,	NULL),
('Zoya',	23,	'zoya@example.com',	52,	58,	NULL),
('Nabil',	22,	'nabil@example.com',	37,	46,	NULL),
('Rafi',	24,	'rafi@example.com',	41,	40,	NULL),
('Sophia',	22,	'sophia@example.com',	50,	52,	NULL),
('Hasan',	23,	'hasan@gmail.com',	43,	39,	NULL);

INSERT INTO courses(course_name, credits)
VALUES
('Next.js',	3),
('React.js',	4),
('Databases',	3),
('Prisma',	3);

INSERT INTO enrollment(student_id, course_id)
VALUES
(1,	1),
(1,	2),
(2,	1),
(3,	2);

-- QUERY 1 : Insert a new student record with the following details
INSERT INTO students(student_name, age, email, frontend_mark, backend_mark, status)
VALUES
('Tahmidur',	23,	'tahmidur@example.com',	52,	60,	NULL); 
-- Purpose and Functionality :  The purpose of this query is to insert data in students table. By using this query, we can insert student_name, age, email, frontend_mark, backend_mark, status into students table, and because of student_id is set as serial constraint, that's why we don't need to insert data in that column, it will automatically inserted because of serial type constraint.

-- QUERY 2 : Retrieve the names of all students who are enrolled in the course titled 'Next.js'.
select student_name from students
WHERE student_id IN
(SELECT student_id FROM courses
NATURAL JOIN enrollment
WHERE course_name = 'Next.js');
-- Purpose and Functionality : The purpose of this query is to retrieve the names of all students who are enrolled in the course title 'Next.js'. At first, we performed natural join in 'courses' table with 'enrollment' table because we don't have the course_name or course_id in 'students' table, so for knowing which student enrolled in which course we need to join 'courses' table with 'enrollment' table, and natural join performs that via 'course_id', and we perform where clause to get the student_id's who enrolled in 'Next.js', Then the subquery returns 'student_id' because we can use IN operator to match that student_id in 'students' table and get student_name from that.

-- QUERY 3 : Update the status of the student with the highest total (frontend_mark + backend_mark) to 'Awarded'.
UPDATE students
SET status = 'Awarded'
WHERE student_id = (
SELECT student_id from students
GROUP BY student_id
ORDER BY (sum(frontend_mark + backend_mark)) DESC LIMIT 1
);
-- Purpose and Functionality : The purpose of this query is to update the status of the student with the highest total (frontend_mark + backend_mark) to 'Awarded'. At first, we need the student who has highest total, so we perform sum aggregation frontend_mark and backend_mark then it returns the whole sum of the 'students' table so we perform group by clause via student_id so we can get each student total number and after that we in order by clause we used descending and set limit 1 to get the highest mark. then we returns that highest_mark student_id and then in main query, we update 'students' table status to 'Awarded' where student_id matched with returned subquery student_id.

-- Query 4 : Delete all courses that have no students enrolled.
DELETE from courses
WHERE course_id NOT IN (
SELECT course_id from enrollment
);
-- Purpose and Functionality : The purpose of this query is to delete all courses that have no students enrolled. At first, we selected all course_id from 'enrollment' table, then from 'courses' table we deleted the courses based on 'course_id' which hasn't included in 'enrollment' table via NOT IN operator.

-- QUERY 5 : Retrieve the names of students using a limit of 2, starting from the 3rd student.
SELECT student_name FROM students limit 2 OFFSET 2;
-- Purpose and Functionality :  The purpose of this query is to retrieve the names of students using a limit of 2, starting from the 3rd student. We selected student_name's from students and uses limit clause to show only two student_names and for starting from 3rd student, we perform offset 2 which ignored first two rows.

-- QUERY 6 : Retrieve the course names and the number of students enrolled in each course.
SELECT course_name, count(student_id) as students_enrolled FROM courses
NATURAL JOIN enrollment
GROUP BY course_name;
-- Purpose and Functionality : The purpose of this query is to retrieve the course names and the number of students enrolled in each course. In this query, we performed natural join in 'courses' with 'enrollment' table because of in 'courses' table we don't have the student_id so via natural join, it joins two tables data via course_id, and give student_id, course_name. Now, one single course can shows multiple times so we used 'GROUP BY' clause, and via 'GROUP BY' clause it grouped course_name, and from student_id which we get from natural join, we can count how much students are enrolled in which course.

-- QUERY 7 : Calculate and display the average age of all students.
SELECT avg(age) as average_age from students;
-- Purpose and Functionality : The purpose of this query is to calculate and display the average age of all students. Via aggregation function avg, we can calculate average_age from 'students' table.

-- QUERY 8 : Retrieve the names of students whose email addresses contain 'example.com'.
select student_name from students
WHERE email LIKE '%example.com';
-- Purpose and Functionality : The purpose of this query is to retrieve the names of students whose email addresses contain 'example.com'. We returns 'student_name' from students who have 'example.com' in their email via using LIKE operator for matching email which has 'example.com', and we used % cause before 'example.com' it can have anything.

# Questions and Answers :
-- 1. What is PostgreSQL?
-- Answer : PostgreSQL is an advanced, open-source relational database management system (RDBMS). It is designed to store, manage, and retrieve structured data reliably, handling everything from small, single-machine applications to massive, enterprise-level data workloads.

-- 2. What is the purpose of a database schema in PostgreSQL?
-- Answer : In PostgreSQL, the purpose of a database schema is to act as a logical namespace and container that organizes database objects such as tables, views, indexes, and functions within a single database. It works similarly to directories or folders at the operating system level, though they cannot be nested.

-- 3. Explain the primary key and foreign key concepts in PostgreSQL.
-- Answer : Primary key is the key which contains unique data in a table, gives automatic indexing ability, and NOL NULL constraints. We can define a primary key to one single attribute or by combining multiple set of attributes. Foreign key is the key which is a single attribute or by combining multiple set of attributes that references another table primary key.

-- 4. What is the difference between the VARCHAR and CHAR data types?
-- Answer : VARCHAR and CHAR are two string based data types. We can define VARCHAR AND CHAR data types in exactly same syntax like VARCHAR(50), OR CHAR(50) means it can take maximum 50 characters but VARCHAR takes storage as we given string like we define 50 but stored like 24 characters, then it will take only 24 character space but CHAR stored the whole 50 character space in that case. We can use VARCHAR when we don't know the exact character of that variable but when a variable has fixed characters then CHAR wins here.

-- 5. Explain the purpose of the WHERE clause in a SELECT statement.
-- Answer : We can use WHERE clause in a SELECT statement for filtering rows in table. We give a condition with WHERE clause and only when that condition meets then it gives us our filtered data.

-- 6. What are the LIMIT and OFFSET clauses used for?
-- Answer : LIMIT and OFFSET clause usually used for implementing pagination in a table. LIMIT clause used for limiting like how many rows we are showing in a table and OFFSET clause used for skips a specified number of rows.

-- 7. How can you perform data modification using UPDATE statements?
-- Answer : Using UPDATE statements we can modify data. In a update statement, at first we have to declare which table we want to update and then write 'SET' then we have to declare which column_name we want to modify, and the updated value. After that, we have to declare WHERE clause to give a condition like in which condition the column will be updated. We have to always add WHERE clause because if we don't add WHERE clause then it will update the whole column.

-- 8. What is the significance of the JOIN operation, and how does it work in PostgreSQL?
-- Answer : The JOIN operation is used for joining two or more tables in a query based ON a condition. There are 6 types of JOIN like INNER JOIN, LEFT JOIN, RIGHT JOIN, FULL OUTER JOIN, NATURAL JOIN, and CROSS JOIN. It works in PostgresSQL like if one table named 'students' has the student details but when we need to get the information about in which course that student enrolled then we have to look on 'enrollment' table too but without JOINING those two table, we can't get the students who enrolled in which course. Using the 'ON' keyword, we matched two tables one common attribute value, then we can join both tables into one, and retrieve the combined data we need.

-- 9. Explain the GROUP BY clause and its role in aggregation operations.
-- Answer : We used GROUP BY for grouping data in a table. By example, if we need to see which course has how many students then we have to group that course via course_name or course_id, and after group data then we can perform aggregation operations like COUNT for seeing how many students enrolled in that course. Aggregation operations returns one single value and it adjusted with GROUP BY clause, and There are other aggregation operations. They are : SUM, MAX, MIN, AVG. In GROUP BY clause, we can only select that columns which used in GROUP BY operation itself or wrapped in an aggregate function.

-- 10. How can you calculate aggregate functions like COUNT, SUM, and AVG in PostgreSQL?
-- Answer : We can calculate aggregate functions in PostgreSQL. We can use COUNT function for counting the total number of rows in an attribute, it works in one attribute at a single time. We can get total number of rows via COUNT(*), and COUNT(column) via this it only calculates those rows which is NOT NULL. COUNT SYNTAX : SELECT COUNT(*) FROM students; By using SUM, we can calculate the total number of a single attribute. It works with ANY NUMERIC data type. SUM SYNTAX : SELECT SUM(age) as total_age from students; We can use AVG function for getting average of a single attribute. it also works with any NUMERIC data types. AVG SYNTAX : SELECT AVG(age) FROM students;