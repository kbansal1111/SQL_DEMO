CREATE DATABASE StudentManagement;
USE StudentManagement;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    age INT
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    faculty VARCHAR(50)
);

CREATE TABLE Marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Students VALUES
(1, 'Rahul', 'CSE', 20),
(2, 'Aman', 'IT', 21),
(3, 'Priya', 'ECE', 20);

INSERT INTO Courses VALUES
(101, 'DBMS', 'Dr Sharma'),
(102, 'Java', 'Dr Verma');

INSERT INTO Marks VALUES
(1,1,101,85),
(2,1,102,90),
(3,2,101,78),
(4,3,102,88);

SELECT s.name, c.course_name, m.marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
JOIN Courses c ON c.course_id = m.course_id;

SELECT s.name, AVG(m.marks) AS average_marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
GROUP BY s.name
ORDER BY average_marks DESC;
