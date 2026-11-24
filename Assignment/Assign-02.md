# Database Management System --- Example 02

## Database Relations

Consider the following database with these relations:

-   `employee(employee_name, street, city)`
-   `works(employee_name, company_name, salary)`

## A. Insert the Following Data

### Employee

  employee_name   street          city
  --------------- --------------- ------------
  Arif            51 upashahar    Rajshahi
  Sumon           52 east         Moynamati
  Sagor           Neemgachhi      Sirajgong
  Abdul           Binodpur        Rajshahi
  Himesh          Nazrul avenue   Dhaka
  Amirul          Chawk bazar     Sylhet
  Sajib           99 north        Chittagong

### Works

  employee_name   company_name     salary
  --------------- -------------- --------
  Sumon           Agrani            12000
  Abdul           Sonali            13000
  Himesh          Agrani             6000
  Amirul          Sonali            20000
  Sagor           Sonali             8000
  Arif            Janata            13000
  Sajib           Janata             9000

## B. SQL Tasks

1.  Find the names of all employees who live in Rajshahi city.
2.  Find the names and street addresses of all employees who live in
    Rajshahi city.
3.  Find the names of all employees who work for:
    -   Sonali
    -   Agrani
    -   Janata
4.  Find the names and salaries of all employees who work for:
    -   Sonali
    -   Agrani
    -   Janata
5.  Find the names of all employees whose salary is:
    -   Exactly `12000`
    -   Greater than or equal to `12000`
    -   Less than `12000`
6.  Find the names and company of all employees whose salary is:
    -   Exactly `12000`
    -   Greater than or equal to `12000`
    -   Less than `12000`
7.  Find the names, streets, and cities of all employees who work for
    Agrani.
8.  Find the names, streets, and cities of all employees who earn
    `>= 10000`.
9.  Find the names, company, and salary of all employees who live in
    Rajshahi city.
10. Find the names, streets, cities, and companies of all employees who
    earn `>= 10000`.
11. Find the names, streets, and cities of all employees who work for
    Sonali and earn more than `12000`.
12. Find all employees in the database who do not work for Sonali Bank.
13. Modify the database so that Arif now lives in Natore.
14. Give all employees of Agrani Bank a 10% salary raise.
15. Delete all records for Sagor in the `employee` table.
16. Add a column named `manager` to the `company` table.

------------------------------------------------------------------------

*Source: DBMS Assignment No. 02 (Example 02).*
