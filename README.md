# CĂN HỘ 13 – ĐÊM TRỞ VỀ

**Opening Production Build 02 – production candidate for Godot 4.7.2 on Windows**  
**Current scope:** hoàn thiện phần mở đầu; chưa sản xuất Chương 1–6.

## Tình trạng thật của bản này

Bản này được xây trên nhánh **Opening Build 01 + Hotfix 01**, không lấy Preview 02 hoặc Stage 03 làm nền. Giao diện HIT MASTER intro và bố cục hình ảnh menu chính được giữ nguyên; các thay đổi menu tập trung vào chức năng Settings và nút BẮT ĐẦU.

Bản đã qua kiểm tra tĩnh trong môi trường đóng gói, nhưng **chưa được import/chạy trong Godot 4.7.2** vì môi trường sản xuất không có Godot executable. Đây là bản production candidate để kiểm tra trên Windows, chưa phải bản runtime-approved hay bản cuối được HIT chấp nhận.

## Nội dung được hợp nhất / sửa trong Build 02

- Dùng đúng model `hieu_2k_13_game.glb` gửi cho CĂN HỘ 13; tuyệt đối không dùng model từ HUYẾT NGẢI.
- Tái bố trí phòng theo kích thước mục tiêu 6,0 × 5,4 m, trần 2,7 m; tách khu ngủ, làm việc, lưu trữ, cửa sổ và lối đi. Xoay ghế để lưng ghế quay ra sau người ngồi, hướng nhìn về laptop.
- Dùng texture sàn gỗ tối và tường thạch cao, ánh sáng nền thấp, ánh sáng lạnh từ cửa sổ và đèn cục bộ ấm.
- Title card `HIẾU — 27 TUỔI`; phụ đề dẫn chuyện xuất hiện từ từ, tối đa khoảng hai dòng, người chơi bấm E hoặc chuột trái để hiện hết/chuyển tiếp; không tự động biến mất khi đang đọc.
- Màn hình laptop có khung video đêm hoạt ảnh nguyên bản; tiếng bàn phím dùng file `office_keyboard.wav` do người chơi gửi.
- Trình tự mở đầu: dẫn chuyện tại bàn → đóng laptop → chuyển cảnh lên giường → hình ảnh mơ màng → ác mộng → tỉnh dậy → chuông điện thoại → nhấc điện thoại → 8 câu thoại gốc và SFX đúng thứ tự → gọi lại không ai nghe → cảnh Hiếu bên cửa sổ hút thuốc → lấy đồ cá nhân → mở cửa rời phòng.
- Có điểm quan sát đồng hồ 01:00 AM tùy chọn; đây là chi tiết môi trường, không thêm thoại/canon event.
- Điện thoại được cầm dưới dạng held-item trong góc nhìn thứ nhất, không cần tay FPS; chỉ cất vào túi sau khi gọi lại.
- Inventory TAB, cuộn chuột, LẤY/CẤT/XEM/DÙNG; vật phẩm gồm điện thoại, ví, ID, chìa khóa, thuốc lá và bật lửa. ID mở màn hình kiểm tra; chìa khóa phải được lấy ra mới mở cửa.
- Shift để chạy; thể lực giảm khi chạy và hồi sau khi thả phím; có bước chân và tiếng thở bình thường/thở dốc. Tiếng thở dốc còn vang sau khi ngừng chạy.
- Mental/Panic tách biệt. Ảo giác Mixed, thuốc lá Limited, tinh thần 0 dùng Distort nhưng người chơi vẫn giữ điều khiển. Ảo giác không thay đổi mục tiêu hoặc vật phẩm nhiệm vụ.
- Thuốc lá có 3 điếu ban đầu; cảnh cửa sổ dùng 1 điếu, hồi 20 mental và giảm 8 panic. Không hút khi đang bị truy đuổi; API an toàn được để dành cho các chương sau.
- Đã đưa HorrorScreenFX Lite và tài nguyên thở/nhịp tim/whisper/presence/ear-ring/ambience vào project; giữ ghi chú giấy phép và attribution.
- Pause Menu có Tiếp tục, Cài đặt, Chơi lại và Về menu chính. Settings có thanh số cho âm lượng/độ sáng/độ nhạy, dropdown FPS và độ phân giải/chất lượng, fullscreen, Apply/Cancel/Restore Defaults; menu và opening đọc/ghi chung `user://canho13_settings.cfg`.

## Điều khiển

- `W A S D`: di chuyển khi phần mở đầu đã vào trạng thái gameplay.
- `Shift` giữ: chạy nhanh, tiêu hao thể lực.
- Chuột: nhìn quanh.
- `E`: tương tác; khi đang đọc dẫn chuyện, E hiện hết/chuyển đoạn.
- Chuột trái: tương tự E khi đang đọc dẫn chuyện; thao tác nút UI.
- `TAB`: mở/đóng túi đồ.
- Lăn chuột: chuyển vật phẩm khi túi đồ đang mở.
- `LẤY`: đưa vật phẩm vào held-item view.
- `CẤT`: cất vật đang cầm.
- `XEM`: xem mô tả/ID.
- `DÙNG`: sử dụng vật phẩm khi được hỗ trợ.
- `ESC`: tạm dừng/tiếp tục.

## Mở project trên Windows

1. Giải nén toàn bộ ZIP vào thư mục mới, không ghi đè các Preview cũ.
2. Mở Godot **4.7.2 Stable**.
3. Trong Project Manager chọn **Import**, trỏ tới file `project.godot` trong thư mục giải nén.
4. Chọn **Import & Edit** và chờ import model, texture, shader, font, âm thanh.
5. Nhấn **F5**. Luồng chạy là HIT MASTER intro → menu chính → BẮT ĐẦU → phần mở đầu.
6. Trong phần mở đầu, đọc hết lời dẫn bằng E/chuột trái, tương tác laptop để đi ngủ; sau khi tỉnh dậy nhắm vào điện thoại và nhấn E; hoàn tất cuộc gọi và gọi lại; xem cảnh hút thuốc; lấy ví, giấy tờ/ID và chìa khóa; mở TAB để kiểm tra/take chìa khóa; sau đó dùng E ở cửa.
7. Nhấn ESC, kiểm tra tất cả lựa chọn Settings và thử quay về menu chính.

## Giới hạn cần biết trước khi kiểm thử

- Chưa có Godot 4.7.2 executable trong môi trường đóng gói; chưa thể xác nhận GDScript native parser, GLB import, rendering, collisions, audio playback, menu interactions hoặc FPS bằng runtime.
- Ghế/laptop/đồ nội thất được chỉnh từ thông số asset và bố cục scene; kích thước nhìn thực tế và độ vừa khít phải được kiểm tra trong Godot.
- Model Hiếu được đưa vào đúng đường dẫn và dùng cho cảnh tĩnh tại cửa sổ. Tỷ lệ 1.70, hướng mặt và framing camera vẫn cần xác nhận trực quan trong Godot.
- GLB Hiếu có skeleton và 8 animation clip (gồm Idle, Phone, Running, Walking...), nhưng không có animation hút thuốc chuyên dụng. Cảnh hút thuốc hiện dùng Idle + prop điếu thuốc + ember + khói; không giả định có cử động tay thật.
- Bao thuốc lá là prop procedural đơn giản; file Blender cigarette case được lưu nguồn riêng, chưa chuyển đổi vì môi trường không có Blender. Bật lửa GLTF được đưa vào project.
- Laptop đóng bằng chuyển trạng thái giữa model mở và model đóng, không phải animation bản lề.
- Smartphone GLB gốc có extension nén chưa được xác minh trong Godot; bản này vẫn dùng phone prop fallback có tỷ lệ cầm hợp lý, giữ file gốc ở kho nguồn.
- Chất lượng Low/Medium/High hiện điều khiển MSAA, glow và chất lượng shader HorrorScreenFX; đây chưa phải một hệ thống preset đồ họa toàn diện với benchmark GPU.
- Menu Settings có lựa chọn English, nhưng phần lời dẫn, thoại và nhiều giao diện trong opening vẫn là tiếng Việt; chưa tuyên bố hoàn tất bản dịch tiếng Anh.
- Thời lượng opening là theo tốc độ đọc, quan sát, lấy đồ và kiểm tra inventory; không dùng idle timer để ép thời gian. Thời lượng thực tế cần người chơi đánh giá.
- Chưa sản xuất Chương 1–6 trong gói này. Chỉ bắt đầu Chương 1 sau khi HIT chấp nhận phần mở đầu.

## Tài liệu kiểm tra

- `docs/BUILD_02_HANDOFF.md` – danh sách thay đổi và cách kiểm thử.
- `docs/BUILD_02_QA_REPORT.md` – kiểm tra tĩnh, giới hạn chưa xác nhận.
- `docs/OPENING_ROOM_LAYOUT_BUILD_02.md` – bố cục phòng và kích thước dự kiến.
- `docs/OPENING_PRODUCTION_BRIEF_LOCKED.md` – yêu cầu sản xuất phần mở đầu đã khóa.
- `docs/ASSET_ATTRIBUTION.md` – ghi công và giấy phép tài nguyên.

Hotfix 02: fixes five GDScript type-inference / shader-scope errors reported by the user. See `docs/HOTFIX_02_GDSCRIPT_TYPE_AND_SCOPE.md`. Runtime testing in Godot 4.7.2 is still pending.
#   D u A n C a n H o 1 3 G a m e  
 