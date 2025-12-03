CREATE SCHEMA scholarship;
Set search_path to scholarship;

CREATE TABLE students (
                          id serial PRIMARY KEY,
                          name VARCHAR(50) NOT NULL,
                         age INT,
                          major VARCHAR(50),
                          gpa DECIMAL(3,2)
);
CREATE TABLE scholarship (
                          id serial PRIMARY KEY,
                          student_id INT references students(id),
                          name VARCHAR(50),
                          amount DECIMAL(10,2),
                          year int
);

INSERT INTO students (name, age, major, gpa) VALUES
                                                                         ( 'An', 20, 'CNTT', 3.5),
                                                                         ('Bình', 21, 'Toán', 3.2),
                                                                         ( 'Cường', 22, 'CNTT', 3.8),
                                                                         ( 'Dương', '20',  'Vật Lý', 3.0),
                                                                         ('Em', 21,  'CNTT', 2.9);
INSERT INTO scholarship (student_id, name, amount, year) VALUES
                                                 ( 1, 'Học bổng xuất sắc', '1000', 2025),
                                                 ( 3, 'Học bổng xuất sắc', '1200', 2025),
                                                 ( 2, 'Học bổng khuyến khích', '500', 2025),
                                                 ( 4, 'Học bổng khuyến khích', '400', 2025);
--Thêm học bổng mới cho sinh viên "Em" với tên "Học bổng khuyến khích" và giá trị 450 cho năm 2025
INSERT INTO scholarship values ('5', '5','Học bổng khuyến khích', 450,2025);

--Cap nhat du lieu
UPDATE students
SET gpa = 4.0
FROM scholarship
WHERE scholarship.student_id = students.id
  AND scholarship.name = 'Học bổng xuất sắc';

--Xóa các học bổng của sinh viên có GPA < 3.0
DELETE FROM scholarship
    USING students
WHERE scholarship.student_id = students.id
  AND students.gpa < 3.0;


-- Liệt kê tên sinh viên, chuyên ngành, tên học bổng và số tiền của các học bổng năm 2025, sắp xếp theo số tiền giảm dần
SELECT
    students.name AS student_name,
    students.major,
    scholarship.name AS scholarship_name,
    scholarship.amount
FROM scholarship
         JOIN students ON students.id = scholarship.student_id
WHERE scholarship.year = 2025
ORDER BY scholarship.amount DESC;

-- Liệt kê các sinh viên có nhiều hơn 1 học bổng (sử dụng GROUP BY và HAVING)
SELECT
    students.id,
    students.name,
    students.major,
    COUNT(scholarship.id) AS scholarship_count
FROM students
         JOIN scholarship ON scholarship.student_id = students.id
GROUP BY students.id, students.name, students.major
HAVING COUNT(scholarship.id) > 1;

--Liệt kê sinh viên có tên chứa chữ 'C' và nhận học bổng > 1000
SELECT * FROM students
         JOIN scholarship ON scholarship.student_id = students.id
WHERE students.name ILIKE ('%C%') AND scholarship.amount >1000;

--Hiển thị sinh viên ngành CNTT, sắp xếp giảm dần theo GPA, sau đó tăng dần theo tên
Select * from students
order by gpa desc
LIMIT 2
Offset 1;
