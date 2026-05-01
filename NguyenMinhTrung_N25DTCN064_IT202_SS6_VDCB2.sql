-- 1. Phân tích kiến trúc: Việc cố tình nhét cột room_name vào câu lệnh SELECT trên lại vi phạm quy tắc toán học của phép gom nhóm (GROUP BY) là vì:
-- Việc gôm nhóm dựa trên id thì sẽ hợp nhất những mã khách sạn vào làm 1 nhóm và đối với 1 holtel_id thì có rất nhiều sản phẩm được lượt kê
-- Dùng để kiểm duyệt xem phòng nào có giá rẻ nhất. Và đối với cột đã gom nhóm là id và cả cột hàm tổng hợp để trả về giá trị duy nhất cho từng
-- Nhóm đứng bên cạnh một cột thường như room_name thì sẽ gây ra lỗi bởi vì đối với cột id là các nhóm còn cột name thì nó là các dòng đơn lẻ thì
-- Không thể kết hợp 2 thứ vào 1 bảng được chính vì thế khi có strick mode thì SQL sẽ hiển thị lỗi nó vi phạm nghiêm trọng quy tắc toán học của 
-- Phép gom

-- 2. Thực thi: Cung cấp câu truy vấn đúng để lấy ra được ID khách sạn và Giá phòng rẻ nhất (Chấp nhận hy sinh việc hiển thị tên phòng ở truy 
-- vấn này).
CREATE DATABASE hotel_price_management;
USE hotel_price_management;

CREATE TABLE hotels (
	id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE Rooms (
	id INT AUTO_INCREMENT PRIMARY KEY,
    room_name VARCHAR(7) NOT NULL,
    price_per_night DECIMAL(10,2),
    hotel_id INT NOT NULL,
    FOREIGN KEY (hotel_id) REFERENCES hotels (id)
);

SELECT hotel_id, MIN(price_per_night)
FROM Rooms
GROUP BY hotel_id;