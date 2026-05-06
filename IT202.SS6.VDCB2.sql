/*	Đang GROUP BY hotel_id nhưng lại SELECT room_name (không nằm trong GROUP BY và không có hàm tổng hợp).
	MySQL (Strict Mode - ONLY_FULL_GROUP_BY) không biết:
	Trong mỗi hotel_id có nhiều room_name → lấy cái nào?
	Cách sửa: Chỉ lấy dữ liệu hợp lệ theo GROUP BY	*/

SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;