DROP DATABASE IF EXISTS StudentInformationSystem;
CREATE DATABASE StudentInformationSystem;
USE StudentInformationSystem;

CREATE TABLE Department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    office_location VARCHAR(100)
);

CREATE TABLE Program (
    program_id INT PRIMARY KEY,
    department_id INT NOT NULL,
    program_name VARCHAR(100) NOT NULL,
    degree_level VARCHAR(50) NOT NULL,
    CONSTRAINT fk_program_department
        FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    program_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    gender CHAR(1),
    date_of_birth DATE,
    CONSTRAINT fk_student_program
        FOREIGN KEY (program_id) REFERENCES Program(program_id),
    CONSTRAINT chk_student_gender
        CHECK (gender IN ('M', 'F'))
);

CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY,
    department_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    CONSTRAINT fk_instructor_department
        FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    department_id INT NOT NULL,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    course_name VARCHAR(100) NOT NULL,
    credit_hours INT NOT NULL,
    CONSTRAINT fk_course_department
        FOREIGN KEY (department_id) REFERENCES Department(department_id),
    CONSTRAINT chk_course_credit
        CHECK (credit_hours > 0)
);

CREATE TABLE Semester (
    semester_id INT PRIMARY KEY,
    semester_name VARCHAR(50) NOT NULL,
    academic_year VARCHAR(20) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    CONSTRAINT chk_semester_dates
        CHECK (end_date > start_date)
);

CREATE TABLE ClassSection (
    section_id INT PRIMARY KEY,
    course_id INT NOT NULL,
    instructor_id INT NOT NULL,
    semester_id INT NOT NULL,
    section_number VARCHAR(20) NOT NULL,
    room_no VARCHAR(20),
    schedule_time VARCHAR(100),
    capacity INT NOT NULL,
    CONSTRAINT fk_section_course
        FOREIGN KEY (course_id) REFERENCES Course(course_id),
    CONSTRAINT fk_section_instructor
        FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id),
    CONSTRAINT fk_section_semester
        FOREIGN KEY (semester_id) REFERENCES Semester(semester_id),
    CONSTRAINT chk_section_capacity
        CHECK (capacity > 0)
);

CREATE TABLE Enrollment (
    student_id INT NOT NULL,
    section_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    enrollment_status VARCHAR(20) NOT NULL,
    PRIMARY KEY (student_id, section_id),
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id) REFERENCES Student(student_id),
    CONSTRAINT fk_enrollment_section
        FOREIGN KEY (section_id) REFERENCES ClassSection(section_id),
    CONSTRAINT chk_enrollment_status
        CHECK (enrollment_status IN ('Active', 'Dropped', 'Completed'))
);

CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    section_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    attendance_status VARCHAR(20) NOT NULL,
    CONSTRAINT fk_attendance_enrollment
        FOREIGN KEY (student_id, section_id) REFERENCES Enrollment(student_id, section_id),
    CONSTRAINT chk_attendance_status
        CHECK (attendance_status IN ('Present', 'Absent', 'Late'))
);

CREATE TABLE Grade (
    student_id INT NOT NULL,
    section_id INT NOT NULL,
    marks DECIMAL(5,2) NOT NULL,
    letter_grade VARCHAR(2),
    PRIMARY KEY (student_id, section_id),
    CONSTRAINT fk_grade_enrollment
        FOREIGN KEY (student_id, section_id) REFERENCES Enrollment(student_id, section_id),
    CONSTRAINT chk_grade_marks
        CHECK (marks >= 0 AND marks <= 100)
);

INSERT INTO Department VALUES
(1, 'Computer Science', 'Building A'),
(2, 'Information Systems', 'Building B'),
(3, 'Business Administration', 'Building C'),
(4, 'English Language', 'Building D');

INSERT INTO Program VALUES
(101, 1, 'Computer Science', 'Bachelor'),
(102, 1, 'Software Engineering', 'Bachelor'),
(103, 2, 'Information Systems', 'Bachelor'),
(104, 2, 'Data Analytics', 'Bachelor'),
(105, 3, 'Business Administration', 'Bachelor'),
(106, 3, 'Accounting', 'Bachelor'),
(107, 4, 'English Language', 'Bachelor'),
(108, 4, 'Translation', 'Bachelor');

INSERT INTO Student VALUES
(1001, 101, 'Ahmed', 'Ali', 'ahmed.ali@student.edu', '0551111111', 'M', '2004-02-15'),
(1002, 101, 'Sara', 'Mohammed', 'sara.mohammed@student.edu', '0552222222', 'F', '2003-07-21'),
(1003, 102, 'Khaled', 'Hassan', 'khaled.hassan@student.edu', '0553333333', 'M', '2004-11-10'),
(1004, 103, 'Mona', 'Salem', 'mona.salem@student.edu', '0554444444', 'F', '2003-05-18'),
(1005, 103, 'Omar', 'Nasser', 'omar.nasser@student.edu', '0555555555', 'M', '2004-01-09'),
(1006, 104, 'Reem', 'Fahad', 'reem.fahad@student.edu', '0556666666', 'F', '2004-09-30'),
(1007, 105, 'Faisal', 'Saeed', 'faisal.saeed@student.edu', '0557777777', 'M', '2003-12-12'),
(1008, 105, 'Nora', 'Adel', 'nora.adel@student.edu', '0558888888', 'F', '2004-06-25'),
(1009, 106, 'Yousef', 'Khalid', 'yousef.khalid@student.edu', '0559999999', 'M', '2003-03-14'),
(1010, 107, 'Huda', 'Amin', 'huda.amin@student.edu', '0561111111', 'F', '2004-08-08'),
(1011, 108, 'Majed', 'Saleh', 'majed.saleh@student.edu', '0562222222', 'M', '2003-10-20'),
(1012, 102, 'Lama', 'Ibrahim', 'lama.ibrahim@student.edu', '0563333333', 'F', '2004-04-05');

INSERT INTO Instructor VALUES
(201, 1, 'Abdullah', 'Saleh', 'abdullah.saleh@university.edu', '0501111111'),
(202, 1, 'Hanan', 'Yousef', 'hanan.yousef@university.edu', '0502222222'),
(203, 2, 'Mariam', 'Khalid', 'mariam.khalid@university.edu', '0503333333'),
(204, 2, 'Sultan', 'Ahmed', 'sultan.ahmed@university.edu', '0504444444'),
(205, 3, 'Nasser', 'Omar', 'nasser.omar@university.edu', '0505555555'),
(206, 3, 'Abeer', 'Fahad', 'abeer.fahad@university.edu', '0506666666'),
(207, 4, 'Fatimah', 'Ali', 'fatimah.ali@university.edu', '0507777777'),
(208, 4, 'Rami', 'Hassan', 'rami.hassan@university.edu', '0508888888');

INSERT INTO Course VALUES
(301, 1, 'CS101', 'Introduction to Programming', 3),
(302, 1, 'CS205', 'Database Systems', 3),
(303, 1, 'SE210', 'Software Requirements', 3),
(304, 2, 'IS201', 'Information Systems Fundamentals', 3),
(305, 2, 'DA220', 'Data Analytics Basics', 3),
(306, 3, 'BUS101', 'Principles of Management', 3),
(307, 3, 'ACC110', 'Financial Accounting', 3),
(308, 4, 'ENG101', 'Academic Writing', 2),
(309, 4, 'TR201', 'Introduction to Translation', 3),
(310, 1, 'CS310', 'Web Development', 3);

INSERT INTO Semester VALUES
(401, 'Fall', '2025-2026', '2025-09-01', '2025-12-20'),
(402, 'Spring', '2025-2026', '2026-01-15', '2026-05-10'),
(403, 'Summer', '2025-2026', '2026-06-01', '2026-07-30');

INSERT INTO ClassSection VALUES
(501, 301, 201, 402, '01', 'A101', 'Sunday 08:00 - 10:00', 35),
(502, 302, 202, 402, '01', 'A202', 'Monday 10:00 - 12:00', 30),
(503, 303, 201, 402, '01', 'A203', 'Tuesday 09:00 - 11:00', 25),
(504, 304, 203, 402, '01', 'B101', 'Sunday 11:00 - 01:00', 35),
(505, 305, 204, 402, '01', 'B202', 'Wednesday 08:00 - 10:00', 30),
(506, 306, 205, 402, '01', 'C101', 'Monday 01:00 - 03:00', 40),
(507, 307, 206, 402, '01', 'C202', 'Tuesday 12:00 - 02:00', 35),
(508, 308, 207, 402, '01', 'D101', 'Thursday 09:00 - 11:00', 40),
(509, 309, 208, 402, '01', 'D202', 'Wednesday 12:00 - 02:00', 30),
(510, 310, 202, 402, '01', 'A301', 'Thursday 01:00 - 03:00', 25);

INSERT INTO Enrollment VALUES
(1001, 501, '2026-01-16', 'Active'),
(1001, 502, '2026-01-16', 'Active'),
(1002, 501, '2026-01-17', 'Active'),
(1002, 502, '2026-01-17', 'Active'),
(1003, 501, '2026-01-18', 'Active'),
(1003, 503, '2026-01-18', 'Active'),
(1004, 504, '2026-01-16', 'Active'),
(1004, 505, '2026-01-16', 'Active'),
(1005, 504, '2026-01-17', 'Active'),
(1006, 505, '2026-01-18', 'Active'),
(1007, 506, '2026-01-16', 'Active'),
(1008, 506, '2026-01-17', 'Active'),
(1009, 507, '2026-01-18', 'Active'),
(1010, 508, '2026-01-16', 'Active'),
(1011, 509, '2026-01-17', 'Active'),
(1012, 503, '2026-01-18', 'Active'),
(1012, 510, '2026-01-18', 'Active'),
(1001, 510, '2026-01-19', 'Active'),
(1002, 508, '2026-01-19', 'Active'),
(1005, 505, '2026-01-19', 'Dropped');

INSERT INTO Attendance VALUES
(601, 1001, 501, '2026-01-22', 'Present'),
(602, 1001, 502, '2026-01-23', 'Present'),
(603, 1002, 501, '2026-01-22', 'Late'),
(604, 1002, 502, '2026-01-23', 'Present'),
(605, 1003, 501, '2026-01-22', 'Absent'),
(606, 1003, 503, '2026-01-24', 'Present'),
(607, 1004, 504, '2026-01-22', 'Present'),
(608, 1004, 505, '2026-01-25', 'Present'),
(609, 1005, 504, '2026-01-22', 'Absent'),
(610, 1006, 505, '2026-01-25', 'Present'),
(611, 1007, 506, '2026-01-23', 'Present'),
(612, 1008, 506, '2026-01-23', 'Late'),
(613, 1009, 507, '2026-01-24', 'Present'),
(614, 1010, 508, '2026-01-26', 'Present'),
(615, 1011, 509, '2026-01-25', 'Absent'),
(616, 1012, 503, '2026-01-24', 'Present'),
(617, 1012, 510, '2026-01-26', 'Present'),
(618, 1001, 510, '2026-01-26', 'Late'),
(619, 1002, 508, '2026-01-26', 'Present'),
(620, 1005, 505, '2026-01-25', 'Absent');

INSERT INTO Grade VALUES
(1001, 501, 88.50, 'B+'),
(1001, 502, 91.00, 'A'),
(1002, 501, 79.00, 'C+'),
(1002, 502, 84.00, 'B'),
(1003, 501, 72.50, 'C'),
(1003, 503, 86.00, 'B+'),
(1004, 504, 90.00, 'A'),
(1004, 505, 87.00, 'B+'),
(1005, 504, 65.00, 'D'),
(1006, 505, 92.00, 'A'),
(1007, 506, 81.00, 'B'),
(1008, 506, 77.00, 'C+'),
(1009, 507, 89.00, 'B+'),
(1010, 508, 94.00, 'A'),
(1011, 509, 70.00, 'C'),
(1012, 503, 85.00, 'B+'),
(1012, 510, 93.00, 'A'),
(1001, 510, 89.50, 'B+'),
(1002, 508, 82.00, 'B'),
(1005, 505, 58.00, 'F');