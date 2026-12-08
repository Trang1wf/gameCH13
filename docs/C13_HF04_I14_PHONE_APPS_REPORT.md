# C13_HF04_I14 – Hiếu's phone, wallpaper and music player

## User-supplied media integrated
- `assets/phone/hieu_trang_wallpaper.png`: user-provided portrait of Hiếu and Trang, used as the phone home-screen wallpaper.
- `assets/audio/phone/nhac_lofi_game.mp3`: user-provided Lofi track (158.4 seconds).
- `assets/audio/phone/tri_ki_cua_toi_hit.mp3`: user-provided song “Tri Kỉ Của Tôi” (233.2 seconds).

## Phone interaction
- The phone interface opens with `F` only while the phone is the currently held item and the player is in the free gameplay state.
- `F` or the on-screen close button closes the interface.
- Player movement and interaction targeting are suspended while the phone interface is open.
- Home screen uses the supplied Hiếu/Trang image as its wallpaper.

## Apps
1. Calls: recent missed call from Trang and a call-back button. The callback tone loops as a ringback (“tút… tút…”) for up to 18 seconds, then reports that nobody answered. No phone number was fabricated because the user has not supplied Trang's number.
2. Messages: sample historical messages from Ba and Trang, based on the story direction established by the user.
3. Music: play, pause/resume, stop, previous, next, selectable track list, progress bar and volume slider.
4. Music recovery: +6 mental points only after at least 85% of the current song's duration has actually played. Pausing does not accumulate listening time; changing tracks resets the current track's accumulated time; stopping resets it. The recovery amount is an initial gameplay balance value and can be tuned later.

## Static QA
- Confirmed the wallpaper and both audio files exist in the project.
- Confirmed all literal `res://` resource paths in `opening.gd` exist.
- Confirmed there are no duplicate GDScript function names.
- Confirmed the phone interface blocks player movement and interaction targeting while open.
- ZIP archive integrity checked after packaging.

## Runtime verification
Godot 4.7.2 is not installed in this environment. The UI layout, imported MP3 playback, phone input flow and mental recovery callback still require an in-editor runtime test. This build is not marked runtime-accepted.
