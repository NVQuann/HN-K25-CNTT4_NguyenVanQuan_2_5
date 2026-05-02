CREATE DATABASE kiemtra_1_5;
USE kiemtra_1_5;

CREATE TABLE teachers (
id INT PRIMARY KEY AUTO_INCREMENT,
full_name VARCHAR(100) NOT NULL,
salary DECIMAL(10,2) NOT NULL
);

CREATE TABLE courses (
id INT PRIMARY KEY AUTO_INCREMENT,
course_name VARCHAR(100) NOT NULL,
teacher_id INT,
credits INT NOT NULL,
tuition_fee DECIMAL(10,2) NOT NULL,
FOREIGN KEY (teacher_id) REFERENCES teachers(id)
);

CREATE TABLE students (
id INT PRIMARY KEY AUTO_INCREMENT,
full_name VARCHAR(100) NOT NULL,
date_of_birth DATE NOT NULL,
gender ENUM('Nam', 'Nữ') NOT NULL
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
('Nguyễn Văn An', 15000000),
('Trần Thị Bình', 13000000),
('Lê Minh IT', 14000000);

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) VALUES
('Lập trình Python IT', 3, 3, 3000000),
('Cơ sở dữ liệu IT', 3, 3, 2800000),
('Toán cao cấp', 1, 4, 2500000),
('Vật lý đại cương', 2, 3, 2200000),
('Kỹ năng mềm', 1, 2, 1500000),
('Thiết kế đồ họa', NULL, 3, 3500000);

INSERT INTO students (full_name, date_of_birth, gender) VALUES
('Phạm Văn Cường', '2003-05-12', 'Nam'),
('Hoàng Thị Dung', '2003-08-20', 'Nữ'),
('Đỗ Quang Huy', '2002-11-03', 'Nam'),
('Vũ Thị Hoa', '2003-02-17', 'Nữ'),
('Ngô Văn Khoa', '2002-07-25', 'Nam'),
('Bùi Thị Lan', '2003-09-14', 'Nữ'),
('Đinh Văn Mạnh', '2002-04-08', 'Nam'),
('Lý Thị Nga', '2003-12-01', 'Nữ'),
('Trịnh Văn Phú', '2002-06-19', 'Nam'),
('Mai Thị Quỳnh', '2003-03-30', 'Nữ');

INSERT INTO enrollments (student_id, course_id, date, score) VALUES
(1, 1, '2024-09-01', 8.5),
(1, 3, '2024-09-01', 7.0),
(2, 1, '2024-09-01', 9.0),
(2, 4, '2024-09-01', 6.5),
(3, 2, '2024-09-01', 7.5),
(3, 5, '2024-09-01', 8.0),
(4, 1, '2024-09-01', 6.0),
(4, 2, '2024-09-01', 9.5),
(5, 3, '2024-09-01', 7.0),
(5, 4, '2024-09-01', 8.5),
(6, 2, '2024-09-01', 5.5),
(7, 5, '2024-09-01', 7.5),
(8, 3, '2024-09-01', 8.0),
(9, 1, '2024-09-02', NULL),
(10, 2, '2024-09-02', NULL);

SELECT t.full_name AS 'Tên GV', COUNT(c.id) AS 'Số lượng khóa học'
FROM teachers t
LEFT JOIN courses c ON t.id = c.teacher_id
GROUP BY t.id, t.full_name;

SELECT c.course_name AS 'Tên khóa học', COUNT(e.id) * c.tuition_fee AS 'Tổng doanh thu'
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id, c.course_name, c.tuition_fee;

SELECT s.full_name AS 'Tên sinh viên', COUNT(e.id) AS 'Số lượng môn học'
FROM students s
JOIN enrollments e ON s.id = e.student_id
GROUP BY s.id, s.full_name, DATE_FORMAT(e.date, '%Y-%m')
HAVING COUNT(e.id) >= 3;

SELECT c.course_name AS 'Tên khóa học', ROUND(AVG(e.score), 2) AS 'Điểm trung bình'
FROM courses c
JOIN enrollments e ON c.id = e.course_id
WHERE e.score IS NOT NULL
GROUP BY c.id, c.course_name
HAVING AVG(e.score) < 5.0;