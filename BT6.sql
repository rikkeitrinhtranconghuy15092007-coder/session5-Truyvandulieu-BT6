SELECT 
    order_id,
    user_id,
    total_amount,
    status,
    note,
    -- Yêu cầu 4: Tạo cột ảo Alert_Level bằng CASE WHEN
    CASE 
        WHEN total_amount > 4000000 THEN 'Nguy hiểm'
        ELSE 'Bình thường'
    END AS Alert_Level
FROM Orders
WHERE 
    -- Yêu cầu 1: Khoảng giá trị (Sử dụng BETWEEN để code sạch)
    total_amount BETWEEN 2000000 AND 5000000
    
    -- Yêu cầu 2: Loại bỏ đơn hủy
    AND status <> 'CANCELLED'
    
    -- Yêu cầu 3: Bộ lọc kép (Dùng ngoặc đơn để khóa bẫy logic)
    AND (
        note LIKE '%gấp%' 
        OR user_id IS NULL
    )

-- Yêu cầu 5: Sắp xếp đơn đắt tiền nhất lên đầu
ORDER BY total_amount DESC

-- Yêu cầu 5: Phân trang (Trang 3, mỗi trang 20 dòng)
LIMIT 20 OFFSET 40;