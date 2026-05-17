/*
1. đề xuất kiến trúc lập chỉ mục 
giải pháp 1: tạo 2 single index độc lập: idx_drug_name trên cột drug_name và idx_expiry_date trên cột expiry_date.
giải pháp 2: tạo 1 composite index (chỉ mục tổ hợp) idx_drug_name_expiry trên cả 2 cột (drug_name, expiry_date).
2. so sánh &lựa chọn
giải pháp 1:
tốc độ đọc: trung bình. hệ thống chỉ chọn được 1 index tốt nhất hoặc phải mất công trộn index (index merge), vẫn tốn tài nguyên lọc tiếp cột còn lại.
tốc độ ghi : chậm hơn do phải cập nhật đồng thời cả 2 cây chỉ mục độc lập khi dữ liệu thay đổi.
giải pháp 2 :
tốc độ đọc : rất nhanh. hệ thống quét trực tiếp và chính xác trên cấu trúc phân cấp của cả 2 điều kiện cùng lúc.
tốc độ ghi : nhanh hơn giải pháp 1 vì chỉ cần duy trì và cập nhật cấu trúc của 1 cây chỉ mục duy nhất.
chốt giải pháp tối ưu: lựa chọn giải pháp 2 (composite index) vì tối ưu hóa tuyệt đối tốc độ truy xuất cho câu lệnh tìm kiếm đồng thời và giảm bớt chi phí ghi dữ liệu.
*/

create index idx_drug_name_expiry on pharmacy_inventory(drug_name, expiry_date);

explain select * from pharmacy_inventory 
where drug_name = 'paracetamol' and expiry_date <= '2026-12-31';

explain select * from pharmacy_inventory 
where drug_name like 'paracetamol%';