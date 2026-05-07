CREATE DATABASE IF NOT EXISTS training_management;
USE training_management;

CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    payment_date DATE
);

INSERT INTO Payments(student_id, amount, payment_date)
VALUES
(1, 5000000, '2026-01-10'),
(1, 7000000, '2026-02-15'),
(2, 3000000, '2026-01-12'),
(2, 2000000, '2026-03-01'),
(3, 8000000, '2026-01-18'),
(3, 4000000, '2026-04-10'),
(4, 1500000, '2026-02-20');

SELECT SUM(vip_students.total_spent) AS total_vip_revenue
FROM (
    SELECT student_id,
           SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;

-- Derived Table là bảng tạm được tạo ra
-- từ subquery trong mệnh đề FROM.
-- MySQL bắt buộc phải đặt ALIAS cho Derived Table
-- để hệ thống có thể quản lý và tham chiếu dữ liệu.
-- Cú pháp đúng:
-- FROM (subquery) AS alias_name