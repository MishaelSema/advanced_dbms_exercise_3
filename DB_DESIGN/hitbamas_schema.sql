
CREATE DATABASE IF NOT EXISTS hitbamas;
USE hitbamas;

CREATE TABLE IF NOT EXISTS MANAGEMENT (
    management_id INT PRIMARY KEY,
    code VARCHAR(10) UNIQUE NOT NULL,
    name VARCHAR(50) NOT NULL,
    type VARCHAR(20)
);

INSERT INTO MANAGEMENT VALUES
(1, 'SCI', 'Faculty of Science & Engineering', 'Academic'),
(2, 'BUS', 'Faculty of Business & Management Sciences', 'Academic'),
(3, 'HTC', 'Higher Teacher Training College', 'Academic'),
(4, 'ADM', 'Central Administration', 'Administrative'),
(5, 'LIB', 'Library & Information Services', 'Support');

CREATE TABLE IF NOT EXISTS STUDENT (
    student_id INT PRIMARY KEY,
    student_number VARCHAR(15) UNIQUE NOT NULL,
    first_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(30) NOT NULL,
    email VARCHAR(50) UNIQUE NOT NULL,
    status VARCHAR(15),
    management_id INT,
    FOREIGN KEY (management_id) REFERENCES MANAGEMENT(management_id)
);

INSERT INTO STUDENT VALUES
(1, 'S001', 'Afuh Flynn', 'Tembeng', 'afuh.flynn@student.hitbamas.edu.cm', 'Active', 1),
(2, 'S002', 'Fombele Laura', 'Nengu', 'fombele.laura@student.hitbamas.edu.cm', 'Active', 1),
(3, 'S003', 'Brandon Suh', 'Chia', 'brandon.chia@student.hitbamas.edu.cm', 'Active', 1),
(4, 'S004', 'Vanessa Eyong', 'Bessem', 'vanessa.bessem@student.hitbamas.edu.cm', 'Active', 1),
(5, 'S005', 'Kevin Fotso', 'Wambo', 'kevin.wambo@student.hitbamas.edu.cm', 'Active', 2),
(6, 'S006', 'Miriam Ayuk', 'Tabe', 'miriam.tabe@student.hitbamas.edu.cm', 'Active', 3);

CREATE TABLE IF NOT EXISTS TEACHER (
    teacher_id INT PRIMARY KEY,
    employee_number VARCHAR(15) UNIQUE NOT NULL,
    first_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(30) NOT NULL,
    email VARCHAR(50) UNIQUE NOT NULL,
    management_id INT,
    status VARCHAR(15),
    FOREIGN KEY (management_id) REFERENCES MANAGEMENT(management_id)
);

INSERT INTO TEACHER VALUES
(1, 'T001', 'Dr. Jean-Paul', 'Kamga', 'jp.kamga@hitbamas.edu.cm', 1, 'Active'),
(2, 'T002', 'Eng. Marie-Claire', 'Che', 'mc.che@hitbamas.edu.cm', 1, 'Active'),
(3, 'T003', 'Dr. Alphonse', 'Tabi', 'a.tabi@hitbamas.edu.cm', 2, 'Active'),
(4, 'T004', 'Eng. Victorine', 'Ngwa', 'v.ngwa@hitbamas.edu.cm', 3, 'Active');

CREATE TABLE IF NOT EXISTS COURSE (
    course_id INT PRIMARY KEY,
    course_code VARCHAR(15) UNIQUE NOT NULL,
    title VARCHAR(50) NOT NULL,
    management_id INT,
    is_active BOOLEAN,
    FOREIGN KEY (management_id) REFERENCES MANAGEMENT(management_id)
);

INSERT INTO COURSE VALUES
(1, 'CSC201', 'Advanced Database Management Systems', 1, TRUE),
(2, 'CSC202', 'Full-Stack Web Application Engineering', 1, TRUE),
(3, 'ACC201', 'Corporate Financial Accounting', 2, TRUE),
(4, 'TEL201', 'Digital Signal Processing & Fiber Optics', 3, TRUE);

CREATE TABLE IF NOT EXISTS ADMINISTRATOR (
    admin_id INT PRIMARY KEY,
    employee_number VARCHAR(15) UNIQUE NOT NULL,
    first_name VARCHAR(30) NOT NULL,
    last_name VARCHAR(30) NOT NULL,
    email VARCHAR(50) UNIQUE NOT NULL,
    management_id INT,
    is_active BOOLEAN,
    FOREIGN KEY (management_id) REFERENCES MANAGEMENT(management_id)
);

INSERT INTO ADMINISTRATOR VALUES
(1, 'A001', 'Mrs. Clarisse Ngo', 'Bilong', 'admissions@hitbamas.edu.cm', 4, TRUE),
(2, 'A002', 'Mr. Patrick Abanda', 'Etoa', 'exams@hitbamas.edu.cm', 4, TRUE),
(3, 'A003', 'Ms. Nadine Mbah', 'Fru', 'studentaffairs@hitbamas.edu.cm', 4, TRUE);

CREATE TABLE IF NOT EXISTS CLASS (
    class_id INT PRIMARY KEY,
    course_id INT NOT NULL,
    term VARCHAR(15) NOT NULL,
    academic_year VARCHAR(15) NOT NULL,
    teacher_id INT NOT NULL,
    section_code VARCHAR(5) NOT NULL,
    status VARCHAR(15),
    approved_by_admin_id INT NULL,
    FOREIGN KEY (course_id) REFERENCES COURSE(course_id),
    FOREIGN KEY (teacher_id) REFERENCES TEACHER(teacher_id),
    FOREIGN KEY (approved_by_admin_id) REFERENCES ADMINISTRATOR(admin_id),
    UNIQUE (course_id, term, academic_year, section_code)
);

INSERT INTO CLASS VALUES
(1, 1, 'Term 1', '2025/2026', 1, 'A', 'Open', 1),
(2, 2, 'Term 1', '2025/2026', 2, 'A', 'Open', 1),
(3, 3, 'Term 1', '2025/2026', 3, 'A', 'Open', 2),
(4, 4, 'Term 1', '2025/2026', 4, 'A', 'Open', 3);

CREATE TABLE IF NOT EXISTS ENROLLMENT (
    student_id INT,
    class_id INT,
    status VARCHAR(15),
    grade VARCHAR(5),
    PRIMARY KEY (student_id, class_id),
    FOREIGN KEY (student_id) REFERENCES STUDENT(student_id),
    FOREIGN KEY (class_id) REFERENCES CLASS(class_id)
);

INSERT INTO ENROLLMENT VALUES
(1, 1, 'Enrolled', 'A'),
(1, 2, 'Enrolled', 'A'),
(2, 1, 'Enrolled', 'A'),
(2, 2, 'Enrolled', 'A-'),
(3, 1, 'Enrolled', 'B+'),
(4, 2, 'Enrolled', 'B'),
(5, 3, 'Enrolled', 'A-'),
(6, 4, 'Enrolled', 'B+');
