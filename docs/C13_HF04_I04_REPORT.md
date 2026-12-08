# C13_HF04_I04 – Source hotfix report

## Sửa trong source từ I03
- Gán stream `AUDIO_RING` cho `ring_player`; trước đó player được tạo nhưng không được nạp file chuông, nên vòng lặp chờ không thể phát tiếng gọi đến.
- Ảnh ác mộng dùng TextureRect phủ viewport, căn giữa và giữ tỉ lệ ảnh thay vì khung cố định 720x860.
- Bật lửa dùng thân lửa thuôn, lõi sáng và OmniLight mạnh hơn; không còn dùng một quả cầu cam làm toàn bộ hiệu ứng.
- Kéo dài trạng thái thở gấp sau khi tỉnh dậy và tự phát lại stream khi hết trong thời gian hoảng sợ.
- Tăng ánh trăng lạnh, giảm đèn vàng trong phòng để ánh sáng cửa sổ là nguồn sáng chủ đạo.

## Chưa thể nghiệm thu
- Chưa chạy Godot 4.7.2 trong môi trường đóng gói. Cần kiểm tra parser, import GLB, vị trí ảnh trên các độ phân giải, flicker/đổ bóng ngọn lửa, âm lượng thực tế và toàn bộ gameplay.
- Nội thất vẫn còn một số mesh procedural. Chưa thay toàn bộ vì cần xác định model tương ứng trong thư viện và căn chỉnh từng model trong scene; không thể tuyên bố đã áp hết asset.
- Tiếng gõ phím đã được nối vào luồng narration từ bản trước; cần nghe trực tiếp trong Godot để xác nhận thiết bị/volume. Bản này không thay bằng một file âm thanh chưa được duyệt.
