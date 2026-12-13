--EMPLOYEE_LOG (LOGID, EID, OLDVALUE, NEWVALUE, FIELDNAME, OPERATIONTYPE, LOGDATE) 
--From the table EMPLOYEE perform the following queries:  
--Part – A: 
SELECT * FROM EMPLOYEE
--1. Create trigger for printing message after employee record insertion. 
GO
CREATE OR ALTER TRIGGER TR_1
ON EMPLOYEE
AFTER INSERT
AS
BEGIN
      PRINT 'RECORT IS INSERTED!!'
END
INSERT INTO EMPLOYEE 
VALUES(112,'KAJU','RAJU','-',10000,'RAJKOT','MALE',2020)
--2. Create trigger for printing message after employee record update. 
GO
CREATE OR ALTER TRIGGER TR_2
ON EMPLOYEE
AFTER UPDATE
AS
BEGIN
      PRINT 'RECORT IS UPDATED!!'
END
UPDATE EMPLOYEE
SET DEPARTMENT='SECURITY'
WHERE EID=112
--3. Create trigger for printing message after employee record deletion. 
GO
CREATE OR ALTER TRIGGER TR_3
ON EMPLOYEE
AFTER DELETE
AS
BEGIN
      PRINT 'RECORT IS DELETED SUCCESFULLY!!'
END
DELETE FROM EMPLOYEE
WHERE EID=112
--4. Create trigger for printing message after employee salary increment. 
GO
CREATE OR ALTER TRIGGER TR_4
ON EMPLOYEE
AFTER UPDATE
AS
BEGIN
IF UPDATE(SALARY)
      PRINT 'SALARY IS INCREASED!!!'
END
UPDATE EMPLOYEE
SET SALARY=SALARY+0.1*SALARY

--5. Create trigger for automatically converting CITY names into uppercase during insertion. 
 GO
CREATE OR ALTER TRIGGER TR_5
ON EMPLOYEE
AFTER INSERT
AS
BEGIN
DECLARE @EID INT
      SELECT @EID=EID FROM inserted
	  UPDATE EMPLOYEE
	  SET CITY=UPPER(CITY)
	  WHERE EID=@EID	  
END
INSERT INTO EMPLOYEE 
VALUES(112,'KAJU','RAJU','-',10000,'RAJKOT','MALE',2020)
--Part – B: 
--6. Create trigger for updating employee city and printing old city and new city name. 
 GO
CREATE OR ALTER TRIGGER TR_6
ON EMPLOYEE
AFTER UPDATE
AS
BEGIN
IF UPDATE(CITY)
DECLARE @EID INT,@OCITY VARCHAR(100),@NCITY VARCHAR(100)
      SELECT @EID=EID,@NCITY=CITY FROM inserted
	  SELECT @OCITY=CITY FROM deleted
	  WHERE EID=@EID	  
	  PRINT 'OLD CITY:'+@OCITY+' NEW CITY:'+@NCITY
END
UPDATE EMPLOYEE
SET CITY='JAMNAGAR'
WHERE EID=111
DROP TRIGGER TR_1,TR_2,TR_3,TR_4,TR_5
--7. Create trigger for automatically setting CITY as 'RAJKOT' if no city value is entered during employee 
--insertion. 
CREATE OR ALTER TRIGGER TR_7
ON EMPLOYEE
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE E
    SET CITY = 'RAJKOT'
    FROM EMPLOYEE E
    INNER JOIN inserted I ON E.EID = I.EID
    WHERE I.CITY IS NULL;
END;
GO
--8. Create trigger for automatically adding current year in JOININGYEAR if no value is entered. 
CREATE OR ALTER TRIGGER TR_8
ON EMPLOYEE
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE E
    SET JOININGYEAR = YEAR(GETDATE())
    FROM EMPLOYEE E
    INNER JOIN inserted I ON E.EID = I.EID
    WHERE I.JOININGYEAR IS NULL;
END;
GO
--9. Create trigger for printing employee full name after new employee insertion. 
CREATE OR ALTER TRIGGER TR_9
ON EMPLOYEE
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @FullName VARCHAR(200);

    SELECT @FullName = ISNULL(FIRSTNAME, '') + ' ' + ISNULL(LASTNAME, '')
    FROM inserted;

    PRINT 'Newly Inserted Employee: ' + @FullName;
END;
GO
--10. Create trigger for automatically assigning department as ‘GENERAL’ if DEPARTMENT value is NULL. 
CREATE OR ALTER TRIGGER TR_10
ON EMPLOYEE
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE E
    SET DEPARTMENT = 'GENERAL'
    FROM EMPLOYEE E
    INNER JOIN inserted I ON E.EID = I.EID
    WHERE I.DEPARTMENT IS NULL;
END;
GO
 
--Part – C: 
--11. Create trigger for storing updated employee details such as EID, old salary, new salary, old department, 
--new department, and update date into EMPLOYEE_UPDATE_LOG table.
CREATE OR ALTER TRIGGER TR_11
ON EMPLOYEE
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO EMPLOYEE_UPDATE_LOG (
        EID, 
        OldSalary, 
        NewSalary, 
        OldDepartment, 
        NewDepartment, 
        UpdateDate
    )
    SELECT 
        i.EID, 
        d.SALARY, 
        i.SALARY, 
        d.DEPARTMENT, 
        i.DEPARTMENT, 
        GETDATE()
    FROM inserted i
    INNER JOIN deleted d ON i.EID = d.EID
    WHERE i.SALARY <> d.SALARY OR i.DEPARTMENT <> d.DEPARTMENT;
END;
GO
--12. Create trigger for storing newly inserted employee details with insertion date into 
--EMPLOYEE_INSERT_LOG table. 
CREATE OR ALTER TRIGGER TR_12
ON EMPLOYEE
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO EMPLOYEE_INSERT_LOG (
        EID, 
        FIRSTNAME, 
        LASTNAME, 
        DEPARTMENT, 
        SALARY, 
        InsertionDate
    )
    SELECT 
        EID, 
        FIRSTNAME, 
        LASTNAME, 
        DEPARTMENT, 
        SALARY, 
        GETDATE()
    FROM inserted;
END;
GO
--13. Create trigger for storing old and new FIRSTNAME values after employee name update into 
--NAME_CHANGE_LOG table. 
CREATE OR ALTER TRIGGER TR_13
ON EMPLOYEE
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO NAME_CHANGE_LOG (
        EID, 
        OldFirstName, 
        NewFirstName, 
        ChangeDate
    )
    SELECT 
        i.EID, 
        d.FIRSTNAME, 
        i.FIRSTNAME, 
        GETDATE()
    FROM inserted i
    INNER JOIN deleted d ON i.EID = d.EID
    WHERE i.FIRSTNAME <> d.FIRSTNAME;
END;
GO
--14. Create trigger for storing old city and new city details into CITY_UPDATE_LOG table after city update. 
CREATE OR ALTER TRIGGER TR_14
ON EMPLOYEE
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO CITY_UPDATE_LOG (
        EID, 
        OldCity, 
        NewCity, 
        ChangeDate
    )
    SELECT 
        i.EID, 
        d.CITY, 
        i.CITY, 
        GETDATE()
    FROM inserted i
    INNER JOIN deleted d ON i.EID = d.EID
    WHERE i.CITY <> d.CITY;
END;
GO
--15. Implement INSTEAD OF INSERT trigger on EMPLOYEE table to automatically remove extra spaces from 
--FIRSTNAME and LASTNAME before insertion. 
CREATE OR ALTER TRIGGER TR_15
ON EMPLOYEE
INSTEAD OF INSERT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO EMPLOYEE (
        EID, 
        FIRSTNAME, 
        LASTNAME, 
        DEPARTMENT, 
        SALARY, 
        CITY, 
        JOININGYEAR
    )
    SELECT 
        EID, 
        LTRIM(RTRIM(FIRSTNAME)), 
        LTRIM(RTRIM(LASTNAME)), 
        DEPARTMENT, 
        SALARY, 
        CITY, 
        JOININGYEAR
    FROM inserted;
END;
GO