--From the table STUDENT perform the following queries:
--Part – A:
SELECT * FROM STUDENT
--1. Display the details of students whose SPI is greater than the average SPI.
SELECT * FROM STUDENT
WHERE SPI>(
              SELECT AVG(SPI) FROM STUDENT
            )
--2. Display the names of students whose SPI is less than the average SPI.
SELECT SNAME FROM STUDENT
WHERE SPI<(
              SELECT AVG(SPI) FROM STUDENT
            )
--3. Display the student details who has the highest SPI.
SELECT * FROM STUDENT
WHERE SPI=(
              SELECT MAX(SPI) FROM STUDENT
            )
--4. Display the student details who has the lowest SPI.
SELECT * FROM STUDENT
WHERE SPI=(
              SELECT MIN(SPI) FROM STUDENT
            )
--5. Display the students whose SPI is greater than SPI of student DHARMIK.
SELECT * FROM STUDENT
WHERE SPI>(
              SELECT SPI FROM STUDENT
              WHERE SNAME='DHARMIK'
            )
--6. Display the students whose SPI is less than SPI of student RIYA.
SELECT * FROM STUDENT
WHERE SPI<(
              SELECT SPI FROM STUDENT
              WHERE SNAME='RIYA'
            )
--7. Display the students who belong to the same branch as KRUNAL.
SELECT * FROM STUDENT
WHERE BRANCH=(
              SELECT BRANCH FROM STUDENT
              WHERE SNAME='KRUNAL'
            )
--8. Display the students whose branch is different from HETVI.
SELECT * FROM STUDENT
WHERE BRANCH!=(
              SELECT BRANCH FROM STUDENT
              WHERE SNAME='HETVI'
            )
--9. Display the second highest SPI from RESULT table.
SELECT MAX(SPI)FROM STUDENT
WHERE SPI<(
              SELECT MAX(SPI) FROM STUDENT
            )
--10. Display the second lowest SPI from RESULT table.
SELECT MIN(SPI)FROM STUDENT
WHERE SPI>(
              SELECT MIN(SPI) FROM STUDENT
            )
--11. Display the names of students whose SPI is above branch-wise average SPI.
SELECT SNAME FROM STUDENT S1
WHERE S1.SPI >( 
           SELECT AVG(SPI) FROM STUDENT S2
           WHERE S2.BRANCH=S1.BRANCH
        )
--12. Display the branch having maximum average SPI.
SELECT  S1.BRANCH FROM STUDENT S1
WHERE S1.SPI >=ALL( 
           SELECT AVG(SPI) FROM STUDENT S2
            GROUP BY BRANCH
        )

--13. Display the branch having minimum average SPI.
SELECT  S1.BRANCH FROM STUDENT S1
WHERE S1.SPI <=ALL( 
           SELECT AVG(SPI) FROM STUDENT S2
            GROUP BY BRANCH
        )

--From the table STUDENT_INFO and RESULT perform the following queries:
SELECT * FROM STUDENT_INFO
SELECT * FROM RESULT
--Part – B:
--14. Display the students whose SPI is greater than all students of ME branch.
SELECT * FROM STUDENT_INFO S
JOIN RESULT R
ON R.RNO=S.RNO
WHERE SPI>ALL(
SELECT SPI FROM RESULT
WHERE BRANCH='ME'
)
--15. Display the students whose SPI is less than any student of ME branch.
SELECT * FROM STUDENT_INFO S
JOIN RESULT R
ON R.RNO=S.RNO
WHERE SPI<ANY(
SELECT SPI FROM RESULT
WHERE BRANCH='ME'
)
--16. Display the student details whose SPI is not equal to any SPI of EC branch students.
SELECT * FROM STUDENT_INFO S
JOIN RESULT R
ON R.RNO=S.RNO
WHERE SPI!=ANY(
SELECT SPI FROM RESULT
WHERE BRANCH='EC'
)
--17. Display the names of students who scored higher SPI than student of RNO 103.
SELECT NAME FROM STUDENT_INFO S
JOIN RESULT R
ON R.RNO=S.RNO
WHERE SPI>ANY(
SELECT SPI FROM RESULT
WHERE RNO=103
)
--18. Display the students whose SPI is greater than average SPI of their own branch.
SELECT * FROM STUDENT_INFO S
JOIN RESULT R
ON R.RNO=S.RNO
WHERE R.SPI>(
SELECT AVG(R2.SPI) FROM RESULT R2
JOIN STUDENT_INFO S2 ON S2.RNO = R2.RNO
WHERE S2.BRANCH = S.BRANCH
)
--19. Display the students whose SPI is greater than the average SPI of CE branch but greater than the
--maximum SPI of ME branch.
SELECT S.RNO, S.NAME, S.BRANCH, R.SPI
FROM STUDENT_INFO S
JOIN RESULT R ON R.RNO = S.RNO
WHERE R.SPI > (
    -- Average SPI of CE branch
    SELECT AVG(R1.SPI) 
    FROM RESULT R1 
    JOIN STUDENT_INFO S1 ON R1.RNO = S1.RNO 
    WHERE S1.BRANCH = 'CE'
)
AND R.SPI > (
    -- Maximum SPI of ME branch
    SELECT MAX(R2.SPI) 
    FROM RESULT R2 
    JOIN STUDENT_INFO S2 ON R2.RNO = S2.RNO 
    WHERE S2.BRANCH = 'ME'
);
--20. Display the branch names whose average SPI is greater than the overall average SPI.
SELECT S.BRANCH, AVG(R.SPI) AS AVG_SPI
FROM STUDENT_INFO S
JOIN RESULT R ON R.RNO = S.RNO
GROUP BY S.BRANCH
HAVING AVG(R.SPI) > (
    -- Overall average SPI across all students
    SELECT AVG(SPI) 
    FROM RESULT
);
--21. Display the students who have maximum SPI in their respective branch.
SELECT S.RNO, S.NAME, S.BRANCH, R.SPI
FROM STUDENT_INFO S
JOIN RESULT R ON R.RNO = S.RNO
WHERE R.SPI = (
    -- Max SPI for that student's specific branch
    SELECT MAX(R2.SPI)
    FROM RESULT R2
    JOIN STUDENT_INFO S2 ON R2.RNO = S2.RNO
    WHERE S2.BRANCH = S.BRANCH
);
--22. Display the students whose SPI is greater than their average SPI of their branch and greater than overall
--average SPI.
SELECT S.RNO, S.NAME, S.BRANCH, R.SPI
FROM STUDENT_INFO S
JOIN RESULT R ON R.RNO = S.RNO
WHERE R.SPI > (
    -- Average SPI of student's own branch
    SELECT AVG(R1.SPI)
    FROM RESULT R1
    JOIN STUDENT_INFO S1 ON R1.RNO = S1.RNO
    WHERE S1.BRANCH = S.BRANCH
)
AND R.SPI > (
    -- Overall average SPI across all branches
    SELECT AVG(SPI) 
    FROM RESULT
);
--Part – C:
--23. Display the students whose SPI is greater than at least one student of every branch.
SELECT S.RNO, S.NAME, S.BRANCH, R.SPI
FROM STUDENT_INFO S
JOIN RESULT R ON R.RNO = S.RNO
WHERE R.SPI > ALL (
    -- The minimum SPI from each branch
    SELECT MIN(R1.SPI)
    FROM RESULT R1
    JOIN STUDENT_INFO S1 ON R1.RNO = S1.RNO
    GROUP BY S1.BRANCH
);
--24. Display the students whose SPI is less than all students of CE branch.
SELECT S.RNO, S.NAME, S.BRANCH, R.SPI
FROM STUDENT_INFO S
JOIN RESULT R ON R.RNO = S.RNO
WHERE R.SPI < ALL (
    SELECT R1.SPI
    FROM RESULT R1
    JOIN STUDENT_INFO S1 ON R1.RNO = S1.RNO
    WHERE S1.BRANCH = 'CE'
);
--25. Display the branch that contains the student with highest SPI.
SELECT DISTINCT S.BRANCH
FROM STUDENT_INFO S
JOIN RESULT R ON R.RNO = S.RNO
WHERE R.SPI = (
    SELECT MAX(SPI) 
    FROM RESULT
);
--26. Display the students whose SPI is less than the SPI of every student in CE branch and greater than every
--student in ME branch.
SELECT S.RNO, S.NAME, S.BRANCH, R.SPI
FROM STUDENT_INFO S
JOIN RESULT R ON R.RNO = S.RNO
WHERE R.SPI < ALL (
    -- Less than ALL (or MIN) of CE
    SELECT R1.SPI
    FROM RESULT R1
    JOIN STUDENT_INFO S1 ON R1.RNO = S1.RNO
    WHERE S1.BRANCH = 'CE'
)
AND R.SPI > ALL (
    -- Greater than ALL (or MAX) of ME
    SELECT R2.SPI
    FROM RESULT R2
    JOIN STUDENT_INFO S2 ON R2.RNO = S2.RNO
    WHERE S2.BRANCH = 'ME'
);