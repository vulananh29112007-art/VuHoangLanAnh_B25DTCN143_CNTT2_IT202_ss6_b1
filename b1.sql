SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED' -- AND SUM(total_price) > 0
GROUP BY city
HAVING SUM(total_price) > 0

-- Nỗi đau: Hệ thống báo lỗi cú pháp đỏ rực, không thể chạy được truy vấn. 
-- Bạn Fresher không hiểu tại sao lại lỗi vì rõ ràng logic "lấy doanh thu lớn hơn 0" là hoàn toàn đúng.

-- vì sum thuộc ground by, mà ground by chạy sau where nên nó không hiểu sum(total_price) là gì

