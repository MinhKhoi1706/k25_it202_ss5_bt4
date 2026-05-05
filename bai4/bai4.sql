-- Giải pháp 1: Dùng OR
SELECT *
FROM Orders
WHERE reason = 'KHACH_HUY'
   OR reason = 'QUAN_DONG_CUA'
   OR reason = 'KHONG_CO_TAI_XE'
   OR reason = 'BOM_HANG';
   
--  Giải pháp 2: Dùng IN
SELECT *
FROM Orders
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

-- SO SÁNH OR vs IN
-- Code sạch: OR dài và lặp lại nhiều điều kiện, IN ngắn gọn và dễ đọc hơn
-- Mở rộng: OR khó thêm nhiều giá trị, IN chỉ cần thêm vào danh sách là xong
-- Hiệu năng: OR có thể kém hơn khi nhiều điều kiện, IN được SQL Engine tối ưu tốt hơn
-- Kết luận: Nên dùng IN để code rõ ràng, dễ bảo trì và mở rộng

-- Nếu hệ thống mạng chập chờn gửi xuống một mảng rỗng 
-- dùng logic code Backend chặn như sau
/*
IF list_reason IS EMPTY
    không gọi SQL
    return danh sách rỗng
ELSE
    gọi SQL với IN (...)
/*