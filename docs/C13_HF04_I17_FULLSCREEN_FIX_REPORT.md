# C13_HF04_I17 – Fullscreen settings fix

## Changes
- Replaced the previous standard fullscreen switch with a Windows-first exclusive fullscreen request, with a normal fullscreen fallback.
- The Apply button and saved settings now share the same display-mode helper.
- Windowed mode restores the selected resolution and centers the game on the current monitor, accounting for the monitor's desktop origin.
- Added F11 as an immediate fullscreen/windowed toggle.

## Static checks
- No duplicate GDScript function names.
- All literal `res://` references in `scripts/opening.gd` exist.

## Runtime status
Not runtime-tested in this environment. Godot 4.7.2 is not installed here. Note: if the game is launched as an embedded game view inside the Godot editor, the editor may own the outer window; test the exported/standalone game window for true exclusive fullscreen.
