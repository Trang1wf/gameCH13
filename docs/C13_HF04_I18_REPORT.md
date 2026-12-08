# C13_HF04_I18 – Mở rộng căn hộ và tích hợp nội thất

## Phạm vi thay đổi
- Giữ I17 làm nền; không ghi đè các bản cũ.
- Nhập 28 model GLB từ gói BedroomBathroomFurniture_v1.0.
- Nhập 25 model GLB từ gói LowPolyDiningRoomPack_v1.0.
- Giữ README và LICENSE của cả hai gói trong `docs/`.
- Mở một lối đi từ phòng ngủ sang cánh căn hộ mới.
- Bố trí cánh mới gồm phòng ăn 3,0 x 5,4 m và phòng tắm 3,0 x 5,4 m.
- Footprint căn hộ theo blockout mới: 12,0 x 5,4 m = 64,8 m²; trần 2,7 m.
- Dùng bàn ăn, ghế, tủ chén, bồn tắm đứng, bồn cầu, lavabo và thảm tắm từ các GLB được nhập.
- Thêm điểm tương tác công tắc nhà tắm với phụ đề: “Công tắc đã hư, thôi kệ mai sửa.”

## Kiểm tra tĩnh
- 53 GLB mới đã được chép vào project.
- 93 đường dẫn `res://` literal trong `opening.gd`: không có đường dẫn thiếu tại thời điểm đóng gói.
- Không phát hiện khai báo hàm trùng tên trong `opening.gd`.
- ZIP integrity sẽ được kiểm tra sau khi đóng gói.

## Giới hạn chưa nghiệm thu
- Godot 4.7.2 không có trong môi trường tạo bản này; chưa thể chạy parser/import/scene runtime.
- Kích thước và vị trí là blockout thiết kế dựa trên số đo tham khảo từ README; cần xác nhận pivot, hướng trục, scale và collision sau khi Godot import GLB.
- Đèn nhà tắm có nguồn sáng nhấp nháy theo chu kỳ ngẫu nhiên; công tắc tương tác chỉ hiển thị phụ đề và không bật/tắt đèn vì công tắc đã hỏng theo kịch bản.
- Chưa nghiệm thu đường đi bằng nhân vật trong runtime; collision proxy và độ thông thoáng cần kiểm tra trong Godot.

## License
Hai gói cho phép dùng và chỉnh sửa trong game cá nhân/thương mại, không cho phép phân phối lại model như asset pack độc lập. License gốc được giữ nguyên trong `docs/`.
