# BỐI CẢNH CHUYỂN ĐỔI QUY TRÌNH THIẾT KẾ MÔI TRƯỜNG SANG BLENDER

> **Tài liệu này dùng để cung cấp bối cảnh cho AI Agent đang làm việc trong thư mục dự án game:**
> `C:\Users\Admin\Downloads\CH13-HoanThienMoDau-HitDaDuyet`

---

## 1. Vấn đề hiện tại & Lý do thay đổi quy trình

Trước đây, dự án sử dụng AI prompt để tạo trực tiếp môi trường 3D bằng code (sinh ra các lệnh tạo `MeshInstance3D`, `BoxMesh`, `CylinderMesh`, `CSGBox3D`, `StandardMaterial3D` gán `albedo_color`, thiết lập `position` / `rotation` / `scale` cho tường, sàn, giường, tủ, bàn, ghế...).

Cách làm này khiến **file script chứa logic vận hành game và tương tác bị phình to lên hàng nghìn (có thể tới hàng chục nghìn) dòng**, trộn lẫn code dựng hình môi trường với code gameplay. Điều này làm cho việc bảo trì, chỉnh sửa bố cục phòng và phát triển thêm các màn chơi/môi trường về sau trở nên rất khó khăn và dễ lỗi.

**Quy trình mới đang áp dụng:**
- Toàn bộ việc dựng hình, bố trí vật thể và thiết kế bối cảnh được thực hiện trực quan trên **Blender**.
- Sau đó xuất mô hình từ Blender (`.glb` / `.gltf`) đưa vào dự án game.
- Code trong dự án game chỉ tập trung vào **logic vận hành, tương tác, ánh sáng gameplay, va chạm (collision), âm thanh và cốt truyện** — **tuyệt đối không viết thêm code dựng hình môi trường thủ công bằng Mesh/CSG nữa**.

---

## 2. Hiện trạng hiện tại (Đang ở bước nào)

1. **Đã hoàn thành bước đầu** việc dựng và chỉnh sửa mô hình 3D cho **phòng của nhân vật Hiếu (cảnh mở đầu)** trên Blender.
2. **Đã tạo thư mục và chép file nguồn Blender** vào đúng dự án game tại đường dẫn:
   ```text
   C:\Users\Admin\Downloads\CH13-HoanThienMoDau-HitDaDuyet\art_source\blender\phongHieu.blend
   ```
3. **Chưa thực hiện các bước tích hợp vào engine:**
   - Chưa export `phongHieu.blend` sang `.glb` để đưa vào thư mục `assets/` của game.
   - Chưa tạo Scene (`.tscn`) từ model Blender và chưa thiết lập lại Collision / Đèn / Điểm tương tác cho scene mới.
   - Chưa lọc, tách và xóa bỏ các đoạn code tạo môi trường cũ đang nằm lẫn trong file script logic chính.

---

## 3. Thông tin các Object chính có trong `phongHieu.blend`

Để phục vụ việc ánh xạ node (ví dụ dùng `find_child()` hoặc gắn script tương tác), dưới đây là tên các object chính đã được đặt sẵn trong `phongHieu.blend`:

- **Kết cấu phòng & cửa:** `floor`, `ceiling`, `wall_window`, `wall_kitchen`, `wall_cut_left`, `wall_cut_right`, `main_door_frame`, `main_door_leaf`, `window_frame`, `curtain_left`, `curtain_right`.
- **Khu giường ngủ & bàn làm việc:** `bed_frame`, `mattress`, `pillow`, `calendar_1`, `calendar_2`, `standing_fan`, `desk`, `desk_lamp`, `laptop`, `computer_mouse`, `notebook`, `pen_holder`, `coffee_cup`, `office_chair`.
- **Khu tủ, bàn thờ & kệ góc:** `wardrobe`, `wardrobe_handles`, `toolbox`, `wall_altar`, `altar_frame`, `altar_lamp`, `corner_shelf`.
- **Khu bếp & lối vào:** `fridge`, `rice_cooker`, `kitchen_counter`, `wall_spice_shelf`, `tube_light`, `water_jug`, `water_stool`, `shoe_rack`, `helmet`, `wall_clock`, `slipper_*` (12 chiếc dép trên kệ).
- **Nhà vệ sinh:** `bath_door_frame`, `bath_door_leaf`, `toilet`, `washbasin`, `bath_mirror`, `shower`, `washing_machine`.

---

## 4. Nhiệm vụ mong muốn Agent trong dự án thực hiện tiếp

1. **Khảo sát cấu trúc dự án `CH13-HoanThienMoDau-HitDaDuyet`:**
   - Xác định file script lớn đang chứa lẫn code tạo môi trường và logic gameplay.
   - Đề xuất cấu trúc thư mục chuẩn (tách riêng `art_source/`, `assets/environments/`, `scenes/`, `scripts/`).
2. **Phân tích và lập bản đồ tách code (chưa xóa mù quáng):**
   - Phân loại rõ trong file script lớn: đoạn nào là **tạo môi trường thuần túy (sẽ bỏ)**, đoạn nào là **tạo đèn/collider**, đoạn nào là **logic vận hành & tương tác (giữ lại)**.
   - Liệt kê các biến/node mà code logic đang tham chiếu từ phần tạo môi trường cũ (cửa, đèn, vật phẩm tương tác...) để tránh lỗi `Null instance` khi thay thế.
3. **Thực hiện chuyển đổi an toàn từng bước:**
   - Hướng dẫn hoặc thực hiện thay thế nguồn lấy node sang model export từ `phongHieu.blend` (`.glb`), thiết lập va chạm (collision) và kiểm tra game chạy ổn định.
   - Sau khi xác nhận không lỗi, tiến hành loại bỏ hoàn toàn code tạo môi trường cũ và tách phần logic còn lại thành các file script nhỏ gọn, dễ bảo trì.
