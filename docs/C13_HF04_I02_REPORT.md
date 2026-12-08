# C13_HF04_I02 – Báo cáo thay đổi

Ngày: 07/12/2026
Nền: C13_HF04_I01.zip
Phạm vi: sửa lỗi source có thể xử lý tĩnh; chưa nghiệm thu runtime.

## Đã chỉnh trong source
- Căn giữa TextureRect hình ác mộng theo tâm viewport, thay vị trí âm đang đặt lệch khỏi vùng hiển thị.
- Sau khi Hiếu tỉnh dậy, phát tiếng thở hổn hển rõ hơn và chờ 1,15 giây trước khi bắt đầu chuông điện thoại.
- Bổ sung phím F cho trạng thái bật/tắt bật lửa khi đang cầm bật lửa; khi đang cầm thuốc, kiểm tra trạng thái bật lửa trước khi tiêu hao một điếu.
- Giữ nguyên model GLB điếu thuốc, model bật lửa và hai âm thanh kinh dị đã được tích hợp trong I01.

## Chưa thể xác nhận
- Chưa chạy Godot 4.7.2; chưa xác nhận parser, import GLB, vị trí hình ma, âm lượng thực tế, camera thấy mặt Hiếu hoặc tương tác trong gameplay.
- Tính năng F mới là logic trạng thái/tiêu hao; chưa có animation bàn tay, ngọn lửa 3D và hiệu ứng cháy đầu thuốc.
- Chưa có âm thanh bật lửa chuyên dụng trong gói; không tự tạo hoặc giả làm đã có.
- Tiếng bàn phím và chuông điện thoại vẫn cần kiểm tra trực tiếp trong runtime; đường dẫn audio tồn tại trong ZIP.
- Một số nội thất procedural/hình khối vẫn còn; chưa thay model vì cần chọn đúng asset và kiểm tra tỷ lệ trong Godot.

## Kiểm thử tĩnh
- ZIP nguồn giải nén được.
- Kiểm tra đường dẫn resource và cú pháp GDScript bằng Godot: chưa thực hiện do môi trường không có Godot.
