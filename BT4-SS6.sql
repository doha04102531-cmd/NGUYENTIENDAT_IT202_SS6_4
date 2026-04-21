-- Cách 2 giúp giảm tải cho máy chủ bằng cách thu hẹp tập dữ liệu đầu vào càng nhỏ càng tốt trước khi thực hiện các phép toán phức tạp



SELECT hotel_id
FROM bookings
WHERE status = 'COMPLETED' 
GROUP BY hotel_id
HAVING	 COUNT(id) >= 50                         
		AND AVG(total_price) > 3000000;     