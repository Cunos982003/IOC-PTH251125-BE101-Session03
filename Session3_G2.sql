Set search_path to product;

CREATE TABLE products (
                          id SERIAL PRIMARY KEY,
                          name VARCHAR(100) NOT NULL,
                          category VARCHAR(50),
                          price DECIMAL(15,2),
                          stock INT,
                          manufacturer VARCHAR(50)
);


INSERT INTO products (id, name, category, price, stock, manufacturer) VALUES
                                                                          (1, 'Laptop Dell XPS 13', 'Laptop', 25000000, 12, 'Dell'),
                                                                          (2, 'Chuột Logitech M90', 'Phụ kiện', 150000, 50, 'Logitech'),
                                                                          (3, 'Bàn phím cơ Razer', 'Phụ kiện', 2200000, 0, 'Razer'),
                                                                          (4, 'Macbook Air M2', 'Laptop', 32000000, 7, 'Apple'),
                                                                          (5, 'iPhone 14 Pro Max', 'Điện thoại', 35000000, 15, 'Apple'),
                                                                          (6, 'Laptop Dell XPS 13', 'Laptop', 25000000, 12, 'Dell'),
                                                                          (7, 'Tai nghe AirPods 3', 'Phụ kiện', 4500000, NULL, 'Apple');

--Chèn dữ liệu mới
INSERT INTO products values ('8', 'Chuột không dây Logitech M170','Phụ kiện', 300000,20, 'Logitech');

--Cap nhat du lieu
UPDATE products
SET price = price*1.1
WHERE manufacturer='Apple';

--Xóa các học bổng của sinh viên có GPA < 3.0
DELETE FROM products
WHERE stock = 0;


-- Lọc theo điều kiện
SELECT *
FROM products
WHERE stock IS NULL;

-- Loại bỏ trùng
SELECT DISTINCT manufacturer
FROM products;
-- Sắp xếp dữ liệu
SELECT *
FROM products
ORDER BY price desc ,name asc;

--Tìm kiếm (LIKE và ILIKE)
    SELECT * FROM products
    WHERE name ILIKE ('%laptop%');

--Giới hạn kết quả
Select * from products
order by name desc
LIMIT 2
    Offset 1;
