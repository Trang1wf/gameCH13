# C13_HF04_I13 – Intro interaction lock and handbook placement

## Fixes
- Added `opening_narration_completed` as an explicit gate. It starts false, remains false through the title card and every narrator line, and becomes true only after the last line has been advanced.
- The laptop interaction prompt is hidden until that gate opens.
- `_handle_interaction()` now rejects gameplay interactions while the opening narration is not complete. The narration's own E/click handler remains active, so players can advance the text but cannot accidentally close the laptop or start sleeping.
- Moved the physical handbook from an incorrect elevated bookshelf coordinate to the desk beside the laptop. Its interaction sphere was moved to the same position. The book rests just above the desktop surface rather than floating in the air.

## Static validation
- Verified the new gate is initialized, reset at narration start, and enabled in both narration completion paths.
- Verified the laptop prompt is behind the gate and the interaction handler has a matching guard.
- Verified the handbook mesh and interaction marker now share the desk placement.
- Verified no duplicate GDScript function names and all literal `res://` resource paths referenced by `opening.gd` exist.

## Runtime status
Godot 4.7.2 runtime is not available in this environment. The changes are source-level fixes and still need an in-editor play test before acceptance.
