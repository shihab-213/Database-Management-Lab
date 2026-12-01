# Assignment 03: Database Management System
**Topic:** Insurance Database SQL Implementation & Queries

---

## 1. Table Creation (DDL)

*Note: Standard SQL `YYYY-MM-DD` date format is used for compatibility with MySQL, PostgreSQL, and SQLite. The column `d_amount` is used for the damage amount as specified in the assignment table.*

```sql
CREATE TABLE person (
    nid INT PRIMARY KEY,
    name VARCHAR(50),
    address VARCHAR(100)
);

CREATE TABLE car (
    license VARCHAR(20) PRIMARY KEY,
    year INT,
    model VARCHAR(50)
);

CREATE TABLE accident (
    date DATE,
    driver VARCHAR(50),
    d_amount INT,
    PRIMARY KEY (date, driver)
);

CREATE TABLE owns (
    nid INT,
    license VARCHAR(20),
    PRIMARY KEY (nid, license),
    FOREIGN KEY (nid) REFERENCES person(nid),
    FOREIGN KEY (license) REFERENCES car(license)
);

CREATE TABLE log (
    license VARCHAR(20),
    date DATE,
    driver VARCHAR(50),
    PRIMARY KEY (license, date, driver),
    FOREIGN KEY (license) REFERENCES car(license),
    FOREIGN KEY (date, driver) REFERENCES accident(date, driver)
);
```

---

## 2. Data Insertion (DML)

```sql
-- Insert into person
INSERT INTO person (nid, name, address) VALUES
(123451, 'Arif', 'Rajshahi'),
(123452, 'Sumon', 'Moynamati'),
(123453, 'Sagor', 'Sirajgang'),
(123454, 'Abdul', 'Rajshahi'),
(123455, 'Himesh', 'Dhaka'),
(123456, 'Amirul', 'Sylhet'),
(123457, 'Sajib', 'Chittagang');

-- Insert into car
INSERT INTO car (license, year, model) VALUES
('12-3000', 2012, 'Axio'),
('11-3000', 2008, 'Corolla'),
('12-4000', 2013, 'Axio'),
('12-5000', 2013, 'Premio'),
('11-5000', 2010, 'Nano'),
('11-6000', 2011, 'Alto'),
('12-6000', 2015, 'Nano Twist');

-- Insert into accident
INSERT INTO accident (date, driver, d_amount) VALUES
('2013-01-12', 'Arif', 10000),
('2015-09-25', 'Komol', 12000),
('2014-06-20', 'Bahadur', 11000),
('2011-12-20', 'Abdul', 8000),
('2015-09-19', 'Akter', 7000),
('2013-05-15', 'Arif', 20000),
('2014-08-20', 'Arif', 15000);

-- Insert into owns
INSERT INTO owns (nid, license) VALUES
(123451, '11-3000'),
(123452, '12-4000'),
(123453, '12-5000'),
(123454, '11-5000'),
(123455, '11-6000'),
(123456, '12-6000'),
(123457, '12-3000');

-- Insert into log
INSERT INTO log (license, date, driver) VALUES
('11-3000', '2013-01-12', 'Arif'),
('12-4000', '2015-09-25', 'Komol'),
('11-6000', '2014-06-20', 'Bahadur'),
('11-5000', '2011-12-20', 'Abdul'),
('12-6000', '2015-09-19', 'Akter'),
('11-3000', '2013-05-15', 'Arif'),
('11-3000', '2014-08-20', 'Arif');
```

---

## 3. SQL Queries & Expected Outputs

### 1. Find the names of all persons who live in Rajshahi.
```sql
SELECT name 
FROM person 
WHERE address = 'Rajshahi';
```
**Output:** `Arif`, `Abdul`

---

### 2. Which model was sold in 2013?
```sql
SELECT model 
FROM car 
WHERE year = 2013;
```
**Output:** `Axio`, `Premio`

---

### 3. Find the name of those drivers where damage amount is between 10000 and 15000.
```sql
SELECT DISTINCT driver 
FROM accident 
WHERE d_amount BETWEEN 10000 AND 15000;
```
**Output:** `Arif`, `Komol`, `Bahadur`

---

### 4. Find the national id (`nid`) of those persons who have an Axio.
```sql
SELECT o.nid 
FROM owns o
JOIN car c ON o.license = c.license
WHERE c.model = 'Axio';
```
**Output:** `123457`, `123452`

---

### 5. Find the name and address of those persons who have an Alto.
```sql
SELECT p.name, p.address 
FROM person p
JOIN owns o ON p.nid = o.nid
JOIN car c ON o.license = c.license
WHERE c.model = 'Alto';
```
**Output:** `Himesh`, `Dhaka`

---

### 6. Who (driver) was involved in the accident on 20/12/2011?
```sql
SELECT driver 
FROM accident 
WHERE date = '2011-12-20';
```
**Output:** `Abdul`

---

### 7. Who was the owner of the car with license `12-4000`?
```sql
SELECT p.name 
FROM person p
JOIN owns o ON p.nid = o.nid
WHERE o.license = '12-4000';
```
**Output:** `Sumon`

---

### 8. Who was the owner of the car whose driver is Arif?
```sql
SELECT DISTINCT p.name 
FROM person p
JOIN owns o ON p.nid = o.nid
JOIN log l ON o.license = l.license
WHERE l.driver = 'Arif';
```
**Output:** `Arif`

---

### 9. Which car was involved in the accident on 19/09/2015?
```sql
SELECT c.license, c.model, c.year 
FROM car c
JOIN log l ON c.license = l.license
WHERE l.date = '2015-09-19';
```
**Output:** `12-6000`, `Nano Twist`, `2015`

---

### 10. Find the number of accidents in which the cars belonging to “Arif” were involved.
```sql
SELECT COUNT(*) AS accident_count 
FROM log l
JOIN owns o ON l.license = o.license
JOIN person p ON o.nid = p.nid
WHERE p.name = 'Arif';
```
**Output:** `3`

---

### 11. Find the dates of accidents in which the cars belonging to “Arif” were involved.
```sql
SELECT l.date 
FROM log l
JOIN owns o ON l.license = o.license
JOIN person p ON o.nid = p.nid
WHERE p.name = 'Arif';
```
**Output:** `2013-01-12`, `2013-05-15`, `2014-08-20`

---

### 12. Modify the database so that “Arif” now lives in Natore.
```sql
UPDATE person 
SET address = 'Natore' 
WHERE name = 'Arif';
```
**Result:** Updates `Arif`'s address in the `person` table from `Rajshahi` to `Natore`.