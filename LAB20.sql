--From the table STUDENT perform the following queries:
--Part – A:
SELECT * FROM STUDENT
--1. Display rank of students based on SPI.
SELECT SNAME,SPI,
      RANK() OVER(ORDER BY SPI DESC) AS RN
      FROM STUDENT
--2. Display dense rank of students based on SPI.
SELECT SNAME,SPI,
      DENSE_RANK() OVER(ORDER BY SPI DESC) AS RN
      FROM STUDENT
--3. Display sequential number for each student record.
SELECT SNAME,SPI,
      ROW_NUMBER() OVER(ORDER BY SPI DESC) AS RN
      FROM STUDENT
--4. Display branch-wise rank of students.
SELECT SNAME,BRANCH,SPI,
      RANK() OVER(
      PARTITION BY BRANCH
      ORDER BY SPI DESC) AS RN
      FROM STUDENT
--5. Display branch-wise dense ranking of students.
SELECT SNAME,BRANCH,SPI,
      DENSE_RANK() OVER(
      PARTITION BY BRANCH
      ORDER BY SPI DESC) AS RN
      FROM STUDENT
--6. Display branch-wise sequential numbering of students.
SELECT SNAME,BRANCH,SPI,
      ROW_NUMBER() OVER(
      PARTITION BY BRANCH
      ORDER BY SPI DESC) AS RN
      FROM STUDENT
--7. Display SNAME, Current SPI, Previous SPI and SPI Difference with previous student in ascending order of
--SPI.
SELECT SNAME,SPI,
      LAG(SPI) OVER(
      ORDER BY SPI) AS PS,
     SPI - LAG(SPI) OVER(
      ORDER BY SPI) AS DIFF
      FROM STUDENT
--8. Display SNAME, Current SPI, Next SPI and SPI Difference with next student in descending order of SPI.
SELECT SNAME,SPI,
      LEAD(SPI) OVER(
      ORDER BY SPI DESC) AS PS,
     SPI - LEAD(SPI) OVER(
      ORDER BY SPI DESC) AS DIF
      FROM STUDENT
--9. Display top 3 students based on SPI.
SELECT * FROM(
SELECT SNAME,BRANCH,SPI,
      DENSE_RANK() OVER(
      ORDER BY SPI DESC) AS RN
      FROM STUDENT) AS NEW
WHERE RN<=3;
--10. Display top 2 students from each branch.
SELECT * FROM(
SELECT SNAME,BRANCH,SPI,
      DENSE_RANK() OVER(
      PARTITION BY BRANCH
      ORDER BY SPI DESC) AS RN
      FROM STUDENT) AS NEW
WHERE RN<=2;
--Part – B:
--11. Display 5th highest SPI.
SELECT * FROM(
SELECT SNAME,BRANCH,SPI,
      DENSE_RANK() OVER(
      ORDER BY SPI DESC) AS RN
      FROM STUDENT) AS NEW
WHERE RN=5;
--12. Display 6th highest SPI.
SELECT * FROM(
SELECT SNAME,BRANCH,SPI,
      DENSE_RANK() OVER(
      ORDER BY SPI DESC) AS RN
      FROM STUDENT) AS NEW
WHERE RN=6;
--13. Display students having same ranking.
SELECT * FROM(
SELECT SNAME,BRANCH,SPI,
      DENSE_RANK() OVER(
      ORDER BY SPI DESC) AS RN,
      COUNT(*) OVER(
      PARTITION BY SPI
      ) AS C
      FROM STUDENT) AS NEW
WHERE C>1
ORDER BY SPI DESC
--14. Display SNAME, Previous SPI, Current SPI and Next SPI based on ascending order of SPI.
SELECT SNAME,SPI,LAG(SPI) OVER(ORDER BY SPI) AS PRE,LEAD(SPI) OVER(ORDER BY SPI) AS NEXT FROM STUDENT
--15. Display topper of each branch.
SELECT * FROM(
SELECT SNAME,BRANCH,SPI,
      DENSE_RANK() OVER(
      PARTITION BY BRANCH
      ORDER BY SPI DESC) AS RN
      FROM STUDENT) AS NEW
WHERE RN=1;
--Part – C:
--16. Display students whose SPI is greater than the previous student and less than the next student.
SELECT * FROM(
   SELECT SNAME,SPI,
   LEAD(SPI) OVER(ORDER BY SPI) AS NEXT,
   LAG(SPI) OVER(ORDER BY SPI) AS PRE FROM STUDENT)  AS NEW
WHERE SPI>PRE AND SPI<NEXT;
--17. Display branch-wise second topper students.
SELECT * FROM(
SELECT SNAME,BRANCH,SPI,
      DENSE_RANK() OVER(
      PARTITION BY BRANCH
      ORDER BY SPI DESC) AS RN
      FROM STUDENT) AS NEW
WHERE RN=2;
--18. Display students whose rank and dense rank are different.
SELECT * FROM(
SELECT SNAME,BRANCH,SPI,
      DENSE_RANK() OVER(
      ORDER BY SPI DESC) AS DRN,
      RANK() OVER(
      ORDER BY SPI DESC) AS RN
      FROM STUDENT) AS NEW
WHERE DRN!=RN;
--19. Display consecutive students having same branch ordered by SPI.
SELECT SNAME, BRANCH, SPI 
FROM (
    SELECT SNAME, BRANCH, SPI,
           LAG(BRANCH) OVER(ORDER BY SPI) AS PrevBranch,
           LEAD(BRANCH) OVER(ORDER BY SPI) AS NextBranch
    FROM STUDENT
) AS NEW
WHERE BRANCH = PrevBranch OR BRANCH = NextBranch
ORDER BY SPI;
--20. Display students whose SPI difference with previous student is maximum.
SELECT SNAME, SPI 
FROM (
    SELECT SNAME, SPI, DIFF,
           MAX(DIFF) OVER() AS MaxDiff
    FROM (
        SELECT SNAME, SPI,
               SPI - LAG(SPI) OVER(ORDER BY SPI) AS DIFF
        FROM STUDENT
    ) AS NEW
) AS NEW2
WHERE DIFF = MaxDiff;




