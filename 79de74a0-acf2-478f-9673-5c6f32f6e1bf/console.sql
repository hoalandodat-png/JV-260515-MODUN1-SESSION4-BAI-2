CREATE SCHEMA qlsanpham;

CREATE TABLE qlsanpham.products(
                                   id SERIAL PRIMARY KEY,
                                   name VARCHAR(50),
                                   category VARCHAR(50),
                                   price DECIMAL(10,2),
                                   stock INT
);

INSERT INTO qlsanpham.products(id, name, category, price, stock)
VALUES ('1','Laptop Dell','Electronics','1500.00','5'),
       ('2','Chuột Logitech','Electronics','25.50','50'),
       ('3','Bàn phím Razer','Electronics','120.00','20'),
       ('4','Tủ lạnh LG','Home Appliances','800.00','3'),
       ('5','Máy giặt Samsung','Home Appliances','600.00','2');

-- Thêm sản phẩm mới: 'Điều hòa Panasonic', category 'Home Appliances', giá 400.00, stock 10
INSERT INTO qlsanpham.products(id, name, category, price, stock)
VALUES ('6','Điều hòa Panasonic','Home Appliances','400.00','10');

-- Cập nhật stock của 'Laptop Dell' thành 7
UPDATE qlsanpham.products
SET stock = '7'
WHERE name = 'Laptop Dell';

-- Xóa các sản phẩm có stock bằng 0 (nếu có)
DELETE FROM qlsanpham.products
WHERE stock = '0';

-- Liệt kê tất cả sản phẩm theo giá tăng dần
SELECT *
FROM qlsanpham.products
ORDER BY qlsanpham.products.price ASC;

-- Liệt kê danh mục duy nhất của các sản phẩm (DISTINCT)
SELECT DISTINCT qlsanpham.products.category
FROM qlsanpham.products;

-- Liệt kê sản phẩm có giá từ 100 đến 1000
SELECT *
FROM qlsanpham.products
WHERE qlsanpham.products.price BETWEEN '100.00' AND '1000.00';

-- Liệt kê các sản phẩm có tên chứa từ 'LG' hoặc 'Samsung' (sử dụng LIKE/ILIKE)
SELECT *
FROM qlsanpham.products
WHERE qlsanpham.products.name LIKE '%LG%'
   OR qlsanpham.products.name LIKE '%Samsung%';

-- Hiển thị 2 sản phẩm đầu tiên theo giá giảm dần, hoặc lấy sản phẩm thứ 2 đến thứ 3 bằng LIMIT và OFFSET
SELECT *
FROM qlsanpham.products
ORDER BY qlsanpham.products.price DESC
LIMIT 2;

SELECT *
FROM qlsanpham.products
ORDER BY qlsanpham.products.price DESC
LIMIT 2 OFFSET 1;