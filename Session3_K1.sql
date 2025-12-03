Create Table Students(
    id serial primary key ,
name varchar(50),
    age int,
    major varchar(50),
    gpa decimal(3,2)
);

-- THÊM SV mới
Insert Into Students
values (6,'Hùng', 23, 'Hóa Học', 3.4);

-- Câp nhat GPA
UPDATE Students
Set gpa = '3.6'
Where name = 'Bình';

-- Sap xep theo GPA giam dan
Select name, major from Students
Order By gpa DESC;

--Liet ke sinh vien duy nhat co chuyen nganh CNTT
SELECT name from Students
WHERE major = 'CNTT'
LIMIT 1;

-- LKe SV co GPA từ 3.0 đến 3.6
SELECT * from Students
Where gpa between 3.0 and 3.6;

--Lke SV có tên bắt đầu bằng chữ C
SELECT * from Students
where name LIKE ('C%');

--Hien thi 3 SV đầu tiên
SELECT * from Students
order by name ASC
LIMIT 3;

-- Hthi sv tu vi tri 2-4
SELECT *
FROM Students
ORDER BY name ASC
LIMIT 3 OFFSET 1;


