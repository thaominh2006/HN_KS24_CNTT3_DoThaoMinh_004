DROP DATABASE IF EXISTS hn_ks24_cntt3_dothaominh_04;
CREATE DATABASE hn_ks24_cntt3_dothaominh_04;
USE hn_ks24_cntt3_dothaominh_04;

CREATE TABLE Users (
    user_id VARCHAR(5) PRIMARY KEY,
    user_name VARCHAR(100) NOT NULL,
    user_email VARCHAR(100) NOT NULL,
    user_phone VARCHAR(15) NOT NULL
);

CREATE TABLE Product (
    product_id VARCHAR(5) PRIMARY KEY,
    product_name VARCHAR(150) NOT NULL,
    product_price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL
);

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(5) NOT NULL,
    order_date DATE NOT NULL,
    total_price DECIMAL(10,2) NOT NULL,
    order_status VARCHAR(20) NOT NULL
);

CREATE TABLE Order_Detail (
    order_detail_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id VARCHAR(5) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL
);
INSERT INTO Users VALUES
('U001', 'Nguyễn Văn An', 'an.nguyen@gmail.com', '0912345678'),
('U002', 'Trần Thị Bích', 'bich.tran@gmail.com', '0923456789'),
('U003', 'Lê Hoàng Minh', 'minh.le@gmail.com', '0934567890'),
('U004', 'Phạm Thu Hà', 'ha.pham@gmail.com', '0945678901'),
('U005', 'Võ Quốc Huy', 'huy.vo@gmail.com', '0956789012');

INSERT INTO Product VALUES
('P001', 'Áo thun nam', 199000, 50),
('P002', 'Quần jean nữ', 399000, 40),
('P003', 'Giày sneaker', 899000, 30),
('P004', 'Túi xách thời trang', 599000, 20),
('P005', 'Đồng hồ đeo tay', 1299000, 15);

INSERT INTO Orders (user_id, order_date, total_price, order_status) VALUES
('U001', '2025-03-01', 1098000, 'Completed'),
('U002', '2025-03-02', 399000, 'Completed'),
('U003', '2025-03-03', 1798000, 'Processing'),
('U001', '2025-03-04', 599000, 'Cancelled'),
('U004', '2025-03-05', 1299000, 'Pending');

INSERT INTO Order_Detail (order_id, product_id, quantity, unit_price) VALUES
(1, 'P001', 2, 199000),
(2, 'P003', 1, 899000),
(3, 'P002', 1, 399000),
(4, 'P005', 1, 1299000),
(5, 'P004', 1, 599000);

-- Cập nhật thông tin người dùng. Hãy viết câu lệnh cập nhật số điện thoại của người dùng có user_id = 'U003' thành "096532628".
UPDATE Users
SET user_phone = '096532628'
WHERE user_id = 'U003';

-- Do khách hàng đã huỷ đơn hàng có  order_id = 3 bị huỷ, Hãy viết câu lệnh cập nhật order_status thành "Cancelled".
UPDATE Orders
SET order_status = 'Cancelled'
WHERE order_id = 3;

-- Viết câu lệnh xóa tất cả các bản ghi trong bảng Order có order_status là "Cancelled" và order_date trước ngày "2025-03-04".
DELETE FROM Orders
WHERE order_status = 'Cancelled'
AND order_date < '2025-03-04';

-- Phan II

-- Liệt kê danh sách các đơn hàng gồm các cột: order_id, order_date, order_status có trạng thái là 'Completed' và ngày đặt hàng sau ngày “2025-03-01”.
SELECT order_id, order_date, order_status
FROM Orders
WHERE order_status = 'Completed'
AND order_date > '2025-03-01';

-- Lấy thông tin user_name, user_phone, user_email, của những người dùng có số điện thoại bắt đầu bằng “09”.
SELECT user_name, user_phone, user_email
FROM Users
WHERE user_phone LIKE '09%';

--  Hiển thị danh sách tất cả các đơn hàng gồm: order_id, user_id, order_date. Kết quả sắp xếp theo (order_date) giảm dần.
SELECT order_id, user_id, order_date
FROM Orders
ORDER BY order_date DESC;

--  Lấy 3 bản ghi đầu tiên trong bảng Order có order_status là 'Completed'.
SELECT order_id, user_id, order_date, total_price, order_status
FROM Orders
WHERE order_status = 'Completed'
LIMIT 3;

--   Hiển thị thông tin gồm mã người dùng (user_id) và tên người dùng (user_name) từ bảng User, bỏ qua 2 bản ghi đầu tiên và lấy 3 bản ghi tiếp theo (sử dụng LIMIT và OFFSET).
SELECT user_id, user_name
FROM Users
LIMIT 3 OFFSET 2;

-- Phan III
-- Hiển thị danh sách đơn hàng gồm: order_id, user_name (từ bảng User), order_date và total_price. Chỉ lấy những đơn hàng có order_status = 'Completed'.
SELECT o.order_id, u.user_name, o.order_date, o.total_price
FROM Orders o
JOIN Users u ON o.user_id = u.user_id
WHERE o.order_status = 'Completed';

--   Lấy thông tin các đơn hàng gồm: (order_id, order_date, total_price) có total_price lớn hơn giá trị trung bình của tất cả các đơn hàng trong bảng Order.
SELECT order_id, order_date, total_price
FROM Orders
WHERE total_price > (SELECT AVG(total_price) FROM Orders);
