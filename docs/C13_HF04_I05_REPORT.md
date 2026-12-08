# C13_HF04_I05 – Source hotfix report

## Các thay đổi
- Cinematic Hiếu: lùi camera ra khỏi model để lấy khung đầu-vai-thân trên; giữ camera phía trước model; thêm cú máy lia ngang 4.2 giây, push-in 3.4 giây và nhịp giữ hình. Tổng nhịp cảnh chậm hơn rõ rệt, không snap nhanh.
- Tiếng gõ phím: tăng mức phát riêng trong narration lên -1 dB, chỉ phát khi narration đang chạy và dừng khi chuyển sang trạng thái làm việc; vòng lặp khi stream kết thúc.
- Nội thất: thay cửa dựng từ các khối hộp bằng model `low-poly_door.glb` trong khung cửa hiện có; thay cây trang trí bằng `plant_pot_large.glb`. Các model giường, tủ đầu giường, đèn, tủ quần áo, rèm, bàn, ghế, laptop, thảm, kệ sách, điều hòa, đồng hồ, tủ ngăn kéo, gối, cốc và sách vẫn được instantiate từ thư viện model.
- Không ép các asset thuộc khu vực khác (hành lang, thang máy, camera an ninh, tường modular) vào phòng ngủ vì sai công năng/bối cảnh.

## Còn giới hạn cần xác nhận trong Godot
- Chưa có Godot 4.7.2 trong môi trường đóng gói nên chưa thể chạy parser/runtime, import GLB và xem framing thực tế trên máy game.
- Các khối hộp còn lại trong phòng là vỏ kiến trúc (sàn/tường/trần/cửa sổ), khung cửa sổ, collision proxy và một số props nhỏ. Chúng không phải tất cả đều là furniture models có sẵn.
- Cần kiểm tra model cửa đúng tỉ lệ/chiều mở và hướng mặt Hiếu trong runtime. Camera đã chỉnh lại theo giả định hướng mặt trước của GLB nhìn về -Z; nếu asset có forward axis khác, cần hiệu chỉnh sau khi mở Godot.
