CREATE TABLE teachers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(12,2) NOT NULL
);

CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    credits INT NOT NULL,
    tuition_fee DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender ENUM('Male','Female') NOT NULL
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    date DATE NOT NULL,
    score DECIMAL(4,2),
    FOREIGN KEY (student_id) REFERENCES students(id),
    FOREIGN KEY (course_id) REFERENCES courses(id)
);
INSERT INTO teachers (full_name, salary) VALUES
('Nguyen Van A', 15000000),
('Tran Thi B', 16000000),
('Le Van C', 17000000);
INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) VALUES
('IT Cơ bản', 1, 3, 5000000),
('Lập trình Java', 1, 4, 6000000),
('Cơ sở dữ liệu', 2, 3, 5500000),
('Mạng máy tính', 2, 3, 5200000),
('Phân tích hệ thống', 3, 4, 6500000),
('Quản trị dự án', NULL, 2, 4000000); 
INSERT INTO students (full_name, date_of_birth, gender) VALUES
('Pham Minh D', '2002-05-12', 'Male'),
('Nguyen Thi E', '2001-09-20', 'Female'),
('Tran Van F', '2003-01-15', 'Male'),
('Le Thi G', '2002-11-30', 'Female'),
('Hoang Van H', '2001-07-07', 'Male'),
('Do Thi I', '2003-03-25', 'Female'),
('Nguyen Van J', '2002-08-18', 'Male'),
('Pham Thi K', '2001-12-05', 'Female'),
('Tran Van L', '2003-04-10', 'Male'),
('Le Thi M', '2002-06-22', 'Female');
INSERT INTO enrollments (student_id, course_id, date, score) VALUES
(1, 1, '2026-04-01', 8.5),
(2, 1, '2026-04-01', 7.0),
(3, 2, '2026-04-02', 9.0),
(4, 2, '2026-04-02', NULL), 
(5, 3, '2026-04-03', 6.5),
(6, 3, '2026-04-03', 8.0),
(7, 4, '2026-04-04', 7.5),
(8, 4, '2026-04-04', 8.2),
(9, 5, '2026-04-05', 9.1),
(10, 5, '2026-04-05', NULL), 
(1, 6, '2026-04-06', 7.8),
(2, 6, '2026-04-06', 6.9),
(3, 3, '2026-04-07', 8.4),
(4, 4, '2026-04-07', 7.7),
(5, 2, '2026-04-08', 8.0);
UPDATE teachers
SET salary = salary * 1.10
WHERE id IN (
    SELECT teacher_id
    FROM courses
    WHERE course_name LIKE '%IT%'
);
SELECT t.full_name AS teacher_name,
       COUNT(c.id) AS total_courses
FROM teachers t
LEFT JOIN courses c ON t.id = c.teacher_id
GROUP BY t.full_name;
SELECT c.course_name,
       COUNT(e.id) AS total_enrollments,
       (COUNT(e.id) * c.tuition_fee) AS total_revenue
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
GROUP BY c.course_name, c.tuition_fee;
SELECT s.full_name AS student_name,
       e.date,
       COUNT(DISTINCT e.course_id) AS total_courses
FROM enrollments e
JOIN students s ON e.student_id = s.id
GROUP BY s.full_name, e.date
HAVING COUNT(DISTINCT e.course_id) >= 3;
SELECT c.course_name,
       AVG(e.score) AS avg_score
FROM courses c
JOIN enrollments e ON c.id = e.course_id
WHERE e.score IS NOT NULL
GROUP BY c.course_name
HAVING AVG(e.score) < 5.0;
