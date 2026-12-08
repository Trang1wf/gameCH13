# CĂN HỘ 13 – I19 layout correction

Base: C13_HF04_I18

## Changes
- Corrected dining chair facing based on the supplied GLB geometry: the chair backrest is on local -Z, so the north-side chair faces +Z and the south-side chair faces -Z.
- Moved the dining table chairs slightly closer while preserving clearance from the 1.80 x 0.90 m table.
- Moved the china cabinet flush to the north wall and rotated its display/door face toward the dining room.
- Moved the bed northward with its headboard toward the north wall; moved its collision proxy and nightstand with it.
- Moved the wardrobe to the west wall line while keeping its front facing into the bedroom.
- Moved the dresser and its tabletop props to the south wall and rotated the drawer/front face toward the room; updated its collision proxy.
- Kept the central circulation strip clear in the bedroom.

## Verification limits
- Static source edits and ZIP integrity can be checked here.
- Godot 4.7.2 runtime is not installed in this environment, so camera walkthrough, collision feel, and in-engine model-facing still require runtime verification. This build is not described as runtime-tested.
