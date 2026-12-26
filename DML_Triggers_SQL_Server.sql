
/*
=========================================================
PROJECT: DML TRIGGERS IN SQL SERVER (SSMS)
DATABASE: Advance_topics

TOPICS COVERED:
1. AFTER INSERT Trigger
2. AFTER UPDATE Trigger
3. AFTER DELETE Trigger

PURPOSE:
To understand how DML triggers automatically execute
when INSERT, UPDATE, and DELETE operations occur.

AUTHOR: Syed Abbas
=========================================================
*/

use Advance_topics;

CREATE TABLE Employees
(
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Department VARCHAR(50),
    Salary INT
);

insert into Employees
values
(101, 'Asif', 'IT', 50000),
(102, 'Rahul', 'HR', 30000),
(103, 'Aman', 'Sales', 40000),
(104, 'John', 'IT', 60000),
(105, 'Ali', 'HR', 35000);

select * from Employees

create table Employee_Audit
(
    Audit_ID INT IDENTITY(1,1) PRIMARY KEY,
    Emp_ID INT,
    Action_Type VARCHAR(50),
    Action_Date DATETIME
);


create trigger trg_After_Insert
ON Employees
AFTER INSERT
AS
BEGIN

    INSERT INTO Employee_Audit
    (Emp_ID, Action_Type, Action_Date)

    SELECT
        Emp_ID,
        'INSERT',
        GETDATE()
    FROM inserted;

END;

-- Test the Trigger
-- Insert a new employee:

INSERT INTO Employees
VALUES (106, 'Arman', 'Finance', 45000);

INSERT INTO Employees
VALUES (107, 'Ali Abbas', 'IT', 47000);

SELECT * FROM Employee_Audit;


-- AFTER UPDATE 

CREATE TABLE Salary_Audit
(
    Audit_ID INT IDENTITY(1,1) PRIMARY KEY,
    Emp_ID INT,
    Old_Salary INT,
    New_Salary INT,
    Update_Date DATETIME
);
select * from Salary_Audit;

-- Create AFTER UPDATE trigger
CREATE TRIGGER trg_After_update
on Employees
After Update 
as
BEGIN 
    INSERT INTO Salary_Audit
    (Emp_ID,Old_Salary,New_Salary,update_Date)

    select 
        D.Emp_id, 
        D.Salary,
        I.Salary,
        GetDate()
    From Deleted D
    inner join INSERTED I
    on D.Emp_ID = I.Emp_ID;
END;

UPDATE Employees
SET Salary = 50000
WHERE Emp_ID = 105;

select * from Employees

select * from Salary_Audit;



-- Create After Delete Trigger 
-- Creating Backup table where we'll store the deleted employees details 

Create table Employee_Backup(
emp_id int, 
emp_name varchar(20),
Department varchar(30),
Salary numeric ,
Deleted_Date DateTime 
);

-- Trigger 
create Trigger Trg_After_Deleted
on Employees 
After Delete
AS
Begin 
    INSERT INTO Employee_backup
    (emp_id,
    emp_name,
    Department,
    Salary,
    Deleted_Date)

Select 
    Emp_id,
    Emp_name,
    Department,
    Salary,
    GETDATE()
FROM Deleted;
END;

-- Test Delete Tigger 
select * from Employees

--Deleting Emp_id 107 because he leave the Company 
Delete from Employees 
where Emp_id = 107   


select * from Employee_Backup 