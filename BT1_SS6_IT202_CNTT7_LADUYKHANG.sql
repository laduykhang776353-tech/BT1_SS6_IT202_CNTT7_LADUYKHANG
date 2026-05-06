SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED' AND SUM(total_price) > 0
GROUP BY city;

-- WHERE được chạy trước GROUP BY 
-- Nhưng SUM(total_price) là hàm tổng hợp -> chỉ có giá trị sau khi GROUP BY chạy xong
-- THời điểm where chạy Database chưa bik SUM(TOTAL_PRICE) LÀ BAO NHIÊU
-- Nên không thể evaluate 
-- => Lỗi cú pháp

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;