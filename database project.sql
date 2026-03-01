CREATE DATABASE library;
USE library;
CREATE TABLE Author (
    author_id INT PRIMARY KEY,
    name VARCHAR(50),
    country VARCHAR(30)
);
CREATE TABLE Book (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    author_id INT,
    price DECIMAL(6,2),
    FOREIGN KEY (author_id) REFERENCES Author(author_id)
);
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(30)
);
CREATE TABLE Issue (
    issue_id INT PRIMARY KEY,
    book_id INT,
    student_id INT,
    issue_date DATE,
    return_date DATE,
    FOREIGN KEY (book_id) REFERENCES Book(book_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id)
);
CREATE TABLE Fine (
    fine_id INT PRIMARY KEY,
    issue_id INT,
    amount DECIMAL(6,2),
    FOREIGN KEY (issue_id) REFERENCES Issue(issue_id)
);
INSERT INTO Author VALUES
(1,'J K Rowling','UK'),
(2,'Paulo Coelho','Brazil'),
(3,'Dan Brown','USA'),
(4,'Chetan Bhagat','India'),
(5,'Robert Kiyosaki','USA');
INSERT INTO Book VALUES
(101,'Harry Potter',1,550),
(102,'The Alchemist',2,350),
(103,'Inferno',3,600),
(104,'Five Point Someone',4,300),
(105,'Rich Dad Poor Dad',5,450);
INSERT INTO Student VALUES
(201,'Anjali','CS'),
(202,'Ravi','IT'),
(203,'Suman','BCA'),
(204,'Nisha','BBA'),
(205,'Ramesh','CS');
INSERT INTO Issue VALUES
(1,101,201,'2026-02-01','2026-02-10'),
(2,102,202,'2026-02-05','2026-02-15'),
(3,103,203,'2026-02-10','2026-02-20'),
(4,104,204,'2026-02-12','2026-02-22'),
(5,105,205,'2026-02-15','2026-02-28');
INSERT INTO Fine VALUES
(1,1,50),
(2,2,0),
(3,3,30),
(4,4,0),
(5,5,20);
SELECT s.name, b.title, i.issue_date
FROM Issue i
JOIN Student s ON i.student_id = s.student_id
JOIN Book b ON i.book_id = b.book_id;

SELECT s.name, i.issue_id
FROM Student s
LEFT JOIN Issue i ON s.student_id = i.student_id;

SELECT department, COUNT(*) AS total_students
FROM Student
GROUP BY department;

SELECT AVG(price) AS average_price
FROM Book;

CREATE VIEW student_issue_view AS
SELECT s.name, b.title, i.issue_date
FROM Issue i
JOIN Student s ON i.student_id = s.student_id
JOIN Book b ON i.book_id = b.book_id;
SELECT * FROM student_issue_view;

START TRANSACTION;
INSERT INTO Student VALUES (206,'Amit','BCT');
SAVEPOINT sp1;
INSERT INTO Student VALUES (207,'Sita','CS');
ROLLBACK TO sp1;
COMMIT;