use employees;

-- 1. Display student names along with their course names using INNER JOIN.
SELECT 
    students.StudentName, courses.CourseName
FROM
    students
        JOIN
    courses ON students.courseid = courses.courseid;

-- 2. Display StudentID, StudentName, CourseName, and Fees using INNER JOIN.
SELECT 
    students.studentname,
    students.studentid,
    courses.coursename,
    courses.fees
FROM
    students
        JOIN
    courses ON students.courseid = courses.courseid;
    
-- 3. Display all students along with their course names using LEFT JOIN.
SELECT 
    students.studentname, courses.coursename
FROM
    students
        LEFT JOIN
    courses ON students.courseid = courses.courseid;
    
-- 4. Display all students, including those who have not selected any course, using LEFT JOIN.
SELECT 
    students.studentid, students.studentname, courses.coursename
FROM
    students
        LEFT JOIN
    courses ON students.courseid = courses.courseid;

-- 5. Display all courses along with the student names using RIGHT JOIN.
SELECT 
    courses.coursename, students.studentname
FROM
    students
        RIGHT JOIN
    courses ON students.courseid = courses.courseid;

-- 6. Display all courses, including courses that have no students enrolled, using RIGHT JOIN. 
SELECT 
    courses.coursename, courses.courseid, students.studentname
FROM
    students
        RIGHT JOIN
    courses ON students.courseid = courses.courseid;
    
-- 7. Find students who have not enrolled in any course using LEFT JOIN and IS NULL.
SELECT 
    students.studentname, students.studentid
FROM
    students
        LEFT JOIN
    courses ON students.courseid = courses.courseid
WHERE
    courses.courseid IS NULL;

-- 8. Find courses that have no students enrolled using RIGHT JOIN and IS NULL.
SELECT 
    courses.courseid, courses.coursename
FROM
    students
        RIGHT JOIN
    courses ON students.courseid = courses.courseid
WHERE
    students.studentid IS NULL;

-- 9. Display student names, course names, and fees for all matching records using INNER JOIN.

-- Left join 
SELECT 
    students.studentname, courses.coursename, courses.fees
FROM
    students
        JOIN
    courses ON students.courseid = courses.courseid;
    
--  10. Display all students and all courses, including unmatched records, using LEFT JOIN and RIGHT JOIN. Write separate queries for both.
SELECT 
    students.studentname, courses.coursename, courses.fees
FROM
    students
       left  JOIN
    courses ON students.courseid = courses.courseid;
  
  -- right join 
    
    SELECT 
    students.studentname, courses.coursename, courses.fees
FROM
    students
         right JOIN
    courses ON students.courseid = courses.courseid;
    