CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price BIGINT,
    stock INT,
    manufacturer VARCHAR(50)
);

INSERT INTO products (name, category, price, stock, manufacturer) VALUES
('Laptop Dell XPS 13', 'Laptop', 25000000, 12, 'Dell'),
('Chuột Logitech M90', 'Phụ kiện', 150000, 50, 'Logitech'),
('Bàn phím cơ Razer', 'Phụ kiện', 2200000, 0, 'Razer'),
('Macbook Air M2', 'Laptop', 32000000, 7, 'Apple'),
('iPhone 14 Pro Max', 'Điện thoại', 35000000, 15, 'Apple'),
('Laptop Dell XPS 13', 'Laptop', 25000000, 12, 'Dell'),
('Tai nghe AirPods 3', 'Phụ kiện', 4500000, NULL, 'Apple');

select * from products

--Thêm sản phẩm “Chuột không dây Logitech M170”, loại Phụ kiện, giá 300000, tồn kho 20, hãng Logitech

insert into products (name, category, price, stock, manufacturer) Values
('Chuột không dây Logitech M170','Phụ kiện',300000,20,'Logitech');

--tăng giá tất cả sản phẩm của apple lên 10%

update product
set price = price * 1.1
where manufacturer= 'Apple'

--xóa sản phẩm có stock = 0

delete from products where stock=0;

--hiển thị sản phẩm có price BETWEEN 1000000 AND 30000000
select * from products 
where price between 1000000 and 30000000

--hiển thị sản phẩm có stock is null
select* from products
where stock is null

--liệt kê danh sách hãng sản xuất duy nhất
select distinct manufacturer from products 


--Hiển thị toàn bộ sản phẩm, sắp xếp giảm dần theo giá, sau đó tăng dần theo tên
select * from products
order by price desc , name asc


--Tìm sản phẩm có tên chứa từ “laptop” (không phân biệt hoa thường)
select * from products
where name ilike '%laptop%'
--Chỉ hiển thị 2 sản phẩm đầu tiên sau khi sắp xếp

select * from products
order by name asc
limit 2


