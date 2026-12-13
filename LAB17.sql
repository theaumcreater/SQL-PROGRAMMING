--From the table EMPLOYEE perform the following queries:
--Part – A:
SELECT * FROM EMPLOYEE
GO
--1. Create a view Employee_All with all columns.
CREATE VIEW EMPLOYEE_ALL AS
SELECT * FROM EMPLOYEE
GO
SELECT * FROM EMPLOYEE_ALL
GO
--2. Create a view Employee_NameDeptSalary having columns FirstName, Department and Salary.
CREATE VIEW EMPLOYEE_NAMEDEPTSALARY AS
SELECT FIRSTNAME,DEPARTMENT,SALARY FROM EMPLOYEE
GO
SELECT * FROM EMPLOYEE_NAMEDEPTSALARY
GO
--3. Create a view Employee_Basic having columns EID, FirstName and City.
CREATE VIEW EMPLOYEE_BASIC AS
SELECT EID,FIRSTNAME,CITY FROM EMPLOYEE
GO
SELECT * FROM EMPLOYEE_BASIC
GO
--4. Create a view IT_Employees that displays IT department data only.
CREATE VIEW IT_EMPLOYEE AS
SELECT * FROM EMPLOYEE
WHERE DEPARTMENT='IT'
GO
SELECT * FROM IT_EMPLOYEE
GO
--5. Create a view HR_Employees that displays HR department data only.
CREATE VIEW HR_EMPLOYEE AS
SELECT * FROM EMPLOYEE
WHERE DEPARTMENT='HR'
GO
SELECT * FROM HR_EMPLOYEE
GO
--6. Create a view Employee_2026 that displays employees joined in 2026 only.
CREATE VIEW EMPLOYEE_2026 AS
SELECT * FROM EMPLOYEE
WHERE JOININGYEAR=2026
GO
SELECT * FROM EMPLOYEE_2026
GO
--7. Create a view Patel_Employees that displays employees whose last name is PATEL.
CREATE VIEW PATEL_EMPLOYEE AS
SELECT * FROM EMPLOYEE
WHERE LASTNAME='PATEL'
GO
SELECT * FROM PATEL_EMPLOYEE
GO
--8. Create a view High_Salary_Emp having all columns but employees whose salary is more than 12000.
CREATE VIEW SALARY_EMP AS
SELECT * FROM EMPLOYEE
WHERE SALARY>12000
GO
SELECT * FROM SALARY_EMP
GO
--9. Create a view that displays information of all employees whose salary is above 14000.
CREATE VIEW SAL_EMPLOYEE AS
SELECT * FROM EMPLOYEE
WHERE SALARY>14000
GO
SELECT * FROM SAL_EMPLOYEE
GO
--10. Create a view that displays employees having salary below 10000.
CREATE VIEW S_EMPLOYEE AS
SELECT * FROM EMPLOYEE
WHERE SALARY<10000
GO
SELECT * FROM S_EMPLOYEE
GO
--11. Create a view Server_Dept that displays Server department employees only.
CREATE VIEW SERVER_DEPT AS
SELECT * FROM EMPLOYEE
WHERE DEPARTMENT='SERVER'
GO
SELECT * FROM SERVER_DEPT
GO
--12. Insert a new record into Employee_Basic view. (111, MEET, SURAT)
INSERT INTO EMPLOYEE_BASIC
VALUES(111,'MEET','SURAT')
SELECT * FROM EMPLOYEE_BASIC
--13. Update the department of DEEP from ADMIN to IT in Employee_NameDeptSalary view.
UPDATE EMPLOYEE_NAMEDEPTSALARY
SET DEPARTMENT='IT'
WHERE FIRSTNAME='DEEP'
SELECT * FROM EMPLOYEE_NAMEDEPTSALARY
--14. Delete an employee whose EID is 107 from Employee_Basic view.
DELETE FROM EMPLOYEE_BASIC
WHERE EID=107
SELECT * FROM EMPLOYEE_BASIC
--15. Drop IT_Employees view from the database.
DROP VIEW IT_EMPLOYEE
GO
--Part – B:
--16. Create a view Admin_Employees that displays ADMIN department employees only.
CREATE VIEW ADMIN_EMPLOYEE AS
SELECT * FROM EMPLOYEE
WHERE DEPARTMENT='ADMIN'
GO
SELECT * FROM ADMIN_EMPLOYEE
GO
--17. Create a view Female_Employees that displays female employee data only.
CREATE VIEW FEMALE_EMPLOYEE AS
SELECT * FROM EMPLOYEE
WHERE GENDER='FEMALE'
GO
SELECT * FROM FEMALE_EMPLOYEE
GO
--18. Create a view Male_Employees that displays male employee data only.
CREATE VIEW MALE_EMPLOYEE AS
SELECT * FROM EMPLOYEE
WHERE GENDER='MALE'
GO
SELECT * FROM MALE_EMPLOYEE
GO
--19. Create a view Rajkot_Employees that displays employees from Rajkot city only.
CREATE VIEW RAJKOT_EMPLOYEE AS
SELECT * FROM EMPLOYEE
WHERE CITY='RAJKOT'
GO
SELECT * FROM RAJKOT_EMPLOYEE
GO
--20. Create a view Ahmedabad_Employees that displays employees from Ahmedabad city only.
CREATE VIEW AHMEDABAD_EMPLOYEE AS
SELECT * FROM EMPLOYEE
WHERE CITY='AHMEDABAD'
GO
SELECT * FROM AHMEDABAD_EMPLOYEE
GO
--21. Create a view Salary_Between that displays employees whose salary is between 10000 and 14000.
CREATE VIEW SALARY_BETWEEN AS
SELECT * FROM EMPLOYEE
WHERE SALARY BETWEEN 10000 AND 14000
GO
SELECT * FROM SALARY_BETWEEN
GO
--22. Create a view Recent_Employees that displays employees joined after 2023.
CREATE VIEW RECENT_EMPLOYEE AS
SELECT * FROM EMPLOYEE
WHERE JOININGYEAR>2023
GO
SELECT * FROM RECENT_EMPLOYEE
GO
--23. Create a view Old_Employees that displays employees joined before 2023.
CREATE VIEW OLD_EMPLOYEE AS
SELECT * FROM EMPLOYEE
WHERE JOININGYEAR<2023
GO
SELECT * FROM OLD_EMPLOYEE
GO
--24. Create a view Employees_Start_R that displays employees whose first name starts with R.
CREATE VIEW EMPLOYEES_START_R AS
SELECT * FROM EMPLOYEE
WHERE FIRSTNAME LIKE 'R%'
GO
SELECT * FROM EMPLOYEES_START_R
GO
--25. Create a view Employees_End_A that displays employees whose first name ends with A.
CREATE VIEW EMPLOYEES_ENDS_A AS
SELECT * FROM EMPLOYEE
WHERE FIRSTNAME LIKE '%A'
GO
SELECT * FROM EMPLOYEES_ENDS_A
GO
--Part – C:
--26. Create a view Employees_NameContains_H that displays employees whose first name contains H.
CREATE VIEW EMPLOYEES_NAMECONTAINS_H AS
SELECT * FROM EMPLOYEE
WHERE FIRSTNAME LIKE '%H%'
GO
SELECT * FROM EMPLOYEES_NAMECONTAINS_H
GO
--27. Create a view for the employees whose first name contains vowels.
CREATE VIEW EMPLOYEES_VOWEL AS
SELECT * FROM EMPLOYEE
WHERE FIRSTNAME LIKE '%[AEIOU]%'
GO
SELECT * FROM EMPLOYEES_VOWEL
GO
--28. Create a view FourLetter_Name having EID, FirstName and Department columns in which FirstName
--consists of four letters.
CREATE VIEW FOURLETTER_NAME AS
SELECT EID,FIRSTNAME,DEPARTMENT FROM EMPLOYEE
WHERE FIRSTNAME LIKE '____'
GO
SELECT * FROM FOURLETTER_NAME
GO
--29. Create a view for the employees whose name starts with M and ends with N.
CREATE VIEW EMPLOYEES_START_M_ENDS_N AS
SELECT * FROM EMPLOYEE
WHERE FIRSTNAME LIKE 'M%N'
GO
SELECT * FROM EMPLOYEES_START_M_ENDS_N
GO
--30. Create a view Transport_Dept that displays Transport department employees only.
CREATE VIEW TRANSPORT_DEP AS
SELECT * FROM EMPLOYEE
WHERE DEPARTMENT='TRANSPORT'
GO
SELECT * FROM TRANSPORT_DEP
GO