# C13_HF04_I16 – Entrance door key-only interaction

## Requested behavior implemented
- Removed the entrance-door jam interaction and its jam subtitle/audio feedback.
- The entrance door no longer displays an E prompt just because the player looks at it.
- Before the key is collected, it only shows `CẦN TÌM CHÌA KHÓA`.
- After collecting the key but not holding it, it shows `TAB · CHỌN CHÌA KHÓA`.
- When the key is selected/held, it shows `E · DÙNG CHÌA KHÓA MỞ CỬA`.
- Pressing E on the door without the key does nothing; pressing E with the key opens the door. Once open, E can be used to leave.

## Static checks
- Removed all references to the entrance-door jam feedback function and jam state variables.
- No duplicate GDScript function names.
- All literal resource paths in `scripts/opening.gd` exist.
- ZIP CRC verified.

## Runtime status
Not runtime-tested here; Godot 4.7.2 is not installed in this environment.
