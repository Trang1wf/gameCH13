# C13_HF04_I22 — phone and player placement correction

Base: user-supplied I20 lineage, patched from I21.

## Changes
- Moved the story phone from the work desk to the bedside table. The interaction Area3D was moved to the same location and enlarged slightly for reliable targeting.
- Moved the bedside lamp to the rear edge of the nightstand to leave a clear phone placement area.
- Moved the opening player start to the front of the desk/chair and lowered the camera to a seated-looking height during the work opening.
- Moved the sleep viewpoint onto the bed footprint and lowered the camera to a lying-down viewpoint.
- After the nightmare realization subtitle, moved Hiếu to the room side of the bed, facing the bedside phone, restored standing camera height and enabled movement before the phone rings.
- Hardened `_ring_phone_until_answer()` by capturing the SceneTree once, checking node/tree validity, and avoiding repeated `get_tree()` calls after awaits. This addresses the null-tree/create_timer runtime error shown in the user's Debug screenshot.

## Validation limits
- Patch targets were checked before replacement.
- ZIP CRC/integrity and presence of expected source edits are checked after packaging.
- This environment does not have Godot runtime available; no claim of in-engine visual or gameplay acceptance is made.
