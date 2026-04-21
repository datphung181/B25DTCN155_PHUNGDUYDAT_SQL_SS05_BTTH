CREATE DATABASE Order_Management;
USE Order_Management;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    total_amount INT,
    status VARCHAR(20),
    note VARCHAR(255),
    user_id INT
);


INSERT INTO Orders (total_amount, status, note, user_id)
VALUES
(2500000, 'COMPLETED', 'đơn gấp giao nhanh', 1),
(3000000, 'PENDING', 'không gấp', 2),
(4500000, 'COMPLETED', 'gấp xử lý ngay', 3),
(5000000, 'COMPLETED', 'bình thường', NULL),
(10000000, 'COMPLETED', 'gấp cực kỳ', NULL),   												-- phải bị loại (quá 5tr)
(3500000, 'CANCELLED', 'gấp', 4),             											    -- phải bị loại (cancelled)
(2200000, 'COMPLETED', 'đơn thường', NULL),
(4800000, 'PENDING', 'gấp giao ngay', 5),
(2100000, 'CANCELLED', 'ok', 6),                                                            -- phải bị loại (cancelled)
(3900000, 'COMPLETED', 'gấp nhẹ', 7),
(4100000, 'COMPLETED', 'không gấp', 8);


SELECT order_id, total_amount, status, note, user_id
FROM Orders
WHERE total_amount >= 2000000
  AND total_amount <= 5000000
  AND status != 'CANCELLED'
ORDER BY total_amount DESC;