DROP DATABASE IF EXISTS db_bai3;
CREATE DATABASE db_bai3;
USE db_bai3;

CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY AUTO_INCREMENT,
    driver_name VARCHAR(255),
    status VARCHAR(20),
    trust_score INT,
    distance_km DECIMAL(5,2)
);

INSERT INTO Drivers (driver_name, status, trust_score, distance_km) VALUES 
('Nguyễn Văn A', 'AVAILABLE', 85, 1.50),
('Trần Thị B', 'AVAILABLE', 90, 1.50),
('Lê Văn C', 'AVAILABLE', 75, 0.50),
('Phạm Văn D', 'BUSY', 95, 0.80),
('Hoàng Văn E', 'AVAILABLE', 82, 2.00);

-- PHÂN TÍCH THIẾT KẾ I/O & LUỒNG:
-- 1. Kiểm tra đầu vào: Ở tầng Backend, cần dùng logic (if/else) để kiểm tra min_trust_score.
--    Nếu min_trust_score < 0, hệ thống phải chặn lại và báo lỗi ngay, không gửi truy vấn xuống Database.
-- 2. Sắp xếp đa tầng: Ưu tiên distance_km ASC để lấy tài xế gần nhất.
--    Nếu khoảng cách bằng nhau, ưu tiên trust_score DESC để chọn người có uy tín cao hơn.

SELECT * FROM Drivers
WHERE status = 'AVAILABLE' 
  AND trust_score >= 80 
ORDER BY distance_km ASC, trust_score DESC;