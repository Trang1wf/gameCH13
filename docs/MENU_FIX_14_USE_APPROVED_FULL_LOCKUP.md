# Menu Fix 14 – Use the approved full title lockup

## What was wrong
The previous menu used `canho13_title_transparent.png`, a transparent cutout of only the letters. Because the corridor was visible through transparent gaps, ceiling/wall geometry and lighting appeared to cut across the title. The backing panel was not sufficient to reproduce the user's approved reference composition.

## Change
- Use `assets/branding/canho13_title_master_lockup.png`, cropped from the user's approved `canho13_title_lockup.png` source.
- Preserve the original distressed concrete lettering, red 13, subtitle, apartment-building backdrop, and baked-in warm ceiling light.
- Crop only the old `HIT PRESENTS` header; keep the separate HIT emblem and `HIT MASTER` label above the title.
- Render the title as one opaque TextureRect at its source aspect ratio (805:355), so 3D geometry cannot show through the lettering.
- Move the menu panel down to y=475 so it does not overlap the title artwork.
- Leave the three corridor fluorescent fixtures and their flicker lights in the 3D environment.

## Validation
- Verified the new title image dimensions and inspected the cropped image.
- Verified the script points to the new image path and that the asset exists.
- Godot runtime is not available in this environment; the project still needs to be run in the user's Godot 4.7.2 editor for final runtime confirmation.
