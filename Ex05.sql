/*
khi dùng hàm AVG(), MySQL bắt buộc phải gom tất cả các dòng lại thành một nhóm duy nhất. Điều này làm "biến mất" thông tin chi tiết của từng khóa học (như tên, giá riêng).
Khi đặt truy vấn tính trung bình vào trong SELECT, MySQL sẽ thực hiện truy vấn đó độc lập.
*/

CREATE DATABASE SS07;
USE SS07;

CREATE TABLE Courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255),
    price DECIMAL(15, 2)
);

INSERT INTO Courses (title, price) VALUES 
('Java Web', 800000),
('Python Pro', 600000),
('HTML CSS', 400000);

SELECT 
    title, 
    price,
    price - (SELECT AVG(price) FROM Courses) AS Price_Difference
FROM Courses;