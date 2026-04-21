CREATE DATABASE lession_3;
USE lession_3;
CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100),
    email VARCHAR(100),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY,
    hotel_name VARCHAR(150),
    city VARCHAR(100)
);
CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    hotel_id INT,
    status VARCHAR(20),
    total_price DECIMAL(12,0),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (hotel_id) REFERENCES Hotels(hotel_id)
);
INSERT INTO Users (user_id, user_name, email) VALUES
(1,'Nguyễn A','a@gmail.com'),
(2,'Trần B','b@gmail.com'),
(3,'Lê C','c@gmail.com'),
(4,'Phạm D','d@gmail.com');
INSERT INTO Hotels (hotel_id, hotel_name, city) VALUES
(1,'Sea View Hotel','Đà Nẵng'),
(2,'Sunrise Resort','Nha Trang'),
(3,'Royal Hotel','Hà Nội'),
(4,'Beach Hotel','Huế');
INSERT INTO Bookings (user_id, hotel_id, status, total_price) VALUES
(1,1,'CANCELLED',3000000),
(1,1,'CANCELLED',3200000),
(1,1,'CANCELLED',3300000),
(1,1,'COMPLETED',4200000),
(1,1,'FAILED',2000000),
(1,1,'FAILED',2100000),
(1,1,'COMPLETED',4300000),
(2,3,'CANCELLED',3000000),
(2,3,'CANCELLED',3100000),
(2,3,'COMPLETED',4000000),
(2,3,'COMPLETED',4100000),
(2,3,'COMPLETED',4200000),
(2,3,'FAILED',2000000),
(2,3,'FAILED',2100000),
(2,3,'FAILED',2200000),
(2,3,'COMPLETED',4300000),
(2,3,'COMPLETED',4400000),
(3,4,'CANCELLED',3000000),
(3,4,'CANCELLED',3100000),
(3,4,'CANCELLED',3200000),
(3,4,'COMPLETED',4000000),
(3,4,'FAILED',2000000),
(4,2,'COMPLETED',4000000),
(4,2,'COMPLETED',4100000),
(4,2,'COMPLETED',4200000),
(4,2,'FAILED',2000000),
(4,2,'FAILED',2100000);
/*
Mỗi user_id sẽ được gom nhóm bằng GROUP BY
Trong mỗi nhóm:
COUNT(*) → đếm tổng số đơn
Cần thêm cách để đếm chỉ các đơn CANCELLED
*/
SELECT user_id,
COUNT(id) total_number_of_reservations,
SUM(CASE WHEN total = 'CANCELLED' THEN 1 ELSE 0 END) AS canceled_place
FROM reservation
GROUP BY user_id
HAVING COUNT(id) >= 10
AND SUM(CASE WHEN total = 'CANCELLED' THEN 1 ELSE 0 END) > 5;