# DML Triggers in SQL Server (SSMS)

## Overview
This project demonstrates the implementation of DML
(Data Manipulation Language) triggers in Microsoft SQL Server
using SQL Server Management Studio (SSMS).

DML triggers are special stored procedures that automatically
execute when INSERT, UPDATE, or DELETE operations occur
on a table.

## Technologies Used
- SQL Server Management Studio (SSMS)

## Topics Covered

### 1. AFTER INSERT Trigger
Automatically stores newly inserted employee records
in the Employee_Audit table.

### 2. AFTER UPDATE Trigger
Tracks employee salary changes by storing:
- Employee ID
- Old Salary
- New Salary
- Update Date

### 3. AFTER DELETE Trigger
Stores deleted employee records in the Employee_Backup
table for auditing and backup purposes.

## Database Tables

| Table Name | Purpose |
|---|---|
| Employees | Stores employee information |
| Employee_Audit | Tracks INSERT operations |
| Salary_Audit | Tracks UPDATE operations |
| Employee_Backup | Stores deleted employee records |

## SQL Concepts Practiced
- CREATE TABLE
- INSERT INTO
- UPDATE
- DELETE
- CREATE TRIGGER
- AFTER INSERT
- AFTER UPDATE
- AFTER DELETE
- INSERTED virtual table
- DELETED virtual table
- IDENTITY
- GETDATE()
- INNER JOIN

## How to Run

1. Open SQL Server Management Studio.
2. Connect to your SQL Server instance.
3. Open the DML_Triggers_SQL_Server.sql file.
4. Make sure the Advance_topics database exists.
5. Execute the script in sections, in order.
6. Check the audit and backup tables to verify results.

## Learning Outcome

Through this project, I learned how to implement
DML triggers in SQL Server and automate auditing
of employee INSERT, UPDATE, and DELETE operations.

## Author
Syed Tasauwar Abbas
