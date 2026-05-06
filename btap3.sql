CREATE DATABASE ss05_bt03;
USE ss05_bt03;
CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY,
    driver_name VARCHAR(100),
    status VARCHAR(20),
    trust_score INT,
    distance_km DECIMAL(5, 2)
);

INSERT INTO Drivers (driver_id, driver_name, status, trust_score, distance_km)
VALUES
(1, 'Nguyễn Văn A', 'AVAILABLE', 85, 1.2),
(2, 'Trần Thị B', 'BUSY', 90, 0.5),
(3, 'Lê Văn C', 'AVAILABLE', 75, 0.8),
(4, 'Phạm Văn D', 'AVAILABLE', 95, 1.5),
(5, 'Hoàng Văn E', 'AVAILABLE', 82, 1.5),
(6, 'Đỗ Thị F', 'AVAILABLE', 99, 0.3);

SELECT driver_name, status, trust_score, distance_km
FROM Drivers
WHERE status = 'AVAILABLE' AND trust_score >= 80
ORDER BY distance_km ASC, trust_score DESC;