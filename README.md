# Library Management System SQL Project

## Project Overview

**Project Title**: Library Management System

**Level**: Intermediate

**Database**: PostgreSQL
![](https://github.com/Hatem207/SQL-Library-System-/blob/main/library.jpg)
![](https://github.com/Hatem207/SQL-Library-System-/blob/main/Library-System-ManagementERD.png)
This project is designed to demonstrate SQL skills and techniques typically used by data analysts and database developers to manage and analyze a library management system.

The project involves creating a relational library database, performing CRUD operations, creating summary tables using CTAS, analyzing books and members, tracking issued and returned books, identifying overdue books, analyzing branch performance, and creating a stored procedure to manage book status.

The project is ideal for those who want to strengthen their SQL skills and practice working with a real-world database scenario.

## Objectives

1. **Set up a library database**: Create and organize tables for branches, employees, members, books, issued books, and returned books.

2. **Perform CRUD Operations**: Insert, update, delete, and retrieve records from the database.

3. **Create Summary Tables**: Use CTAS (Create Table As Select) to generate new tables based on analytical queries.

4. **Data Analysis**: Analyze books, members, employees, branches, and book issuance activity.

5. **Advanced SQL Analysis**: Use joins, aggregations, subqueries, CTE-style logic, and conditional filtering to answer business questions.

6. **Library Performance Analysis**: Analyze branch performance, employee activity, overdue books, and member activity.

7. **Database Automation**: Create a stored procedure to automatically update book status when a book is issued or returned.

## Project Structure

### 1. Database Setup

The project starts by creating a library management database structure consisting of six main tables:

* `branch`
* `employees`
* `members`
* `books`
* `issued_status`
* `return_status`

The tables are connected using primary keys and foreign keys to maintain relationships between branches, employees, members, books, and book transactions.

### Branch Table

The `branch` table stores information about library branches.

The table contains:

* Branch ID
* Manager ID
* Branch Address
* Contact Number

### Employees Table

The `employees` table stores information about library employees.

The table contains:

* Employee ID
* Employee Name
* Position
* Salary
* Branch ID

### Members Table

The `members` table stores information about registered library members.

The table contains:

* Member ID
* Member Name
* Member Address
* Registration Date

### Books Table

The `books` table stores information about the books available in the library.

The table contains:

* ISBN
* Book Title
* Category
* Rental Price
* Status
* Author
* Publisher

### Issued Status Table

The `issued_status` table records books issued to members.

The table contains:

* Issued ID
* Member ID
* Book Name
* Issue Date
* Book ISBN
* Employee ID

### Return Status Table

The `return_status` table records returned books.

The table contains:

* Return ID
* Issued ID
* Book Name
* Return Date
* Book ISBN

## 2. CRUD Operations

The project includes several CRUD operations for managing library data.

### Task 1: Create a New Book Record

Insert a new book into the `books` table.

The example adds:

* **Book**: To Kill a Mockingbird
* **Category**: Classic
* **Rental Price**: 6.00
* **Author**: Harper Lee
* **Publisher**: J.B. Lippincott & Co.

### Task 2: Update an Existing Member's Address

Update the address of a specific library member using their `member_id`.

### Task 3: Delete a Record from the Issued Status Table

Delete a specific issued book record using the `issued_id`.

### Task 4: Retrieve All Books Issued by a Specific Employee

Retrieve all books processed by a specific employee using the employee ID.

### Task 5: List Members Who Have Issued More Than One Book

Use `GROUP BY` and `HAVING` to identify members who have issued more than one book.

## 3. CTAS (Create Table As Select)

The project uses **CTAS (Create Table As Select)** to create new tables from query results.

### Task 6: Create Book Issue Summary

Create a summary table showing each book and the number of times it has been issued.

The resulting table contains:

* Book Name
* Number of Times Issued

This provides a quick overview of the most frequently issued books.

## 4. Data Analysis & Findings

The following SQL queries were developed to answer specific library business questions:

### Task 7: Retrieve All Books in a Specific Category

Retrieve all books belonging to the **Classic** category.

### Task 8: Find Total Rental Income by Category

Calculate the total rental income for each book category using aggregation.

### Task 9: List Members Who Registered in the Last 180 Days

Identify members who registered with the library during the last 180 days.

### Task 10: List Employees with Their Branch Manager's Name and Branch Details

Retrieve employee information together with:

* Employee name
* Position
* Salary
* Branch ID
* Branch address
* Contact number
* Branch manager name

This query uses multiple joins between the `employees` and `branch` tables.

### Task 11: Create a Table of Books with Rental Price Above a Certain Threshold

Create a new table containing books whose rental price is greater than **7**.

### Task 12: Retrieve the List of Books Not Yet Returned

Identify books that have been issued but do not have a corresponding return record.

This is achieved using a `LEFT JOIN` between the `issued_status` and `return_status` tables.

## 5. Advanced SQL Operations

### Task 13: Identify Members with Overdue Books

Identify members who have books that have not been returned within **30 days**.

The analysis displays:

* Member Name
* Book Title
* Issue Date
* Number of Days Overdue

### Task 14: Update Book Status on Return

Update the status of books to **available** when the corresponding book has been returned.

### Task 15: Branch Performance Report

Create a performance report for each library branch showing:

* Branch ID
* Branch Address
* Number of Books Issued
* Number of Books Returned
* Total Revenue Generated from Rentals

This provides an overview of the performance of each branch.

### Task 16: Create a Table of Active Members

Use CTAS to create an `active_members` table containing members who have issued at least one book during the last **6 months**.

### Task 17: Find Employees with the Most Book Issues Processed

Identify the top **3 employees** who have processed the highest number of book issues.

The report displays:

* Employee Name
* Number of Books Processed
* Branch ID

### Task 18: Identify Members Issuing High-Risk Books

Identify members who have issued books marked as **damaged** more than twice.

The analysis displays:

* Member Name
* Book Title
* Number of Damaged Book Issues

### Task 19: Create a Stored Procedure to Manage Book Status

Create a stored procedure named `manage_book_status` to automatically update the status of a book.

The procedure supports two actions:

* `issued` → changes the book status to `no`
* `returned` → changes the book status to `yes`

This demonstrates the use of **PL/pgSQL stored procedures**.

### Task 20: Create a Table of Overdue Books and Fines

Use CTAS to create an `overdue_books_fines` table containing information about members with overdue books.

The analysis calculates:

* Member ID
* Number of Overdue Books
* Total Fines

The fine is calculated at **$0.50 per overdue day** after the 30-day return period.

## Findings

* **Book Analysis**: The project identifies books by category, rental price, issue frequency, and return status.

* **Member Insights**: The analysis identifies active members, members with multiple book issues, recently registered members, and members with overdue books.

* **Employee Performance**: The project identifies employees who process the highest number of book issues.

* **Branch Performance**: Branches are analyzed based on issued books, returned books, and rental revenue.

* **Overdue Books**: The analysis identifies overdue books and calculates fines based on the number of overdue days.

* **Book Status Management**: The stored procedure allows book availability to be updated automatically based on whether the book has been issued or returned.

## Reports

* **Book Report**: Analysis of books by category, rental price, issue frequency, and availability.

* **Member Report**: Reports on active members, recently registered members, multiple-book issuers, and overdue books.

* **Employee Report**: Analysis of employees based on the number of books they have processed.

* **Branch Performance Report**: Summary of books issued, books returned, and rental revenue by branch.

* **Overdue & Fine Report**: Report showing members with overdue books and their calculated fines.

## Conclusion

This project serves as a practical SQL project for understanding how relational databases can be used to manage and analyze a library management system.

The project covers CRUD operations, table relationships, joins, aggregation, filtering, CTAS, overdue book analysis, branch performance, employee performance, and stored procedures.

By completing this project, the user gains practical experience in using SQL to manage data and answer real-world business questions in a structured database environment.

## How to Use

1. **Clone the Repository**: Clone the project repository from GitHub.

2. **Set Up the Database**: Create a PostgreSQL database and run the SQL script to create the required tables.

3. **Load the Data**: Insert the library data into the corresponding tables.

4. **Run the Queries**: Execute the SQL queries from Task 1 through Task 20 to perform the required operations and analysis.

5. **Explore and Modify**: Modify the existing queries or create additional queries to explore other aspects of the library management system.

## Author - Hatem Elhadry

This project is part of my portfolio, showcasing SQL skills and practical data analysis techniques through a real-world Library Management System.



The project demonstrates experience with PostgreSQL, SQL queries, database relationships, CRUD operations, CTAS, data analysis, advanced SQL operations, and stored procedures.

GitHub: https://github.com/Hatem207

LinkedIn: https://www.linkedin.com/in/hatem-el-hadary.
