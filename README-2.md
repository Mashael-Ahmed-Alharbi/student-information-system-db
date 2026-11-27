# Student Information System Database

A relational database for a university student information system: schema design, implementation in MySQL, sample data, and 10 analytical queries. Built as a team project (5 students) for the Database course at Umm Al-Qura University.

## What it models

Departments and the programs they offer, students and instructors, courses and the class sections that teach them each semester, student enrollment, attendance, and final grades.

## Schema (10 tables)

| Table | Description |
| --- | --- |
| `Department` | Academic departments |
| `Program` | Degree programs, each belonging to a department |
| `Student` | Student details, linked to a program |
| `Instructor` | Instructor details, linked to a department |
| `Course` | Courses with code, name, and credit hours, owned by a department |
| `Semester` | Academic terms with start and end dates |
| `ClassSection` | A course offered in a semester by an instructor, with room, schedule, and capacity |
| `Enrollment` | Which student is enrolled in which section, with a status (junction table) |
| `Attendance` | Attendance record per student and section |
| `Grade` | Marks and letter grade per enrollment |

`Enrollment` resolves the many-to-many relationship between students and class sections. `Attendance` and `Grade` reference `Enrollment` through a composite foreign key, so only enrolled students can have attendance or grades.

### Constraints

- Primary keys on every table (composite keys on `Enrollment` and `Grade`)
- 11 foreign keys
- 7 `CHECK` constraints: gender is `M` or `F`, credit hours > 0, semester end date after start date, section capacity > 0, enrollment status in (`Active`, `Dropped`, `Completed`), attendance status in (`Present`, `Absent`, `Late`), marks between 0 and 100
- `UNIQUE` on student and instructor emails, course code, and department name

## Queries (`queries.sql`)

1. Total number of students
2. Every department with its programs (`LEFT JOIN`)
3. Students whose marks are above the overall average (subquery)
4. Computer Science courses with 3 or more credit hours (`LIKE`, `IN`)
5. Full enrollment details joining 6 tables: student, enrollment, section, course, instructor, semester
6. All students and instructors in one list (`UNION ALL`)
7. Courses with 3 or more credit hours, excluding CS courses (`EXCEPT ALL`)
8. Courses with 3 or more credit hours in department 1 (`INTERSECT`)
9. Courses with at least 2 enrolled students (`GROUP BY`, `HAVING`)
10. Students with marks of 80 or above (`DISTINCT`, `ORDER BY`)

## How to run

Requires MySQL 8.0.31 or later (needed for `EXCEPT ALL` and `INTERSECT`).

1. Run `implementation_queries.sql` first. It creates the `StudentInformationSystem` database, the tables, and the sample data. **It drops any existing database with that name.**
2. Run `queries.sql` in the same session (or run `USE StudentInformationSystem;` first).

All sample data is fictional.

## My contribution

I contributed to the database design (ER diagram and normalization), implemented the schema in MySQL Workbench with primary keys, foreign keys, and `CHECK` constraints, loaded the sample data, and wrote queries including the 6-table join and the `UNION ALL` query. The project was completed with my teammates.

## Known limitations

- `Grade.letter_grade` can be derived from `marks`. Storing both is a small deviation from strict 3NF; a stricter design would compute it or look it up from a grade-scale table.
- The constraints do not stop a grade from being recorded for a dropped enrollment (the sample data has one such row). A trigger could enforce this.
