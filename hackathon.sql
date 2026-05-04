CREATE DATABASE test2;
USE test2;
-- PHẦN 1: Tạo CSDL và các bảng (15 điểm)
CREATE TABLE FuelTypes (
    fuel_type_id VARCHAR(5) PRIMARY KEY NOT NULL,
    fuel_name VARCHAR(100) NOT NULL,
    supplier VARCHAR(100) NOT NULL,
    current_stock DECIMAL(10 , 2 ) NOT NULL,
    price_per_liter DECIMAL(10 , 2 ) NOT NULL,
    status VARCHAR(20) NOT NULL
);
CREATE TABLE Pumps (
    pump_id VARCHAR(5) PRIMARY KEY NOT NULL,
    pump_location VARCHAR(100) NOT NULL,
    last_maintenance DATE,
    pump_type VARCHAR(50) NOT NULL,
    fuel_type_id VARCHAR(5) NOT NULL,
    FOREIGN KEY (fuel_type_id)
        REFERENCES FuelTypes (fuel_type_id)
);
CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    customer_name VARCHAR(100),
    transaction_date DATETIME NOT NULL,
    liters_sold DECIMAL(10 , 2 ) NOT NULL,
    total_amount DECIMAL(12 , 2 ),
    pump_id VARCHAR(5) not null,
    foreign key (pump_id) references Pumps(pump_id)
);
-- Yêu cầu bổ sung :
ALTER TABLE fueltypes 
ADD CONSTRAINT price_per_liter CHECK (price_per_liter > 0);
ALTER TABLE fueltypes
MODIFY COLUMN STATUS VARCHAR(20) DEFAULT 'Available';
ALTER TABLE staff
ADD COLUMN rating INT NOT NULL;
-- PHẦN 2: Chèn dữ liệu và Thao tác (10 điểm) 
insert into FuelTypes value 
('F01', 'Xăng A95', 'Petrolimex', 5000.00, 24000.00, 'Available'), 
('F02', 'Xăng E5', 'PV Oil', 3000.00, 22500.00, 'Available'), 
('F03', 'Dầu Diesel', 'Petrolimex', 2000.00, 21000.00, 'Available'), 
('F04', 'Xăng A97', 'SGS', 500.00, 28000.00, 'Out of stock'), 
('F05', 'Dầu Hỏa', 'PV Oil', 1000.00, 19000.00, 'Maintenance');
insert into Pumps value 
('P01', 'Khu A1', '2025-01-10', 'Digital','F01'), 
('P02', 'Khu A2', '2025-01-12', 'Digital','F02'), 
('P03', 'Khu B1', '2025-02-15', 'High-Speed','F03'), 
('P04', 'Khu B2', '2025-03-01', 'Analog','F01'), 
('P05', 'Khu C1', '2025-03-10', 'Digital','F02');
insert into Transactions value 
(1, 'Nguyễn Văn An', '2025-11-10 08:30:00', 10.50, 252000.00,'P01'),
(2, 'Trần Thị Bình', '2025-11-12 14:00:00', 50.00, 1050000.00,'P03'), 
(3, 'Lê Minh Tâm', '2025-11-15 19:30:00', 5.00, 112500.00,'P05'), 
(4, 'Nguyễn Thu Hà', '2025-12-01 07:45:00', 20.00, 480000.00,'P01'),
(5, 'Phạm Bảo Nam', '2025-12-05 10:20:00', 15.00, 337500.00,'P02'), 
(6, 'Nguyễn Văn An', '2025-12-10 16:15:00', 40.00, 840000.00,'P03');
INSERT into Staff value 
('S01', 'Nguyễn Hùng Dũng', 'Morning', '0912345678', 8000000.00), 
('S02', 'Trần Hoài Nam', 'Afternoon', '0987654321', 8500000.00), 
('S03', 'Lê Thu Thủy', 'Night', '0978123456', 9500000.00), 
('S04', 'Phạm Minh Tú', 'Morning', '0909876543', 8000000.00), 
('S05', 'Hoàng Bảo Long', 'Afternoon', '0911222333', 8500000.00);
-- PHẦN 3: Truy vấn dữ liệu (55 điểm)
-- Cơ bản (25 điểm):
UPDATE staff 
SET 
    shift_type = 'Night'
WHERE
    staff_id = 'S02';
SET sql_safe_updates = 0;
UPDATE fueltypes 
SET 
    price_per_liter = price_per_liter * 0.98
WHERE
    supplier = 'Petrolimex';
DELETE FROM transactions 
WHERE
    liters_sold < 10;
UPDATE fueltypes 
SET 
    status = 'Out of stock'
WHERE
    current_stock < 1000;
UPDATE transactions 
SET 
    customer_name = 'Khách vãng lai'
WHERE
    customer_name IS NULL
        AND MONTH(transaction_date) = 11;
SELECT 
    fuel_type_id,fuel_name,supplier,current_stock,price_per_liter,status
FROM
    fueltypes
WHERE
    price_per_liter BETWEEN 20000 AND 25000;
SELECT 
    full_name, phone
FROM
    staff
WHERE
    full_name LIKE 'Nguyễn%';
SELECT 
    fuel_name, supplier
FROM
    fueltypes
ORDER BY current_stock DESC;
SELECT 
    staff_id, full_name, shift_type,phone, base_salary
FROM
    staff
ORDER BY base_salary DESC
LIMIT 3;
SELECT 
	transaction_id,customer_name,transaction_date,liters_sold,total_amount,pump_id
FROM
    Transactions
WHERE
    MONTH(transaction_date) = 11;
SELECT 
    transaction_id,customer_name,transaction_date,liters_sold,total_amount,pump_id
FROM
    transactions
WHERE
    customer_name LIKE 'Xăng%'
        OR customer_name LIKE '%Diesel';
SELECT 
    transaction_id,customer_name,transaction_date,liters_sold,total_amount,pump_id
FROM
    Transactions
WHERE
    liters_sold BETWEEN 15 AND 45;
SELECT 
    staff_id,full_name,shift_type, phone,base_salary
FROM
    staff
ORDER BY full_name ASC;

-- Nâng cao (30 điểm):
SELECT t.transaction_id, t.customer_name, f.fuel_name, t.total_amount
FROM transactions t
JOIN pumps p ON t.pump_id = p.pump_id
JOIN fueltypes f ON p.fuel_type_id = f.fuel_type_id
WHERE p.pump_type = 'Digital';

SELECT supplier, COUNT(fuel_type_id) AS total_fuel_types
FROM fueltypes
GROUP BY supplier;

SELECT p.pump_id, f.status, f.fuel_name,sum(current_stock) as total_stock
FROM pumps p
LEFT JOIN fueltypes f ON p.fuel_type_id = f.fuel_type_id
group by p.pump_id,f.fuel_name;

SELECT fuel_type_id,fuel_name,supplier,current_stock,price_per_liter,status
FROM fueltypes
WHERE fuel_type_id NOT IN (
    SELECT DISTINCT p.fuel_type_id 
    FROM transactions t 
    JOIN pumps p ON t.pump_id = p.pump_id
);