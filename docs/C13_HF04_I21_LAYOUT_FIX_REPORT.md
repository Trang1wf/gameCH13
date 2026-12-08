# C13_HF04_I21 — layout correction

Base: user-supplied `C13_HF04_I20(1).zip`.

## Changes
- Moved the phone onto the usable desk surface and moved its interaction area to the same position.
- Shifted the bed 0.10 m toward the north wall.
- Moved the nightstand beside the bed and aligned it along the same north-wall side; moved its lamp and collision proxy with it.
- Moved the wardrobe closer to the west wall and reversed its yaw so the door/front faces the room; moved its collision proxy with the model.
- Moved the pedestal sink out of the dining-chair area and into the bathroom, against the bathroom's south-side wall; added a matching collision proxy.
- Shifted the scripted sleep viewpoint 0.10 m to follow the bed adjustment.

## Validation
- Confirmed the target source snippets existed before patching.
- Confirmed all expected replacement coordinates are present in the resulting script.
- ZIP CRC/integrity is checked after packaging.
- Godot runtime validation was not performed in this environment. Please do not treat this as runtime acceptance.
