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

SELECT s.id, s.full_name, s.date_of_birth
FROM students s
WHERE s.date_of_birth > (
    SELECT date_of_birth
    FROM students
    WHERE id = 'SV001'
);
SELECT s.id AS student_id, s.full_name, e.score
FROM enrollments e
JOIN students s ON e.student_id = s.id
JOIN courses c ON e.course_id = c.id
WHERE c.course_name = 'Tiếng Anh Giao Tiếp'
  AND e.score = (
      SELECT MAX(e2.score)
      FROM enrollments e2
      JOIN courses c2 ON e2.course_id = c2.id
      WHERE c2.course_name = 'Tiếng Anh Giao Tiếp'
  );
SELECT s.id, s.full_name, s.date_of_birth, s.gender
FROM students s
LEFT JOIN enrollments e ON s.id = e.student_id
WHERE e.id IS NULL;
DELETE FROM enrollments
WHERE course_id = (
    SELECT id FROM courses WHERE course_name = 'Triết học'
);
DELETE FROM courses
WHERE course_name = 'Triết học';
