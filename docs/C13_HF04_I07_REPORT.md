# C13_HF04_I07 – Fixes from latest gameplay screenshots

## Changes
- Reframed the nightmare face asset by shifting its content left 84 px before runtime; this aligns the face center more closely with the center of the 16:9 screen. Kept full-screen cover mode.
- Improved Hiếu's window cutscene lighting: added a strong camera-side key light and a cool rim/fill light so the model is visible instead of becoming a silhouette against the window.
- Added a hard control-state reset after the window cutscene: `cinematic_active=false`, `player_can_move=true`, `game_state="free"`, zero velocity, camera restored, and mouse recaptured. This addresses the stuck movement/interact state shown after the cutscene.
- Added the user's cat sound as a spatial 3D sound source outside the window. It plays at irregular intervals (24–46 seconds) only while the player is within 5 m of the window and in normal gameplay states.
- Renamed the unused `_update_footsteps` delta argument to `_delta` to remove the warning shown in the user's Godot debugger.

## Static verification
- Cat MP3 is 9.942 seconds, stereo, 24 kHz; listened to the uploaded recording.
- New audio and image files included.
- Resource path check: no missing `res://` paths found in `opening.gd`.
- ZIP CRC verified.

## Not runtime-verified
Godot 4.7.2 is not installed in this environment. The camera lighting, mouse capture, movement restoration, spatial cat attenuation, and visual image centering must still be confirmed in the actual project runtime. The integer-division warning visible in the screenshot was not reliably traced to a specific expression; it remains a debugger item to inspect in Godot.
