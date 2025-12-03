Create Table Products
(
    id       serial primary key,
    name     varchar(50),
    category varchar(50),
    price    decimal(10, 2),
    stock    int
);

-- THÊM SP mới
Insert Into Products
values (6, 'Điều hòa Panasonic', 'Home Appliances', '400', 10);

-- Câp nhat stock
UPDATE Products
Set stock = '7'
Where name = 'Laptop Dell';

-- Xóa SP
DELETE
FROM Products
Where stock = 0;

-- Sap xep theo gia tang dan
Select *
from Products
Order By price ASC;

--Liệt kê danh mục duy nhất của các sản phẩm (DISTINCT)
SELECT DISTINCT category
from Products;

-- Liệt kê sản phẩm có giá từ 100 đến 1000
SELECT *
from Products
Where price between 100 and 1000;

--Liệt kê các sản phẩm có tên chứa từ 'LG' hoặc 'Samsung' (sử dụng LIKE/ILIKE)
SELECT *
from Products
where name LIKE ('%LG%')
   or name LIKE ('%Samsung%');

--Hiển thị 2 sản phẩm đầu tiên theo giá giảm dần, hoặc lấy sản phẩm thứ 2 đến thứ 3 bằng LIMIT và OFFSET
SELECT *
from Products
order by price DESC
LIMIT 2 OFFSET 1;

-- Hthi sv tu vi tri 2-4
SELECT *
FROM Products
ORDER BY name ASC
LIMIT 3 OFFSET 1;


