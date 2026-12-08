# C13_HF04_I08 – Corrective patch after user repro

## Root cause found
The return-to-An-Lạc narration beat ended by setting `game_state = "callback"`. The movement loop and interaction targeting only run in `game_state == "free"`, so the player was permanently locked after clicking through the narration. This was a real logic bug in I07, not user error.

## Fixed
- Return narration now ends with `game_state = "free"`, `player_can_move = true`, `cinematic_active = false`, and zero player velocity; mouse capture is restored.
- Added dedicated camera-side key and fill lights to the rear Hiếu narration shot. I07 had no portrait lighting in this specific beat, explaining the dark character.
- Increased camera-side key/fill for the window cutaway.
- Shifted the ghost image content another 76 px left (total 160 px from original) to align the face center, not just the TextureRect.
- Cat 3D sound and random 24–46 second interval retained.

## Checks
- `opening.gd` resource paths checked: no missing `res://` references.
- ZIP CRC checked after packaging.

## Runtime status
Godot 4.7.2 is still unavailable in this environment. The source-level root cause is fixed, but actual camera lighting, input restoration, face centering and cat audibility must be confirmed in the user's Godot runtime.
