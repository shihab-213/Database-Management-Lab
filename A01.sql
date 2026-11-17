CREATE DATABASE University;
USE University;
CREATE TABLE IF NOT EXISTS student (
    roll VARCHAR(15) PRIMARY KEY,
    name VARCHAR(50),
    dept VARCHAR(20),
    year VARCHAR(10),
    semester VARCHAR(10)
);

INSERT INTO student (roll, name, dept, year, semester) VALUES
('06543201', 'Rahim', 'BBA', '2nd', '1st'),
('06543202', 'Karim', 'ICE', '2nd', '1st'),
('06543203', 'Motin', 'CSE', '1st', '2nd'),
('05654456', 'Swadhin', 'CSE', '1st', '2nd'),
('05654457', 'Hena', 'BBA', '4th', '2nd'),
('05654458', 'Sohag', 'CSE', '3rd', '1st');

SELECT * FROM student;




CREATE TABLE IF NOT EXISTS studentInfo (
    roll VARCHAR(15) PRIMARY KEY,
    name VARCHAR(50),
    fatherName VARCHAR(50),
    address VARCHAR(100),
    mobile VARCHAR(20)
);

INSERT INTO studentInfo (roll, name, fatherName, address, mobile) VALUES
('06543201', 'Rahim', 'Ataur', 'Rajshahi', '01719201233'),
('06543202', 'Karim', 'Tareq', 'Dhaka', '01719202020'),
('06543203', 'Motin', 'Rahman', 'Khulna', '01719202678'),
('05654456', 'Swadhin', 'Fazlu', 'Rajshahi', '01719204564'),
('05654457', 'Hena', 'Rahman', 'Rajshahi', '01119212020'),
('05654458', 'Sohag', 'Fazlul', 'Natore', '01719202222');

SELECT * FROM studentInfo;


-- PART 2

SELECT name FROM student WHERE roll = '06543201';
SELECT name FROM student WHERE semester = '1st';


SELECT name, address, mobile FROM studentInfo WHERE address = 'Rajshahi';
SELECT name, address, mobile FROM studentInfo WHERE address = 'Rajshahi' AND fatherName = 'Rahman';








