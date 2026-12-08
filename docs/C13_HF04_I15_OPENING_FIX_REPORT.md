# C13_HF04_I15 – Opening prompt and nightmare wake-up subtitle

## Changes
1. The interaction target updater now hides the laptop interaction prompt and target marker while the opening title card is visible. This prevents `E · ĐÓNG LAPTOP` from appearing over the opening title/character introduction. The laptop prompt becomes available after the title card has ended and the story narration sequence is complete.
2. Immediately after the nightmare wake-up camera settles, Hiếu's fast-breathing audio plays and the subtitle appears:
   - Speaker: `HIẾU · THỞ GẤP`
   - Text: `Hoá ra chỉ là một cơn ác mộng...`
   The subtitle remains for about 3.2 seconds, then fades. The phone ringtone starts after a short additional pause, preserving the breathing beat.

## Static checks
- No duplicate GDScript function names.
- All literal `res://` paths in `scripts/opening.gd` exist.
- ZIP archive CRC verified.

## Runtime status
Godot 4.7.2 is not installed in this environment. Please verify the title-card prompt timing, subtitle placement and audio timing in Godot before marking this build accepted.
