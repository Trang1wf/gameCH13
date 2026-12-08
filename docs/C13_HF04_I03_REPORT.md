# C13_HF04_I03 – Báo cáo sửa source

Ngày: 07/12/2026  
Nền: C13_HF04_I02  
Phạm vi: sửa lỗi logic và đồng bộ tài liệu trong phần mở đầu.

## Đã sửa trong source
- Bổ sung hàm `_toggle_lighter_and_smoke()` vốn được gọi từ phím F nhưng chưa có định nghĩa trong I02; đây là lỗi gọi hàm có thể làm gãy luồng tương tác.
- Khi đang cầm bật lửa, phím F bật/tắt hiệu ứng ngọn lửa 3D và ánh sáng nhỏ.
- Khi đang cầm thuốc lá, phím F yêu cầu bật lửa đã châm rồi mới tiêu hao một điếu qua `SurvivalSystem`; HUD tinh thần và số lượng thuốc được cập nhật.
- Thay điếu thuốc dạng `BoxMesh` trên bệ cửa sổ bằng model `cigarette_low_poly.glb` do HIT cung cấp; giữ fallback hình trụ đơn giản nếu model không import được.
- Khi cầm vật phẩm thuốc lá, dùng model GLB thay cho khối hộp placeholder.
- Tắt trạng thái bật lửa khi cất bật lửa vào túi.

## Chưa xác nhận
- Chưa có Godot 4.7.2 trong môi trường này: không thể xác nhận GDScript parser, import GLB, ánh sáng/ngọn lửa trong camera FPS, hoạt ảnh tay, collision, UI, audio mix hoặc toàn bộ luồng chơi.
- Gói không có rig/bàn tay FPS và không có âm thanh bật lửa chuyên dụng; ngọn lửa hiện là mesh + OmniLight, chưa có animation tay hoặc tiếng bật lửa.
- Các nội thất procedural khác, bố cục laptop, moonlight exposure và nightmare crop vẫn cần nghiệm thu trực tiếp trong Godot.

## Bảo toàn
- Các ZIP nguồn I01/I02 và các bản Hotfix 03/04 trước đó được giữ nguyên.
- Không thay đổi canon, tên nhân vật hoặc lời thoại gốc.
