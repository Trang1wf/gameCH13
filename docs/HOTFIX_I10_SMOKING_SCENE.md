# Hotfix I10 – Smoking scene visibility and dialogue

Scope: `_run_hieu_window_cinematic()` only.

- Added the requested subtitle: “Hiếu: Làm tí smoke cho bình tĩnh nào, xong lấy đồ về An Lạc.”
- Strengthened camera-side key/fill/rim lighting around Hiếu so the smoking shot remains visible in the dark apartment.
- Reasserted the active camera and explicitly cleared the fade overlay before showing the shot.
- Kept the separate post-callback narration scene unchanged.
- Kept the I08 wallet/CCCD and pickup interactions unchanged.

ZIP integrity and targeted source checks passed. Godot 4.7.2 runtime visual validation was not available in this environment.
