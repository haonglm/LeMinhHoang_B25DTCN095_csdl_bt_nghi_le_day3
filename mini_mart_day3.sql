CREATE DATABASE MINI_MART_day3;
USE MINI_MART_day3;

CREATE TABLE customers (
    id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    address VARCHAR(255),
    customer_type VARCHAR(20) CHECK (customer_type IN ('Normal', 'VIP'))
);

CREATE TABLE products (
    id INT PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) CHECK (price > 0),
    stock INT CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20) CHECK (status IN ('completed', 'cancelled')),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(10, 2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (id, full_name, phone, address, customer_type)
VALUES 
(1, 'Nguyen Van An', '0911000001', 'Ha Noi', 'VIP'),
(2, 'Le Thi Binh', '0911000002', 'TP HCM', 'VIP'),
(3, 'Tran Van Cuong', '0911000003', 'Da Nang', 'Normal'),
(4, 'Pham Minh Duc', '0911000004', 'Can Tho', 'Normal'),
(5, 'Hoang Anh Em', '0911000005', 'Hai Phong', 'Normal'),
(6, 'Vu Chi Fe', '0911000006', 'Hue', 'Normal'),
(7, 'Dang Thu Giang', '0911000007', 'Nha Trang', 'Normal');

INSERT INTO products (id, product_name, category, price, stock)
VALUES 
(1, 'Sua Tuoi', 'nuoc giai khat', 25000, 50),
(2, 'Banh Mi', 'Thuc Pham', 15000, 20),
(3, 'Nuoc Suoi', 'nuoc giai khat', 5000, 100),
(4, 'Xa Phong', 'Hoa My Pham', 45000, 30),
(5, 'Dau Goi', 'Hoa My Pham', 120000, 15),
(6, 'Kem Danh Rang', 'Hoa My Pham', 35000, 0),
(7, 'Ao Thun', 'Thoi Trang', 150000, 10),
(8, 'Quan Jean', 'Thoi Trang', 350000, 5),
(9, 'Khan Mat', 'Thoi Trang', 20000, 40),
(10, 'Giay San-dan', 'Thoi Trang', 200000, 8);

INSERT INTO orders (id, customer_id, order_date, status)
VALUES 
(1, 1, '2024-03-01', 'completed'),
(2, 2, '2024-03-02', 'completed'),
(3, 3, '2024-03-03', 'cancelled'),
(4, 4, '2024-03-04', 'completed'),
(5, 5, '2024-03-05', 'completed');

INSERT INTO order_details (id, order_id, product_id, quantity, total_price)
VALUES 
(1, 1, 1, 2, 500000),
(2, 1, 2, 3, 450000),
(3, 1, 4, 1, 450000),
(4, 2, 5, 1, 120000),
(5, 2, 7, 2, 300000),
(6, 3, 1, 1, 25000),
(7, 3, 3, 5, 250000),
(8, 4, 2, 2, 30000),
(9, 4, 9, 1, 200000),
(10, 4, 10, 1, 200000),
(11, 5, 4, 2, 90000),
(12, 5, 8, 1, 350000);

UPDATE products 
SET stock = stock - 5 
WHERE id = 1;

update customers
set address = 'Ha Noi'
where id = 3;

-- ngày 2
-- Lấy danh sách các sản phẩm thuộc danh mục 'Nước giải khát' có giá bán từ 10.000đ đến 50.000đ và vẫn còn hàng trong kho
select * 
from products 
where category = 'nuoc giai khat'
and price between 10000 and 50000 and stock > 0;

-- Tìm những khách hàng có họ là "Nguyễn" HOẶC địa chỉ ở "Hà Nội".
select *
from customers
where full_name like 'Nguyen%' or address = 'Ha Noi';

-- In ra danh sách tổng quan Đơn hàng gồm: Mã Đơn, Ngày Mua, Trạng thái và Tên Khách Hàng. Sắp xếp kết quả theo ngày mua mới nhất lên đầu.
SELECT orders.id AS 'Ma Don', orders.order_date AS 'Ngay Mua', orders.status AS 'Trang Thai', customers.full_name AS 'Ten Khach Hang'
FROM orders
JOIN customers ON orders.customer_id = customers.id
ORDER BY orders.order_date DESC;

-- Một khách hàng gọi lên tổng đài hỏi về chi tiết hóa đơn. Hãy in ra biên lai gồm: Tên khách hàng, Ngày mua, Tên sản phẩm, Số lượng mua, Đơn giá.
SELECT 
    customers.full_name AS 'Ten Khach Hang',
    orders.order_date AS 'Ngay Mua',
    products.product_name AS 'Ten San Pham',
    order_details.quantity AS 'So Luong',
    products.price AS 'Don Gia'
FROM order_details
JOIN orders ON order_details.order_id = orders.id
JOIN customers ON orders.customer_id = customers.id
JOIN products ON order_details.product_id = products.id;

-- Phòng Marketing cần danh sách những khách hàng chưa từng mua bất kỳ đơn hàng nào để gửi mã giảm giá kích cầu. Lấy ra thông tin của họ. 
SELECT 
    customers.id, 
    customers.full_name, 
    customers.phone, 
    customers.customer_type
FROM customers
LEFT JOIN orders ON customers.id = orders.customer_id
WHERE orders.id IS NULL;

-- ngày 3
-- Tính tổng số tiền thu được từ siêu thị (Chỉ tính các đơn có trạng thái 'completed').
select sum(total_price) as 'tổng doanh thu'
from order_details
join orders on order_details.order_id = orders.id
where status = 'completed';

-- Thống kê xem mỗi danh mục sản phẩm đang có bao nhiêu mặt hàng và giá trung bình của danh mục đó. (Hiển thị: Tên Danh Mục, Số lượng SP, Giá trung bình).
select category as 'tên danh mục', count(id) as 'số lượng sản phẩm', avg(price)
from products
group by category;

-- Tìm những Khách hàng đã chi tổng cộng trên 500.000đ (Chỉ tính đơn có trạng thái 'completed'). In ra Tên khách và Tổng tiền đã chi.
select customers.full_name as 'tên khách hàng', sum(order_details.total_price) as 'tổng tiền'
from customers
join orders on customers.id = orders.customer_id
join order_details on orders.id = order_details.order_id
where orders.status = 'completed'
group by customers.id, customers.full_name
having sum(order_details.total_price) > 500000;

-- Tìm những sản phẩm có giá bán cao hơn mức giá bán trung bình của toàn bộ siêu thị.
select product_name, category, price
from products
where price > (select avg(price) from products);