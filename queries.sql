
SELECT COUNT(*) AS total_students
FROM Student;

SELECT 
    d.department_name AS department_name,
    p.program_name AS program_name
FROM Department d
LEFT JOIN Program p
ON d.department_id = p.department_id
ORDER BY d.department_name;

SELECT 
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    g.marks
FROM Student s
JOIN Grade g
ON s.student_id = g.student_id
WHERE g.marks > (
    SELECT AVG(marks)
    FROM Grade
);

SELECT 
    course_code,
    course_name,
    credit_hours
FROM Course
WHERE course_code LIKE 'CS%'
AND department_id IN (1, 2)
AND credit_hours >= 3;


SELECT 
    s.student_id,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    c.course_code,
    c.course_name,
    CONCAT(i.first_name, ' ', i.last_name) AS instructor_name,
    sem.semester_name,
    sem.academic_year
FROM Student s
JOIN Enrollment e
ON s.student_id = e.student_id
JOIN ClassSection cs
ON e.section_id = cs.section_id
JOIN Course c
ON cs.course_id = c.course_id
JOIN Instructor i
ON cs.instructor_id = i.instructor_id
JOIN Semester sem
ON cs.semester_id = sem.semester_id
ORDER BY s.student_id;


SELECT 
    'Student' AS person_type, first_name, last_name, email
FROM Student
UNION ALL
SELECT 
    'Instructor' AS person_type, first_name, last_name, email
FROM Instructor;

SELECT course_code
FROM Course
WHERE credit_hours >= 3
EXCEPT ALL
SELECT course_code
FROM Course
WHERE course_code LIKE 'CS%';

SELECT course_code
FROM Course
WHERE credit_hours >= 3
INTERSECT
SELECT course_code
FROM Course
WHERE department_id = 1;

SELECT 
    c.course_code,
    c.course_name,
    COUNT(e.student_id) AS total_enrolled_students
FROM Course c
JOIN ClassSection cs
ON c.course_id = cs.course_id
JOIN Enrollment e
ON cs.section_id = e.section_id
GROUP BY c.course_id, c.course_code, c.course_name
HAVING COUNT(e.student_id) >= 2
ORDER BY total_enrolled_students DESC;

SELECT DISTINCT
    s.student_id AS student_number,
    CONCAT(s.first_name, ' ', s.last_name) AS student_name,
    g.marks AS final_marks
FROM Student s
JOIN Grade g
ON s.student_id = g.student_id
WHERE g.marks >= 80
ORDER BY final_marks DESC;



