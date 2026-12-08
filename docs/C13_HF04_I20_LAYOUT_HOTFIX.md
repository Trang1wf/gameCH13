# CĂN HỘ 13 – I20 layout hotfix

Base: C13_HF04_I19

## Corrected from the latest five screenshots
- Moved the world phone from floor-level coordinates to the desk surface (Y=0.760 m) and moved its interaction area to match.
- Repacked wallet, keys, ID card, laptop, mug, and desk interaction around the relocated desk so the phone is no longer floating or lying on the floor.
- Shifted the desk toward the east wall and moved its chair, rug, laptop, light, collision proxy, and interaction target as a single group.
- Rotated and moved the wardrobe close to the west wall; changed its collision proxy to match the rotated footprint.
- Shifted the dining table to the south side and placed the two chairs at the table ends, clearing the central route to the bathroom doorway. Updated the table collision and fruit bowl.
- Moved the picture frame off the west-wall passage opening onto a solid wall section.
- Moved the bookshelf to the north-east wall section and updated its collision proxy to prevent overlap with the desk.

## Verification
- Source coordinates and matching interaction/collision coordinates were statically inspected.
- ZIP archive integrity is checked after packaging.
- Godot 4.7.2 is not installed in this environment; runtime appearance, model forward-axis, and player collision walkthrough are not claimed as tested. Please test this build in the project editor before treating the room as accepted.
