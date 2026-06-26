-- ===========================================
-- HỆ THỐNG QUẢN LÝ KHÓA HỌC TRUNG TÂM ĐÀO TẠO
-- ===========================================

DROP DATABASE IF EXISTS CourseManagement;
CREATE DATABASE CourseManagement;
USE CourseManagement;

-- ===========================================
-- YÊU CẦU 1: TẠO CSDL
-- ===========================================

CREATE TABLE students(
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    gender VARCHAR(10),
    age INT
);

CREATE TABLE courses(
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    tuition_fee DECIMAL(12,2)
);

CREATE TABLE enrollments(
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enroll_date DATE,
    score DECIMAL(4,2),

    FOREIGN KEY(student_id) REFERENCES students(student_id),
    FOREIGN KEY(course_id) REFERENCES courses(course_id)
);

-- ===========================================
-- YÊU CẦU 2 + 3: THÊM DỮ LIỆU
-- ===========================================

-- Students (10)

INSERT INTO students(full_name,gender,age)
VALUES
('Nguyen Van A','Nam',20),
('Tran Thi B','Nu',19),
('Le Van C','Nam',21),
('Pham Thi D','Nu',22),
('Hoang Van E','Nam',20),
('Vo Thi F','Nu',18),
('Do Van G','Nam',23),
('Bui Thi H','Nu',20),
('Dang Van I','Nam',19),
('Nguyen Thi K','Nu',21);

-- Courses (5)

INSERT INTO courses(course_name,tuition_fee)
VALUES
('Java',3000000),
('Python',3500000),
('MySQL',2500000),
('ReactJS',4000000),
('Testing',2800000);

-- Enrollments (15)

INSERT INTO enrollments(student_id,course_id,enroll_date,score)
VALUES
(1,1,'2026-01-10',8.5),
(1,2,'2026-01-12',9.0),
(2,1,'2026-01-15',7.5),
(2,3,'2026-01-18',8.0),
(3,2,'2026-01-20',9.2),
(3,4,'2026-01-25',8.8),
(4,5,'2026-02-01',6.8),
(5,1,'2026-02-05',7.2),
(6,3,'2026-02-10',8.9),
(7,4,'2026-02-12',9.5),
(8,5,'2026-02-15',7.8),
(9,2,'2026-02-18',8.4),
(10,4,'2026-02-20',9.1),
(5,2,'2026-02-22',8.6),
(6,1,'2026-02-25',7.9);

-- CÂU 1
-- Hiển thị toàn bộ sinh viên

SELECT * FROM students;

-- CÂU 2
-- Hiển thị tên sinh viên và tuổi (Alias)

SELECT
    full_name AS "Tên sinh viên",
    age AS "Tuổi"
FROM students;

-- CÂU 3
-- Cập nhật tuổi của một sinh viên

UPDATE students
SET age = 22
WHERE student_id = 1;

-- CÂU 4
-- Xóa một bản ghi đăng ký học

DELETE FROM enrollments
WHERE enrollment_id = 15;

-- CÂU 5
-- Đếm số lượng sinh viên

SELECT COUNT(*) AS total_students
FROM students;


-- CÂU 6
-- Điểm cao nhất, thấp nhất, trung bình

SELECT
MAX(score) AS highest_score,
MIN(score) AS lowest_score,
AVG(score) AS average_score
FROM enrollments;

-- CÂU 7
-- Tổng học phí tất cả khóa học


SELECT
SUM(tuition_fee) AS total_tuition
FROM courses;

-- CÂU 8
-- Đếm số sinh viên theo từng khóa học

SELECT
c.course_name,
COUNT(e.student_id) AS total_student
FROM courses c
LEFT JOIN enrollments e
ON c.course_id=e.course_id
GROUP BY c.course_name;

-- CÂU 9
-- Điểm trung bình từng khóa học

SELECT
c.course_name,
AVG(e.score) AS average_score
FROM courses c
JOIN enrollments e
ON c.course_id=e.course_id
GROUP BY c.course_name;


-- CÂU 10
-- Khóa học có trên 2 sinh viên

SELECT
c.course_name,
COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id=e.course_id
GROUP BY c.course_name
HAVING COUNT(e.student_id)>2;

-- CÂU 11
-- Sinh viên có điểm cao nhất

SELECT
s.full_name,
e.score
FROM students s
JOIN enrollments e
ON s.student_id=e.student_id
WHERE e.score=
(
SELECT MAX(score)
FROM enrollments
);

-- CÂU 12
-- Sinh viên có điểm thấp nhất

SELECT
s.full_name,
e.score
FROM students s
JOIN enrollments e
ON s.student_id=e.student_id
WHERE e.score=
(
SELECT MIN(score)
FROM enrollments
);

-- CÂU 13
-- Sinh viên có điểm cao hơn điểm trung bình

SELECT
s.full_name,
e.score
FROM students s
JOIN enrollments e
ON s.student_id=e.student_id
WHERE e.score>
(
SELECT AVG(score)
FROM enrollments
);

-- CÂU 14
-- Khóa học học phí cao nhất

SELECT *
FROM courses
WHERE tuition_fee=
(
SELECT MAX(tuition_fee)
FROM courses
);

-- CÂU 15
-- Tên sinh viên - Tên khóa học - Điểm

SELECT
s.full_name,
c.course_name,
e.score
FROM enrollments e
JOIN students s
ON e.student_id=s.student_id
JOIN courses c
ON e.course_id=c.course_id;

-- CÂU 16
-- Tên sinh viên - Tên khóa học - Ngày đăng ký

SELECT
s.full_name,
c.course_name,
e.enroll_date
FROM enrollments e
JOIN students s
ON e.student_id=s.student_id
JOIN courses c
ON e.course_id=c.course_id;


-- CÂU 17
-- Đếm số lượng sinh viên từng khóa học


SELECT
c.course_name,
COUNT(e.student_id) AS total_student
FROM courses c
LEFT JOIN enrollments e
ON c.course_id=e.course_id
GROUP BY c.course_name;

-- CÂU 18
-- Điểm trung bình từng khóa học

SELECT
c.course_name,
ROUND(AVG(e.score),2) AS average_score
FROM courses c
JOIN enrollments e
ON c.course_id=e.course_id
GROUP BY c.course_name;

-- CÂU 19
-- Khóa học có nhiều sinh viên nhất

SELECT
c.course_name,
COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e
ON c.course_id=e.course_id
GROUP BY c.course_name
HAVING COUNT(e.student_id)=
(
SELECT MAX(total)
FROM
(
SELECT COUNT(student_id) AS total
FROM enrollments
GROUP BY course_id
) t
);

-- CÂU 20
-- Sinh viên học nhiều khóa học nhất

SELECT
s.full_name,
COUNT(e.course_id) AS total_course
FROM students s
JOIN enrollments e
ON s.student_id=e.student_id
GROUP BY s.student_id,s.full_name
HAVING COUNT(e.course_id)=
(
SELECT MAX(total)
FROM
(
SELECT COUNT(course_id) AS total
FROM enrollments
GROUP BY student_id
) t
);

-- CÂU 21
-- Sinh viên có điểm cao hơn điểm trung bình
-- của chính khóa học đang học


SELECT
s.full_name,
c.course_name,
e.score
FROM enrollments e
JOIN students s
ON e.student_id=s.student_id
JOIN courses c
ON e.course_id=c.course_id
WHERE e.score >
(
SELECT AVG(score)
FROM enrollments e2
WHERE e2.course_id=e.course_id
);