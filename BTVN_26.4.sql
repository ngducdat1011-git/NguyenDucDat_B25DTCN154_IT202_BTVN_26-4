CREATE DATABASE mini_mart;
USE mini_mart;

CREATE TABLE Customers(
	customer_id VARCHAR(15) PRIMARY KEY NOT NULL,
	full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(11) NOT NULL UNIQUE,
    address VARCHAR(100) NOT NULL,
	customer_type ENUM('Normal','VIP')
);

CREATE TABLE Products(
	product_id VARCHAR(15) PRIMARY KEY NOT NULL,
	product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
	price DECIMAL(15,2),
    stock INT NOT NULL
);

CREATE TABLE Orders(
	order_id INT PRIMARY KEY NOT NULL,
    customer_id VARCHAR(15),
	order_date DATE NOT NULL,
	status ENUM ('Completed','Cancelled') NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_details(
	id INT PRIMARY KEY NOT NULL,
    order_id INT,
    product_id VARCHAR(15),
    quantity INT NOT NULL,
    total_price DECIMAL(15,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Customers
VALUES
	('C001', 'Nguyen Quy Dung', '0911111111', 'Ha Noi', 'VIP'),
    ('C002', 'Le Quang Anh', '0922222222', 'Hue', 'VIP'),
    ('C003', 'Tran Van Anh', '0933333333', 'Ha Noi', 'Normal'),
    ('C004', 'Ngo Dinh Duy', '0944444444', 'Ha Noi', 'Normal'),
    ('C005', 'Nguyen Viet Dung', '0955555555', 'Thanh Hoa', 'VIP'),
    ('C006', 'Ha Thi Huyen', '0966666666', 'Nghe An', 'Normal'), -- CHUA MUA
    ('C007', 'Nguyen Minh Duc', '0977777777', 'Hai Phong', 'Normal'); -- CHUA MUA
    
INSERT INTO Products
VALUES
	('P001', 'Coca Cola', 'Drink', 10000, 20),
    ('P002', 'Pepsi Zero', 'Drink', 15000, 30),
    ('P003', 'Bánh OREO', 'Food', 22000, 10),
    ('P004', 'Trà sữa', 'Drink', 20000, 25),
    ('P005', 'Khăn ướt', 'Household', 40000, 50),
    ('P006', 'Nước rửa chén Sunlight', 'Household', 30000, 40),
    ('P007', 'Sữa Vinamilk', 'Drink', 12000, 0),
    ('P008', 'Mì tôm Hảo Hảo', 'Food', 3500, 100),
    ('P009', 'Táo Mỹ', 'Food', 79000, 80),
    ('P010', 'Bột giặt Omo', 'Household', 120000, 25);
    
INSERT INTO Orders
VALUES
	(1, 'C001', '2025-04-01', 'completed'),
	(2, 'C002', '2025-04-02', 'completed'),
	(3, 'C003', '2025-04-03', 'cancelled'), -- đơn bị hủy
	(4, 'C004', '2025-04-04', 'cancelled'), -- đơn bị hủy
	(5, 'C005', '2025-04-05', 'completed');
    
INSERT INTO Order_details
VALUES
	(1, 1, 'P001', 2, 20000), 
	(2, 1, 'P003', 1, 22000),   
	(3, 1, 'P005', 1, 40000),
	(4, 2, 'P002', 1, 15000),  
	(6, 3, 'P007', 2, 24000),
	(7, 3, 'P008', 5, 17500),  
	(8, 4, 'P001', 3, 30000),  
	(9, 4, 'P006', 1, 30000),   
	(10, 4, 'P009', 2, 158000), 
	(11, 5, 'P003', 2, 44000), 
	(12, 5, 'P010', 1, 120000); 
    
UPDATE Products
SET stock = stock - 5 
WHERE product_id = 'P001';

SELECT * FROM Products;

-- Lấy danh sách các sản phẩm thuộc danh mục 'Nước giải khát' có giá bán từ 10.000đ đến 50.000đ và vẫn còn hàng trong kho.
SELECT * FROM Products
WHERE category = 'Drink'
	AND price BETWEEN 10000 AND 50000
	AND stock > 0;
-- Tìm những khách hàng có họ là "Nguyễn" HOẶC địa chỉ ở "Hà Nội".
SELECT * FROM Customers
WHERE full_name LIKE 'Nguyen%' OR address = 'Ha Noi';
-- In ra danh sách tổng quan Đơn hàng gồm: Mã Đơn, Ngày Mua, Trạng thái và Tên Khách Hàng. Sắp xếp kết quả theo ngày mua mới nhất lên đầu.
SELECT o.order_id, o.order_date, o.status, c.full_name 
FROM Orders o
JOIN Customers c
ON o.customer_id = c.customer_id
ORDER BY o.order_date DESC;
-- Phòng Marketing cần danh sách những khách hàng chưa từng mua bất kỳ đơn hàng nào để gửi mã giảm giá kích cầu. Lấy ra thông tin của họ
SELECT * FROM Customers c
LEFT JOIN Orders o 
ON c.customer_id = o.customer_id
WHERE o.customer_id IS NULL;